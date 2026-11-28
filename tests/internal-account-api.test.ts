import {afterEach,beforeEach,expect,it,vi} from 'vitest';
const m=vi.hoisted(()=>({guard:vi.fn(),cfg:vi.fn(),limit:vi.fn(),rpc:vi.fn(),create:vi.fn()}));
vi.mock('@/lib/admin/guard',()=>({getStaffContext:m.guard,staffError:(s:{status:number})=>new Response(null,{status:s.status})}));
vi.mock('@/lib/auth/privileged-config',()=>({getPrivilegedConnection:m.cfg}));vi.mock('@/lib/auth/rate-limit',()=>({consumeAuthLimit:m.limit}));vi.mock('@supabase/supabase-js',()=>({createClient:()=>({auth:{admin:{createUser:m.create}}})}));
import {POST} from '@/app/api/admin/internal-account/route';
const id='b0000000-0000-4000-8000-000000000001',password='FICTIONAL-STAFF-PASSWORD';
const body={action:'create',email:'staff@example.test',password,label:'FICTIONAL PREPARER',position:'finance_preparer',note:'FICTIONAL VERIFIED AUTHORIZATION',confirm:'on'};
const req=(v:unknown=body)=>new Request('https://site.example/api/admin/internal-account',{method:'POST',headers:{Origin:'https://site.example','Content-Type':'application/json'},body:JSON.stringify(v)});
beforeEach(()=>{vi.resetAllMocks();vi.stubEnv('VERCEL_ENV','preview');m.guard.mockResolvedValue({role:'admin',user:{id},client:{rpc:m.rpc}});m.limit.mockResolvedValue(0);m.cfg.mockReturnValue({url:'https://fixture.supabase.co',key:'FICTIONAL SERVER KEY'});m.rpc.mockImplementation(async(name:string)=>({data:name==='list_internal_account_profiles'?[]:1,error:null}));m.create.mockResolvedValue({data:{user:{id}},error:null});});afterEach(()=>vi.unstubAllEnvs());
it('requires administrator MFA guard, Preview and explicit administrator confirmation before creating Auth identities',async()=>{
 expect((await POST(req({...body,position:'admin'}))).status).toBe(400);m.guard.mockResolvedValue({role:'operator'});expect((await POST(req())).status).toBe(403);m.guard.mockResolvedValue({role:'admin'});vi.stubEnv('VERCEL_ENV','production');expect((await POST(req())).status).toBe(403);expect(m.create).not.toHaveBeenCalled();
});
it('checks schema readiness and provisions new identities paused without returning passwords',async()=>{
 const r=await POST(req());expect(r.status).toBe(200);expect(m.create).toHaveBeenCalledExactlyOnceWith({email:body.email,password,email_confirm:true});expect(m.rpc).toHaveBeenCalledWith('provision_internal_account',{p_user:id,p_email:body.email,p_label:body.label,p_position:'finance_preparer',p_note:body.note,p_admin_confirm:false});expect(await r.json()).toMatchObject({ok:true,userId:id,active:false});
 m.create.mockClear();m.rpc.mockResolvedValue({data:null,error:{code:'PGRST202'}});expect((await POST(req())).status).toBe(503);expect(m.create).not.toHaveBeenCalled();
});
it('configures existing verified identities without creating or resetting an Auth user',async()=>{
 expect((await POST(req({...body,action:'configure',userId:id,password:undefined}))).status).toBe(200);expect(m.create).not.toHaveBeenCalled();
});
it('returns the created user ID after incomplete provisioning, preventing duplicate creation on retries',async()=>{
 m.rpc.mockImplementation(async(name:string)=>({data:name==='list_internal_account_profiles'?[]:null,error:name==='list_internal_account_profiles'?null:{code:'40001'}}));const r=await POST(req());expect(r.status).toBe(503);expect(await r.json()).toEqual({error:'provisioning_incomplete',userId:id});expect(m.create).toHaveBeenCalledTimes(1);
});
it('passes explicit state and revision without granting or changing any role',async()=>{
 const r=await POST(req({action:'state',userId:id,active:'yes',revision:2,note:'FICTIONAL ACTIVATION',confirm:'on'}));expect(r.status).toBe(200);expect(m.rpc).toHaveBeenCalledExactlyOnceWith('set_internal_account_state',{p_user:id,p_active:true,p_revision:2,p_note:'FICTIONAL ACTIVATION'});expect(m.create).not.toHaveBeenCalled();
});
