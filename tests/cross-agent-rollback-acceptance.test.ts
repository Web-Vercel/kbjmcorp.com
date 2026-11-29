import {PGlite} from '@electric-sql/pglite';
import {readFile} from 'node:fs/promises';
import {afterAll,beforeAll,expect,it} from 'vitest';
import {fixturePrelude} from '../scripts/prepare-production-upgrade.mjs';
import {applyMigrationsThrough} from './fixtures/migrations';
let db:PGlite,probe:string;
beforeAll(async()=>{db=new PGlite();await db.exec(fixturePrelude);await applyMigrationsThrough(db,70);probe=await readFile(new URL('../supabase/verification/preview_cross_agent_rollback.sql',import.meta.url),'utf8');},30000);
afterAll(async()=>{await db?.close();});
it('checks both agents commissions, settlements, clients and file scopes then removes all fixtures',async()=>{
 const results=await db.exec(probe);
 expect(results.some(r=>r.rows.some(x=>(x as {cross_agent_database_acceptance?:string}).cross_agent_database_acceptance==='PASS'))).toBe(true);
 expect(results.at(-1)?.rows).toEqual([{fixture_users:0,fixture_companies:0,fixture_agents:0,fixture_storage_objects:0}]);
 expect((await db.query('select count(*)::int n from public.wallet_entries')).rows).toEqual([{n:0}]);
},30000);
it('detects a deliberately leaked cross-agent workspace rather than passing on empty data',async()=>{
 const original=(await db.query<{definition:string}>("select pg_get_functiondef('public.read_partner_workspace(text)'::regprocedure) definition")).rows[0].definition;
 const altered=original.replaceAll('where staff or x.agent_id=a.id','where true');expect(altered).not.toBe(original);
 await db.exec(altered);
 try{await expect(db.exec(probe)).rejects.toThrow(/FAIL wrong own record count|FAIL cross-agent/);await db.exec('rollback');}
 finally{await db.exec(original);}
});
