// @vitest-environment jsdom
import {afterEach,expect,it,vi} from 'vitest';
import {cleanup,render,screen,within,fireEvent} from '@testing-library/react';
import Provision from '@/components/live-access/UnifiedAccountProvision';
afterEach(()=>{cleanup();vi.unstubAllGlobals();});
it('keeps sales usable while hiding staff provisioning roles when unavailable',()=>{
 render(<Provision locale="zh" internal organizations={[]} staffProvisioningEnabled={false}/>);
 const choices=within(screen.getByLabelText('角色'));
 expect(choices.getByRole('option',{hidden:true,name:'销售'})).toBeTruthy();
 for(const name of ['管理员','财务制单','财务复核','广告运营'])expect(choices.queryByRole('option',{hidden:true,name})).toBeNull();
 fireEvent.change(screen.getByLabelText('角色'),{target:{value:'sales'}});
 expect(screen.getByLabelText('负责／所属企业')).toBeTruthy();
});
it('offers all external identities including agents without internal roles',()=>{
 render(<Provision locale="zh" internal={false} organizations={[]}/>);const roles=within(screen.getByLabelText('角色'));
 for(const name of ['企业客户','代理','投资人（全部业务只读）'])expect(roles.getByRole('option',{hidden:true,name})).toBeTruthy();
 expect(roles.queryByRole('option',{hidden:true,name:'销售'})).toBeNull();
 fireEvent.change(screen.getByLabelText('角色'),{target:{value:'agent'}});expect(screen.queryByLabelText('负责／所属企业')).toBeNull();expect(screen.getByText(/代理使用独立协议授权/)).toBeTruthy();
});
it('offers internal posts and requires explicit administrator consent without a client company selector',()=>{
 render(<Provision locale="zh" internal organizations={[]}/>);const roles=within(screen.getByLabelText('角色'));
 for(const name of ['管理员','财务制单','财务复核','广告运营','销售'])expect(roles.getByRole('option',{hidden:true,name})).toBeTruthy();
 expect(roles.queryByRole('option',{hidden:true,name:'代理'})).toBeNull();fireEvent.change(screen.getByLabelText('角色'),{target:{value:'admin'}});
 expect(screen.getByLabelText('明确授权此账号担任系统管理员，知悉其跨单位管理权限。')).toBeTruthy();expect(screen.queryByLabelText('负责／所属企业')).toBeNull();
});
it('keeps company scope for sales and existing-user configuration separate from password creation',()=>{
 render(<Provision locale="zh" internal organizations={[]} existing/>);fireEvent.change(screen.getByLabelText('角色'),{target:{value:'sales'}});
 expect(screen.getByLabelText('负责／所属企业')).toBeTruthy();expect(screen.getByLabelText('已有登录用户编号（Auth User UUID）')).toBeTruthy();expect(screen.queryByLabelText('初始密码（至少16位）')).toBeNull();
});
it('routes existing agents to their dedicated agreement authorization without a company grant',async()=>{
 const fetcher=vi.fn().mockResolvedValue({ok:true,status:200,json:async()=>({ok:true,receipt:{id:'b0000000-0000-4000-8000-000000000001',action:'agent_save'}})});vi.stubGlobal('fetch',fetcher);
 render(<Provision locale="zh" internal={false} organizations={[]} existing/>);fireEvent.change(screen.getByLabelText('角色'),{target:{value:'agent'}});
 fireEvent.change(screen.getByLabelText('已有登录用户编号（Auth User UUID）'),{target:{value:'b0000000-0000-4000-8000-000000000001'}});fireEvent.change(screen.getByLabelText('已核实的登录邮箱'),{target:{value:'agent@example.test'}});fireEvent.change(screen.getByLabelText('账号名称'),{target:{value:'FICTIONAL AGENT'}});fireEvent.change(screen.getByLabelText('代理协议及身份核实依据'),{target:{value:'FICTIONAL AGREEMENT'}});fireEvent.click(screen.getByLabelText('已核实邮箱归属、使用人身份及上述授权范围。'));
 fireEvent.submit(screen.getByText('保存账号与授权，保持暂停').closest('form')!);
 await vi.waitFor(()=>expect(screen.getByRole('status').textContent).toContain('已保存为暂停状态'));
 expect(fetcher.mock.calls[0][0]).toBe('/api/partner-finance');const payload=JSON.parse(fetcher.mock.calls[0][1].body);expect(payload).toMatchObject({action:'agent_save',revision:0,active:false});expect(payload.organizationId).toBeUndefined();
});
