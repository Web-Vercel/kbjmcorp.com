import {beforeEach,it,expect,vi} from 'vitest';
import {renderToStaticMarkup} from 'react-dom/server';
const m=vi.hoisted(()=>({operations:vi.fn(),from:vi.fn(),testOrg:null as string|null,companies:[] as {id:string;name:string}[],queries:[] as Array<{table:string;ops:string[]}>}));
vi.mock('@/lib/operations/server',()=>({requireOperations:m.operations}));vi.mock('@/lib/collections/test-mode',()=>({collectionTestOrganization:()=>m.testOrg,previewTestCompanies:async()=>m.companies,testAccountNumber:'TEST-NOT-PAYABLE-001'}));vi.mock('next/navigation',()=>({notFound:()=>{throw Error('Not found');},useRouter:()=>({refresh:vi.fn(),push:vi.fn()})}));
import Page from '@/app/[locale]/operations/collections/page';
const org='b0000000-0000-4000-8000-000000000001',other='b0000000-0000-4000-8000-000000000002';
beforeEach(()=>{vi.clearAllMocks();m.testOrg=null;m.companies=[];m.queries=[];m.from.mockImplementation((table:string)=>{const q={table,ops:[] as string[]};m.queries.push(q);const filters:Record<string,string>={};const chain={select:()=>chain,order:()=>chain,eq:(k:string,v:string)=>{q.ops.push('eq:'+k);filters[k]=v;return chain;},limit:async()=>{q.ops.push('limit');const data=table==='organizations'?[{id:org,name:'SELECTED COMPANY'},{id:other,name:'OTHER COMPANY'}]:table==='client_wallets'?[{id:org,organization_id:org,currency:'CNY'},{id:other,organization_id:other,currency:'CNY'}]:table==='collection_accounts'?[{id:org,legal_name:'FICTIONAL RECEIVER',bank_name:'FICTIONAL BANK',account_number:'TEST-NOT-PAYABLE-001',active:true}]:[];return {data:data.filter(row=>Object.entries(filters).every(([k,v])=>(row as Record<string,unknown>)[k]===v)),error:null};}};return chain;});m.operations.mockResolvedValue({context:{owner:true,canPrepare:true,canReview:true},user:{id:'user'},client:{from:m.from}});});
it('filters wallet, notices and receipts to the selected company before applying limits',async()=>{const html=renderToStaticMarkup(await Page({params:Promise.resolve({locale:'zh'}),searchParams:Promise.resolve({company:org,month:'2026-10'})}));expect(html).toContain('SELECTED COMPANY');expect(html).not.toContain('OTHER COMPANY');expect(html).toContain('month=2026-10');expect(html).toContain('<summary>收款配置（首次设置或变更时使用）</summary>');for(const table of ['client_wallets','bank_receipts','client_topups']){const ops=m.queries.find(q=>q.table===table)!.ops;expect(ops.indexOf('eq:organization_id')).toBeLessThan(ops.indexOf('limit'));}});
it('refuses a different company while in fictional collection mode without querying bank data',async()=>{m.testOrg=other;const html=renderToStaticMarkup(await Page({params:Promise.resolve({locale:'zh'}),searchParams:Promise.resolve({company:org})}));expect(html).toContain('当前企业不能在测试收款模式办理');expect(m.from).not.toHaveBeenCalled();expect(html).not.toContain('登记实际到账');});
it('anchors receipt records and only offers independent review on pending records',async()=>{
 const original=m.from.getMockImplementation()!;let status='pending',preparedBy='another-user';
 m.from.mockImplementation((table:string)=>{if(table!=='bank_receipts')return original(table);const chain={select:()=>chain,order:()=>chain,eq:()=>chain,limit:async()=>({error:null,data:[{id:other,wallet_id:org,organization_id:org,collection_account_id:org,amount_minor:100001,payer_name:'FICTIONAL PAYER',bank_reference:'FICTIONAL REF',booked_date:'2026-11-06',evidence_reference:'FICTIONAL EVIDENCE',status,prepared_by:preparedBy,review_note:null}]})};return chain;});
 const render=async()=>renderToStaticMarkup(await Page({params:Promise.resolve({locale:'zh'}),searchParams:Promise.resolve({company:org,month:'2026-10'})}));
 let html=await render();expect(html).toContain(`id="bank-receipt-${other}"`);expect(html).toContain('确认复核结果');expect(html).toContain(`name="receiptId" value="${other}"`);
 status='credited';html=await render();expect(html).toContain('已复核入账');expect(html).not.toContain('确认复核结果');
 status='pending';preparedBy='user';html=await render();expect(html).toContain('制单人不能审核自己的到账记录');expect(html).not.toContain('确认复核结果');
});
it('keeps reviewer accounts out of receipt preparation and bank-account configuration',async()=>{
 m.operations.mockResolvedValue({context:{owner:false,canPrepare:false,canReview:true},user:{id:'reviewer'},client:{from:m.from}});
 const html=renderToStaticMarkup(await Page({params:Promise.resolve({locale:'zh'}),searchParams:Promise.resolve({company:org})}));expect(html).toContain('到账核对记录');expect(html).not.toContain('登记实际到账');expect(html).not.toContain('收款配置（首次设置或变更时使用）');
});

it('offers only authorized companies and allows selecting their own wallet in Preview test mode',async()=>{
 m.testOrg=other;m.companies=[{id:other,name:'LEGACY TEST'},{id:org,name:'SELECTED COMPANY'}];
 const html=renderToStaticMarkup(await Page({params:Promise.resolve({locale:'zh'}),searchParams:Promise.resolve({company:org})}));
 expect(html).toContain('选择测试客户企业');expect(html).toContain('SELECTED COMPANY');expect(html).toContain('提交独立复核');expect(html).not.toContain('当前企业不能在测试收款模式办理');
});
