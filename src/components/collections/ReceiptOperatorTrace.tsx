import {z} from 'zod';
import {formatDate} from '@/lib/admin/content';
const actor=z.object({userId:z.uuid(),label:z.string(),email:z.string().nullable(),at:z.string().nullable()});
export const receiptOperatorTraces=z.array(z.object({receiptId:z.uuid(),prepared:actor,reviewed:actor.nullable()}));
export type ReceiptTrace=z.infer<typeof receiptOperatorTraces>[number];
export default function ReceiptOperatorTrace({trace,locale}:{trace:ReceiptTrace|undefined;locale:'zh'|'en'}){
 const zh=locale==='zh';
 return <details><summary>{zh?'人员与时间记录':'People and timestamps'}</summary>{!trace?<p role="status">{zh?'人员记录暂不可用，请刷新核查。':'Operator details unavailable. Refresh and verify.'}</p>:<>
 <dl>{([['prepared',zh?'制单人':'Prepared by'],['reviewed',zh?'复核人':'Reviewed by']] as const).map(([key,title])=>{
  const a=trace[key];return <div key={key}><dt>{title}</dt><dd>{a?<><span data-workspace-value>{a.label}</span>{a.at&&<> · <time dateTime={a.at} data-workspace-value>{formatDate(a.at,locale)}</time></>}<details><summary>{zh?'账号标识':'Account identity'}</summary>{a.email&&<p data-workspace-value>{a.email}</p>}<p data-workspace-value>{a.userId}</p></details></>:<span>{zh?'尚无复核记录':'Not reviewed'}</span>}</dd></div>;
 })}</dl><p>{zh?'时间为温哥华时间；姓名和邮箱为当前账号资料，操作归属以保存的账号编号为准。':'Times use America/Vancouver. Names and emails reflect current account details; the recorded user ID identifies the operator.'}</p></>}</details>;
}
