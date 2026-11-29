import {PGlite} from '@electric-sql/pglite';
import {expect,it} from 'vitest';
import {renderToStaticMarkup} from 'react-dom/server';
import ReceiptTrace from '@/components/collections/ReceiptOperatorTrace';
import {fixturePrelude} from '../scripts/prepare-production-upgrade.mjs';
import {applyMigrationsThrough} from './fixtures/migrations';
const id=(n:number)=>`e1000000-0000-4000-8000-${String(n).padStart(12,'0')}`;
it('shows actual actor identities with clear pending and unavailable states',()=>{
 const trace={receiptId:id(8),prepared:{userId:id(1),label:'制单甲',email:'preparer@example.invalid',at:'2026-11-28T10:00:00Z'},reviewed:null};
 const html=renderToStaticMarkup(<ReceiptTrace trace={trace} locale="zh"/>);
 expect(html).toContain('制单甲');expect(html).toContain('preparer@example.invalid');expect(html).toContain('尚无复核记录');expect(html).toContain('2026-11-28T10:00:00Z');
 expect(renderToStaticMarkup(<ReceiptTrace locale="zh" trace={undefined}/>)).toContain('人员记录暂不可用');
});
it('limits identity lookup to internal finance scope, preserves stable attribution and denies external users',async()=>{
 const db=new PGlite();try{
 await db.exec(fixturePrelude);await applyMigrationsThrough(db,70);
 for(let n=1;n<=3;n++)await db.query('insert into auth.users(id,email,email_confirmed_at) values($1,$2,now())',[id(n),`person${n}@example.invalid`]);
 await db.query("insert into public.staff_members(user_id,role) values($1,'admin'),($2,'admin')",[id(1),id(2)]);
 await db.query("insert into public.internal_account_profiles(user_id,label,changed_by,note) values($1,'制单甲',$1,'FICTIONAL trace label'),($2,'复核乙',$1,'FICTIONAL trace label')",[id(1),id(2)]);
 await db.query("insert into public.organizations(id,name) values($1,'FICTIONAL TRACE TEST')",[id(4)]);
 await db.query("insert into public.client_wallets(id,organization_id,currency) values($1,$2,'CNY')",[id(5),id(4)]);
 await db.query("insert into public.collection_accounts(id,legal_name,bank_name,account_number,verification_reference,created_by) values($1,'FICTIONAL RECEIVER','FICTIONAL BANK','TEST-NOT-PAYABLE','FICTIONAL',$2)",[id(6),id(1)]);
 await db.query("insert into public.bank_receipts(id,wallet_id,organization_id,collection_account_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,status,prepared_by,reviewed_by,reviewed_at) values($1,$2,$3,$4,100,'FICTIONAL PAYER','FICTIONAL TRACE','2026-11-28','FICTIONAL','credited',$5,$6,now())",[id(7),id(5),id(4),id(6),id(1),id(2)]);
 const call=(user:string,receipts:string[])=>db.transaction(async tx=>{await tx.exec('set local role authenticated');await tx.query("select set_config('request.jwt.claim.sub',$1,true),set_config('request.jwt.claims','{\"aal\":\"aal2\"}',true)",[user]);return (await tx.query<{trace:any}>('select public.get_bank_receipt_operator_trace($1::uuid[]) trace',[receipts])).rows[0].trace;});
 const rows=await call(id(1),[id(7)]);expect(rows).toHaveLength(1);expect(rows[0].prepared).toMatchObject({userId:id(1),label:'制单甲',email:'person1@example.invalid'});expect(rows[0].reviewed).toMatchObject({userId:id(2),label:'复核乙',email:'person2@example.invalid'});
 expect(await call(id(1),[id(8)])).toEqual([]);
 await expect(call(id(3),[id(7)])).rejects.toThrow(/Internal staff/);
 await db.query("insert into public.staff_members(user_id,role) values($1,'operator')",[id(3)]);
 expect(await call(id(3),[id(7)])).toEqual([]);
 await db.query("insert into public.staff_unit_roles(user_id,unit_code,role,assigned_by) values($1,'zhidian_cn','finance_reviewer',$2)",[id(3),id(1)]);
 expect(await call(id(3),[id(7)])).toHaveLength(1);
 await expect(call(id(1),Array(101).fill(id(7)))).rejects.toThrow(/Invalid receipt scope/);
 await db.exec('set role anon');await expect(db.query('select public.get_bank_receipt_operator_trace(array[]::uuid[])')).rejects.toThrow(/permission denied/);await db.exec('reset role');
 expect((await db.query('select count(*)::int n from public.wallet_entries')).rows).toEqual([{n:0}]);
 }finally{await db.close();}
},30000);
