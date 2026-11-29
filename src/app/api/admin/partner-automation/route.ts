import {z} from 'zod';
import {getStaffContext,staffError} from '@/lib/admin/guard';
import {readAuthBody,authResponse} from '@/lib/auth/http';
const input=z.object({agentId:z.uuid(),enabled:z.enum(['yes','no']),firstMonth:z.string().regex(/^\d{4}-(0[1-9]|1[0-2])$/),commissionLimit:z.string().regex(/^(?:\d{1,8}(?:\.\d{1,2})?)?$/),settlementLimit:z.string().regex(/^(?:\d{1,8}(?:\.\d{1,2})?)?$/),revision:z.coerce.number().int().nonnegative(),agreement:z.string().trim().min(3).max(1000),confirm:z.literal('on')});
function minor(v:string){if(!v)return null;const [whole,fraction='']=v.split('.');return Number(whole)*100+Number(fraction.padEnd(2,'0'));}
export async function POST(request:Request){
 const body=await readAuthBody(request);if(body.error)return body.error;const parsed=input.safeParse(body.body);if(!parsed.success)return authResponse({error:'invalid_input'},400);
 const c=await getStaffContext();if('error'in c)return staffError(c);if(c.role!=='admin'||process.env.VERCEL_ENV!=='preview')return authResponse({error:'forbidden'},403);
 const d=parsed.data;try{const r=await c.client.rpc('configure_partner_automation',{p_agent:d.agentId,p_enabled:d.enabled==='yes',p_first_month:d.firstMonth+'-01',p_commission_limit:minor(d.commissionLimit),p_settlement_limit:minor(d.settlementLimit),p_revision:d.revision,p_agreement:d.agreement});if(r.error)return authResponse({error:r.error.code==='40001'?'conflict':r.error.code==='42501'?'forbidden':'check_required'},r.error.code==='40001'?409:r.error.code==='42501'?403:400);if(!z.number().int().positive().safeParse(r.data).success)return authResponse({error:'unconfirmed'},502);return authResponse({ok:true,revision:r.data});}catch{return authResponse({error:'unconfirmed'},503);}
}
