import {afterEach,expect,it,vi} from 'vitest';
import {renderToStaticMarkup} from 'react-dom/server';
vi.mock('@/components/admin/AdminForm',()=>({default:({children}:{children:React.ReactNode})=><form>{children}</form>}));
import PartnerAutomation from '@/components/partners/PartnerAutomation';
const data=[{agentId:'b0000000-0000-4000-8000-000000000001',label:'Fixture agent',policy:null,status:null}];
afterEach(()=>vi.unstubAllEnvs());
it('does not offer automatic approval authorization in the initial Production release',()=>{
 vi.stubEnv('VERCEL_ENV','production');
 const html=renderToStaticMarkup(<PartnerAutomation data={data} owner locale="zh"/>);
 expect(html).toContain('本阶段暂未开放自动核算授权');
 expect(html).not.toContain('<form');expect(html).not.toContain('保存自动核算授权');
});
it('preserves owner authorization controls in Preview',()=>{
 vi.stubEnv('VERCEL_ENV','preview');
 expect(renderToStaticMarkup(<PartnerAutomation data={data} owner locale="zh"/>)).toContain('设置自动核算与批准授权');
 expect(renderToStaticMarkup(<PartnerAutomation data={data} owner={false} locale="zh"/>)).not.toContain('<form');
});
