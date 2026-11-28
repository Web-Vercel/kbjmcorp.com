import 'server-only';
import {z} from 'zod';
import type {SupabaseClient} from '@supabase/supabase-js';
export const testAccountNumber='TEST-NOT-PAYABLE-001';
export const testEvidence='FICTIONAL-TEST-ONLY-001';
export function collectionTestOrganization():string|null {
 const id=process.env.COLLECTIONS_TEST_ORGANIZATION_ID;
 if(process.env.VERCEL_ENV!=='preview'||!id)return null;
 if(!z.uuid().safeParse(id).success)throw new Error('Invalid collections test organization');
 return id;
}
export async function validTestWallet(client:SupabaseClient,walletId:string,org:string){
 const r=await client.from('client_wallets').select('organization_id,currency').eq('id',walletId).maybeSingle();
 if(!collectionTestOrganization()||org!==collectionTestOrganization()||r.error||!r.data||r.data.currency!=='CNY')return false;
 return authorizedTestOrganization(client,r.data.organization_id);
}
export async function validTestAccount(client:SupabaseClient,id:string){
 const r=await client.from('collection_accounts').select('account_number,verification_reference').eq('id',id).maybeSingle();
 return !r.error&&r.data?.account_number===testAccountNumber&&r.data.verification_reference===testEvidence;
}

/** The environment activates test mode; the database permits only the two owner-authorized ad bindings. */
export async function authorizedTestOrganization(client:SupabaseClient,org:string):Promise<boolean>{
 const legacy=collectionTestOrganization();if(!legacy)return false;
 if(org===legacy){const r=await client.from('organizations').select('name').eq('id',org).maybeSingle();return !r.error&&r.data?.name==='财务流程验收企业（虚构）';}
 const r=await client.rpc('preview_billing_test_org',{p_org:org});return !r.error&&r.data===true;
}
export async function previewTestCompanies(client:SupabaseClient){
 if(!collectionTestOrganization())return [];
 const r=await client.rpc('list_preview_billing_test_companies',{p_legacy:collectionTestOrganization()});
 // During a rolling upgrade, keep the previously authorized legacy company usable.
 // A missing new RPC never grants access to the two additional companies.
 if(r.error?.code==='PGRST202'){
  const old=await client.from('organizations').select('id,name').eq('id',collectionTestOrganization()!).maybeSingle();
  const row=z.object({id:z.uuid(),name:z.literal('财务流程验收企业（虚构）')}).safeParse(old.data);
  if(!old.error&&row.success)return [row.data];
 }
 const parsed=z.array(z.object({id:z.uuid(),name:z.string()})).safeParse(r.data);
 if(r.error||!parsed.success)throw new Error('Test company scope unavailable');return parsed.data;
}
