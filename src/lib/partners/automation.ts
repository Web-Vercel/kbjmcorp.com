import 'server-only';
import {z} from 'zod';
import type {SupabaseClient} from '@supabase/supabase-js';
import {collectionTestOrganization} from '@/lib/collections/test-mode';
export function partnerAutomationEnabled(){return process.env.VERCEL_ENV==='preview'&&process.env.PARTNER_AUTOMATION_ENABLED==='true';}
const result=z.object({state:z.enum(['disabled','idle','approved','manual_required']),agentId:z.uuid().optional(),reason:z.string().nullable().optional(),commissionCount:z.number().int().nonnegative().optional(),settlementId:z.uuid().nullable().optional()});
export async function runPartnerAutomation(client:SupabaseClient){
 if(!partnerAutomationEnabled())return {state:'disabled'};
 try{const scope=collectionTestOrganization();if(!scope)return {state:'unconfirmed'};const r=await client.rpc('run_partner_automation',{p_test_org:scope});const parsed=result.safeParse(r.data);return r.error||!parsed.success?{state:'unconfirmed'}:parsed.data;}catch{return {state:'unconfirmed'};}
}
