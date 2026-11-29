import {createClient} from '@supabase/supabase-js';
import {z} from 'zod';
import {getStaffContext,staffError} from '@/lib/admin/guard';
import {getPrivilegedConnection} from '@/lib/auth/privileged-config';
import {consumeAuthLimit} from '@/lib/auth/rate-limit';
import {readAuthBody,authResponse} from '@/lib/auth/http';
const base={email:z.email().max(254),label:z.string().trim().min(3).max(80),position:z.enum(['admin','finance_preparer','finance_reviewer','ad_operations']),note:z.string().trim().min(3).max(1000),confirm:z.literal('on'),adminConfirm:z.literal('on').optional()};
const schema=z.discriminatedUnion('action',[
 z.object({...base,action:z.literal('create'),password:z.string().min(16).max(128)}),
 z.object({...base,action:z.literal('configure'),userId:z.uuid()}),
 z.object({action:z.literal('state'),userId:z.uuid(),active:z.enum(['yes','no']),revision:z.coerce.number().int().nonnegative(),note:z.string().trim().min(3).max(1000),confirm:z.literal('on')})
]);
export async function POST(request:Request){
 const body=await readAuthBody(request);if(body.error)return body.error;const p=schema.safeParse(body.body);if(!p.success)return authResponse({error:'invalid_input'},400);
 const c=await getStaffContext();if('error'in c)return staffError(c);if(c.role!=='admin'||process.env.VERCEL_ENV!=='preview')return authResponse({error:'forbidden'},403);
 const d=p.data;let createdId:string|undefined;
 try{
  const wait=await consumeAuthLimit(c.user.id,'live_access');if(wait)return authResponse({error:'rate_limited'},429,wait);
  if(d.action==='state'){
   const r=await c.client.rpc('set_internal_account_state',{p_user:d.userId,p_active:d.active==='yes',p_revision:d.revision,p_note:d.note});
   if(r.error)return authResponse({error:r.error.code==='40001'?'conflict':r.error.code==='42501'?'forbidden':'check_required'},r.error.code==='40001'?409:r.error.code==='42501'?403:400);
   return z.number().int().positive().safeParse(r.data).success?authResponse({ok:true,revision:r.data}):authResponse({error:'unconfirmed'},502);
  }
  if(d.position==='admin'&&d.adminConfirm!=='on')return authResponse({error:'admin_confirmation_required'},400);
  const ready=await c.client.rpc('list_internal_account_profiles');if(ready.error||!Array.isArray(ready.data))return authResponse({error:'setup_required'},503);
  let userId=d.action==='configure'?d.userId:'';
  if(d.action==='create'){
   const cfg=getPrivilegedConnection();if(!cfg)return authResponse({error:'unavailable'},503);
   const admin=createClient(cfg.url,cfg.key,{auth:{persistSession:false,autoRefreshToken:false},global:{fetch:(u,i)=>fetch(u,{...i,cache:'no-store',signal:AbortSignal.timeout(15000)})}});
   const r=await admin.auth.admin.createUser({email:d.email,password:d.password,email_confirm:true});if(r.error||!r.data.user)return authResponse({error:'create_failed'},409);userId=r.data.user.id;createdId=userId;
  }
  const r=await c.client.rpc('provision_internal_account',{p_user:userId,p_email:d.email,p_label:d.label,p_position:d.position,p_note:d.note,p_admin_confirm:d.adminConfirm==='on'});
  if(r.error||!z.number().int().positive().safeParse(r.data).success)return authResponse({error:createdId?'provisioning_incomplete':r.error?.code==='40001'?'conflict':'check_required',...(createdId?{userId:createdId}:{})},createdId?503:r.error?.code==='40001'?409:400);
  return authResponse({ok:true,userId,active:false,revision:r.data});
 }catch{return authResponse({error:createdId?'provisioning_incomplete':'unconfirmed',...(createdId?{userId:createdId}:{})},503);}
}
