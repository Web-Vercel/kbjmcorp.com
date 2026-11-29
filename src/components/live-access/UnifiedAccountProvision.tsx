'use client';
import {useRef,useState,type FormEvent} from 'react';
import {z} from 'zod';
import PasswordInput from '@/components/auth/PasswordInput';
const roles={client:['企业客户','Client'],agent:['代理','Agent'],investor:['投资人（全部业务只读）','Investor (all business, read only)'],sales:['销售','Sales'],admin:['管理员','Administrator'],finance_preparer:['财务制单','Finance preparer'],finance_reviewer:['财务复核','Finance reviewer'],ad_operations:['广告运营','Advertising operations']} as const;
type Role=keyof typeof roles;
export default function UnifiedAccountProvision({locale,internal,organizations,existing=false,staffProvisioningEnabled=true}:{locale:'zh'|'en';internal:boolean;organizations:{id:string;name:string}[];existing?:boolean;staffProvisioningEnabled?:boolean}){
 const zh=locale==='zh';const [role,setRole]=useState<Role|''>(''),[busy,setBusy]=useState(false),[done,setDone]=useState(false),[message,setMessage]=useState('');const lock=useRef(false);
 const staff=internal&&role!==''&&role!=='sales';
 async function submit(e:FormEvent<HTMLFormElement>){
  e.preventDefault();if(lock.current||done||!role||(internal&&!staffProvisioningEnabled&&role!=='sales'))return;const form=e.currentTarget,d=Object.fromEntries(new FormData(form));lock.current=true;setBusy(true);setMessage('');
  let endpoint='',payload:Record<string,unknown>={...d};
  if(staff){endpoint='/api/admin/internal-account';payload={...d,action:existing?'configure':'create',position:role};}
  else if(role==='agent'){
   endpoint=existing?'/api/partner-finance':'/api/admin/agent-create';
   if(existing)payload={...d,action:'agent_save',requestId:crypto.randomUUID(),revision:0,active:false};
  }else{endpoint=existing?'/api/admin/live-access':'/api/admin/live-account-create';payload={...d,role,...(existing?{active:'no',revision:0}:{})};}
  try{const r=await fetch(endpoint,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(payload),signal:AbortSignal.timeout(30000)});const result=await r.json();
   const confirmed=existing?(role==='agent'?result.receipt?.action==='agent_save'&&z.uuid().safeParse(result.receipt?.id).success:z.number().int().positive().safeParse(result.revision).success):z.uuid().safeParse(result.userId).success&&result.active===false&&(role==='agent'||staff||result.role===role&&result.organizationId===d.organizationId);
   if(r.ok&&result.ok===true&&confirmed){setDone(true);setMessage(zh?'账号及授权已保存为暂停状态。请刷新核对身份与范围，再启用。':'Account access saved paused. Refresh, verify identity and scope, then enable.');}
   else if(result.error==='provisioning_incomplete'){setDone(true);setMessage((zh?'登录用户已创建，授权未完成。不要重复创建；用“为已有登录账号配置权限”补齐。用户编号：':'Sign-in user created, authorization incomplete. Do not recreate; use the existing-account form. User ID: ')+result.userId);}
   else if(result.error==='setup_required'){setMessage(zh?'账号配置尚未就绪，请联系管理员完成配置。':'Account setup is not ready.');}
   else if(r.ok||r.status>=500||result.error==='unconfirmed'){setDone(true);setMessage(zh?'结果待核查。请先刷新并核对已有账号，不要重复创建或提交。':'Result unconfirmed. Refresh and verify existing accounts before another submission.');}
   else setMessage(result.error==='setup_required'?(zh?'账号配置尚未就绪，请联系管理员完成配置。':'Account setup is not ready.'):result.error==='conflict'||result.error==='create_failed'?(zh?'账号或授权已存在或已变化，请核对原记录，不要重复创建。':'Account or access already exists or changed; verify the original.'):zh?'未保存，请核对身份、邮箱、角色及授权范围。':'Not saved. Verify identity, email, role and scope.');
  }catch{setDone(true);setMessage(zh?'连接中断，结果待核查。先检查已有账号，不要重复创建。':'Connection interrupted; result unconfirmed. Verify existing accounts before recreating.');}
  finally{const password=form.querySelector<HTMLInputElement>('[name="password"]');if(password)password.value='';lock.current=false;setBusy(false);}
 }
 return <details className="admin-panel"><summary>{existing?(zh?'为已有登录账号配置权限':'Configure access for an existing login account'):(zh?'新建登录账号并配置权限':'Create login account and configure access')}</summary><p>{zh?(existing?'用于已存在但尚未配置身份的登录账号；不会修改密码或将已有客户、代理、员工互相转换。':'先选择身份，再填写对应资料。创建后默认暂停，不发送邮件；请安全保管初始密码。'):(existing?'For an existing sign-in without assigned identity; does not reset passwords or convert existing roles.':'Choose an identity and complete its fields. New accounts start paused; no email is sent.')}</p><form className="admin-form" onSubmit={submit}><fieldset disabled={busy||done} style={{display:'grid',gap:'1rem',border:0,padding:0,margin:0}}><label>{zh?'角色':'Role'}<select value={role} required onChange={e=>{setRole(e.target.value as Role);setMessage('');}}><option value="">{zh?'请选择':'Select'}</option>{(internal?(staffProvisioningEnabled?['admin','finance_preparer','finance_reviewer','ad_operations','sales']:['sales']):['client','agent','investor']).map(r=><option key={r} value={r}>{roles[r as Role][zh?0:1]}</option>)}</select></label>{role&&<div key={role} style={{display:'grid',gap:'1rem'}}>
 {existing&&<label>{zh?'已有登录用户编号（Auth User UUID）':'Existing Auth user UUID'}<input name="userId" required/></label>}
 <label>{zh?'已核实的登录邮箱':'Verified sign-in email'}<input name="email" type="email" required maxLength={254}/></label>
 {!existing&&<label>{zh?'初始密码（至少16位）':'Initial password (16+ characters)'}<PasswordInput locale={locale} name="password" required minLength={16} maxLength={128} autoComplete="new-password"/></label>}
 <label>{zh?'账号名称':'Account name'}<input name="label" required minLength={3} maxLength={80}/></label>
 {role==='agent'?<p>{zh?'代理使用独立协议授权，可关联多个客户；这里不指定单一企业。客户归属与佣金约定在代理管理中配置。':'Agents use separate agreement access and can serve multiple clients. Configure client assignments and commission terms in agent management.'}</p>:staff?<p>{role==='admin'?(zh?'管理员拥有跨单位管理权限，请谨慎核实授权。':'Administrators have cross-unit management authority; verify authorization.'):(zh?`运营单位：${role==='ad_operations'?'KBJM 加拿大':'中国智点未来'}。只配置所选岗位；制单与复核保持独立。`:'Only the selected operating responsibility is assigned. Preparation and review remain separate.')}</p>:<><label>{role==='investor'?(zh?'身份登记企业（不限制既有全部业务只读范围）':'Registration company (existing all-business read-only scope preserved)'):(zh?'负责／所属企业':'Assigned company')}<select name="organizationId" required defaultValue=""><option value="">{zh?'请选择正确企业':'Select company'}</option>{organizations.map(o=><option key={o.id} value={o.id}>{o.name}</option>)}</select></label>{role==='sales'&&<p>{zh?'销售保持现有按企业授权，不授予管理员、制单或复核权限。':'Sales retain company-scoped access, without administrator or finance approval authority.'}</p>}</>}
 <label>{role==='agent'?(zh?'代理协议及身份核实依据':'Agent agreement and identity verification'):(zh?'授权依据':'Authorization basis')}<textarea name="note" required minLength={3} maxLength={1000}/></label>
 {role==='admin'&&<label className="admin-checkbox"><input type="checkbox" name="adminConfirm" required/>{zh?'明确授权此账号担任系统管理员，知悉其跨单位管理权限。':'I explicitly authorize system administrator access across operating units.'}</label>}
 <label className="admin-checkbox"><input name="confirm" type="checkbox" required/>{zh?'已核实邮箱归属、使用人身份及上述授权范围。':'I verified mailbox ownership, identity and authorization scope.'}</label>
 <button className="button" type="submit">{busy?(zh?'正在保存…':'Saving…'):(zh?'保存账号与授权，保持暂停':'Save account access, keep paused')}</button></div>}</fieldset><p role="status">{message}</p>{done&&<button className="button" type="button" onClick={()=>window.location.reload()}>{zh?'刷新账号列表':'Refresh accounts'}</button>}</form></details>;
}
