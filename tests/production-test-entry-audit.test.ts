import {PGlite} from '@electric-sql/pglite';
import {readFile} from 'node:fs/promises';
import {expect,it} from 'vitest';
import {fixturePrelude} from '../scripts/prepare-production-upgrade.mjs';
import {applyMigrationsThrough} from './fixtures/migrations';
import {productionIsolationCandidate} from '../scripts/prepare-production-isolation.mjs';

it('detects effective Preview API grants, including inherited PUBLIC execute, without modifying permissions',async()=>{
 const db=new PGlite();
 try{
  await db.exec(fixturePrelude);
  await applyMigrationsThrough(db,69);
  const sql=await readFile(new URL('../supabase/upgrades/production_test_entry_audit.sql',import.meta.url),'utf8');
  const before=await db.query("select oid::regprocedure::text signature,proacl::text acl from pg_proc where pronamespace='public'::regnamespace order by 1");
  const results=await db.exec(sql);
  const rows=results.flatMap(r=>r.rows) as {signature:string;installed:boolean;effective_api_execute:Record<string,boolean>;isolated_from_api_roles:boolean}[];
  expect(rows).toHaveLength(3);
  expect(rows.every(r=>r.installed&&!r.isolated_from_api_roles&&r.effective_api_execute.authenticated)).toBe(true);
  expect(rows.every(r=>!r.effective_api_execute.anon)).toBe(true);
  expect((await db.query("select oid::regprocedure::text signature,proacl::text acl from pg_proc where pronamespace='public'::regnamespace order by 1")).rows).toEqual(before.rows);
  await db.exec('grant execute on function public.open_preview_test_wallet(uuid) to public');
  const inherited=(await db.exec(sql)).flatMap(r=>r.rows) as typeof rows;
  expect(inherited.find(r=>r.signature.includes('open_preview_test_wallet'))?.effective_api_execute.anon).toBe(true);
  // Rehearsal only: never apply this test's mutations to the hosted Preview.
  const signatures=['preview_billing_test_org(uuid)','list_preview_billing_test_companies(uuid)','open_preview_test_wallet(uuid)'];
  await db.exec(await productionIsolationCandidate());
  await expect(db.query('select public.publish_monthly_adjustment(null::uuid,gen_random_uuid())')).rejects.toThrow(/Test scope disabled/);
  await expect(db.exec(await productionIsolationCandidate())).rejects.toThrow(/baseline differs/);
  await db.exec('rollback');
  for(const signature of signatures)await db.exec(`revoke execute on function public.${signature} from public,anon,authenticated,service_role`);
  const isolated=(await db.exec(sql)).flatMap(r=>r.rows) as typeof rows;
  expect(isolated.every(r=>r.installed&&r.isolated_from_api_roles)).toBe(true);
  for(const role of ['anon','authenticated','service_role']){
   await db.exec(`set role ${role}`);
   for(const name of ['preview_billing_test_org','list_preview_billing_test_companies','open_preview_test_wallet']){
    await expect(db.query(`select public.${name}(null::uuid)`)).rejects.toThrow(/permission denied/i);
   }
   await db.exec('reset role');
  }
  // A SECURITY DEFINER caller still runs under its owner, not the API caller.
  // This proves the dependency mechanism only, not every financial workflow.
  await db.exec(`create function public.audit_owner_call_fixture() returns boolean
   language sql security definer set search_path='' as $$select public.preview_billing_test_org(null::uuid)$$;
   revoke all on function public.audit_owner_call_fixture() from public;
   grant execute on function public.audit_owner_call_fixture() to authenticated`);
  await db.exec('set role authenticated');
  expect((await db.query<{allowed:boolean}>('select public.audit_owner_call_fixture() allowed')).rows).toEqual([{allowed:false}]);
  await db.exec('reset role');
  // Direct helper revocation does not disable owner-executed financial callers.
  const callers=(await db.query<{name:string}>(`select proname name from pg_proc
   where pronamespace='public'::regnamespace and prokind='f'
   and pg_get_functiondef(oid) like '%public.preview_billing_test_org(%'
   order by proname`)).rows.map(r=>r.name);
  expect(callers).toEqual(expect.arrayContaining(['publish_monthly_adjustment','release_automatic_month','run_partner_automation']));
  for(const signature of ['release_automatic_month(text,uuid)','run_partner_automation(uuid)']){
   expect((await db.query<{allowed:boolean}>(`select has_function_privilege('service_role',$1,'EXECUTE') allowed`,['public.'+signature])).rows[0].allowed).toBe(false);
   await db.exec(`revoke execute on function public.${signature} from public,anon,authenticated,service_role`);
  }
  await db.exec('set role service_role');
  await expect(db.query('select public.release_automatic_month(null::text,null::uuid)')).rejects.toThrow(/permission denied/i);
  await expect(db.query('select public.run_partner_automation(null::uuid)')).rejects.toThrow(/permission denied/i);
  await db.exec('reset role');
  expect((await db.query('select count(*)::integer n from public.client_wallets')).rows).toEqual([{n:0}]);
  expect((await db.query('select count(*)::integer n from public.wallet_entries')).rows).toEqual([{n:0}]);
 }finally{await db.close();}
},30000);
