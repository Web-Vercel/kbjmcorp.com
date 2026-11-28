'use client';
import {useRef,useState,type FormEvent} from 'react';
import {useRouter} from 'next/navigation';
import PasswordInput from '@/components/auth/PasswordInput';
import type {ManagedAccount} from '@/lib/live-access/managed-account';
import styles from './AccountMaintenance.module.css';
import {opsStatus} from '@/lib/operations/model';
export default function AccountMaintenance({locale,accounts}:{locale:'zh'|'en';accounts:ManagedAccount[]}){
 const zh=locale==='zh',router=useRouter(),lock=useRef(false);
 const [id,setId]=useState(''),[action,setAction]=useState<'password'|'email'>('password'),[busy,setBusy]=useState(false),[blocked,setBlocked]=useState(false),[message,setMessage]=useState(''),[pending,setPending]=useState<string>();
 const account=accounts.find(a=>a.userId===id);
 const role=(value:string)=>zh?({admin:'管理员',operator:'内部员工',client:'企业客户',agent:'代理',investor:'投资人',sales:'销售与客服'}[value]||value):value;
 const staffTitle=(a:ManagedAccount)=>a.role==='operator'?[role(a.role),...a.duties.map(d=>zh?({finance_preparer:'制单',finance_reviewer:'复核'}[d]||opsStatus(d,locale)):opsStatus(d,locale))].join(' · '):'';
 const pickerLabel=(a:ManagedAccount)=>{
  const title=staffTitle(a);
  if(title)return accounts.filter(other=>staffTitle(other)===title).length>1?`${title} · ${a.email}`:title;
  return [...new Set([a.label,a.email]),role(a.role)].filter(Boolean).join(' · ');
 };
 const labels:Record<string,[string,string]>={setup_required:['账号维护尚未就绪，请联系管理员确认配置。','Account maintenance is not configured.'],maintenance_conflict:['账号状态已变化或正在维护，请刷新核查。','Account changed or maintenance is in progress. Refresh.'],maintenance_uncertain:['结果待核查。请刷新列表，再核查并解除维护锁；不要重复提交修改。','Result unconfirmed. Refresh and reconcile maintenance before another change.'],maintenance_running:['操作可能仍在完成，请在一分钟后核查。','Maintenance may still be completing. Check again after one minute.'],email_exists:['该邮箱已被其他账号使用，请选择已核实的新邮箱。','Email is already in use.'],same_password:['新密码不能与原密码相同。','Choose a different password.'],weak_password:['新密码不满足安全要求，请换一个更强的密码。','Choose a stronger password.'],account_input_invalid:['邮箱或账号状态不符合要求，请刷新核查。','Check the email and account state.'],rate_limited:['操作较频繁，请稍后重试。','Too many requests. Try again later.']};
 async function send(body:unknown){const r=await fetch('/api/admin/account-credentials',{method:'POST',headers:{'Content-Type':'application/json'},signal:AbortSignal.timeout(60000),body:JSON.stringify(body)});return {r,data:await r.json()};}
 async function submit(event:FormEvent<HTMLFormElement>){
  event.preventDefault();if(lock.current||!account||account.self||blocked)return;
  const form=event.currentTarget,values=Object.fromEntries(new FormData(form));
  if(action==='password'&&values.password!==values.repeat){setMessage(zh?'两次新密码不一致。':'Passwords do not match.');return;}
  lock.current=true;setBusy(true);setMessage('');
  try{
   const {r,data}=await send({...values,action,userId:account.userId,expectedEmail:account.email,requestId:crypto.randomUUID()});
   if(r.ok&&data.ok===true){setBlocked(true);setMessage(zh?(action==='password'?'密码已重设，请让使用人用新密码重新登录。':'登录邮箱已更新，请使用新邮箱重新登录。原角色、企业归属和验证器保持不变。'):'Credentials updated. Sign in again; roles, company scope and authenticators are unchanged.');router.refresh();}
   else{setMessage((labels[data.error]||["操作未确认，请刷新核查。","Change unconfirmed. Refresh and verify."])[zh?0:1]);if(data.error==='maintenance_uncertain'){setPending(data.operationId);setBlocked(true);}if(data.error==='maintenance_conflict')setBlocked(true);}
  }catch{setBlocked(true);setMessage(zh?'连接中断，结果待核查。请刷新列表确认维护状态，不要重复提交。':'Connection interrupted. Refresh and verify before retrying.');}
  finally{for(const name of ['password','repeat']){const input=form.querySelector<HTMLInputElement>(`[name="${name}"]`);if(input)input.value='';}lock.current=false;setBusy(false);}
 }
 async function reconcile(){const operationId=pending||account?.operationId;if(!account||!operationId||lock.current)return;lock.current=true;setBusy(true);try{const {r,data}=await send({action:'reconcile',operationId,userId:account.userId,confirm:'on'});setMessage(r.ok&&data.ok===true?(zh?'维护状态已核查并解除锁定。请刷新列表，以实际登录结果为准；必要时重新设置密码。':'Maintenance reconciled. Refresh and verify sign-in; reset again if needed.'):(labels[data.error]||['核查未完成，请稍后重试。','Reconciliation incomplete. Retry later.'])[zh?0:1]);if(r.ok){setPending(undefined);setBlocked(false);router.refresh();}}catch{setMessage(zh?'核查连接失败，请稍后重试。':'Reconciliation unavailable. Retry later.');}finally{lock.current=false;setBusy(false);}}
 return <section className="admin-panel"><h2>{zh?'账号维护 · 密码与邮箱':'Account maintenance · Password and email'}</h2><p>{zh?'管理员可重设其他业务账号的密码或修改已核实的邮箱，无需原密码。操作记录会保留；原会话将失效，角色、企业归属及验证器不会被删除。':'Administrators can reset other managed accounts’ passwords or verified emails without the old password. Changes are audited and require fresh sign-in, preserving roles, company scope and authenticators.'}</p>
 <label className={styles.accountPicker}><span>{zh?'选择要维护的账号':'Select account'}</span><select value={id} disabled={busy} onChange={e=>{setId(e.target.value);setBlocked(false);setPending(undefined);setMessage('');}}><option value="">{zh?'请选择账号':'Select an account'}</option>{accounts.map(a=><option key={a.userId} value={a.userId}>{pickerLabel(a)}</option>)}</select></label>
 {account&&<><dl className="admin-facts"><dt>{zh?'登录邮箱':'Email'}</dt><dd>{account.email}</dd><dt>{zh?'角色／职责':'Role / duties'}</dt><dd>{role(account.role)}{account.duties.length?' · '+account.duties.map(r=>opsStatus(r,locale)).join('、'):''}</dd><dt>{zh?'企业／范围':'Company / scope'}</dt><dd>{account.company||(account.role==='agent'?(zh?'代理本人':'Own agent records'):(zh?'按内部职责授权':'Assigned responsibilities'))}</dd><dt>{zh?'账号状态':'Account state'}</dt><dd>{account.active?(zh?'使用中':'Active'):(zh?'已暂停':'Paused')}</dd></dl>
 {account.self?<p>{zh?'当前管理员本人的账号请通过密码恢复入口维护，避免误锁正在使用的管理会话。其他管理员可在此维护你的账号。':'Use password recovery for your current administrator account. Another administrator can maintain it here.'}</p>:account.locked||pending?<div><p role="alert">{zh?'上次维护尚未确认，账号暂时锁定。请等待至少一分钟，再核查实际邮箱并解除维护锁。':'Previous maintenance is unconfirmed. Wait at least one minute, then reconcile before another change.'}</p><button type="button" className="button" disabled={busy} onClick={reconcile}>{zh?'核查并解除维护锁':'Reconcile maintenance'}</button></div>:<form key={`${account.userId}:${action}`} className="admin-form" onSubmit={submit}><fieldset disabled={busy||blocked}><label>{zh?'维护操作':'Action'}<select value={action} onChange={e=>{setAction(e.target.value as 'password'|'email');setMessage('');}}><option value="password">{zh?'重设登录密码':'Reset password'}</option><option value="email">{zh?'修改登录邮箱':'Change email'}</option></select></label>
 {action==='password'?<><label>{zh?'新密码（至少16位）':'New password (16+ characters)'}<PasswordInput name="password" locale={locale} required minLength={16} maxLength={128} autoComplete="new-password"/></label><label>{zh?'再次输入新密码':'Repeat new password'}<PasswordInput name="repeat" locale={locale} required minLength={16} maxLength={128} autoComplete="new-password"/></label></>:<><label>{zh?'新的登录邮箱':'New sign-in email'}<input name="email" type="email" required maxLength={254}/></label><label><input name="emailVerified" type="checkbox" value="on" required/>{zh?'已通过业务渠道核实新邮箱归属，并获账号使用人授权。':'I verified the new mailbox and the account holder’s authorization.'}</label></>}
 <label>{zh?'操作原因':'Reason'}<textarea name="reason" required minLength={3} maxLength={1000}/></label><label><input name="confirm" type="checkbox" value="on" required/>{zh?'已核对目标账号并确认修改，要求其重新登录。':'I verified the target account and authorize fresh sign-in.'}</label><button className="button" type="submit">{busy?(zh?'正在处理…':'Working…'):action==='password'?(zh?'重设此账号密码':'Reset this account password'):(zh?'保存新登录邮箱':'Save new sign-in email')}</button></fieldset></form>}</>}
 <p role="status">{message}</p><button type="button" className="service-link" disabled={busy} onClick={()=>router.refresh()}>{zh?'刷新账号列表':'Refresh accounts'}</button></section>;
}
