// @vitest-environment jsdom
import {afterEach,expect,it,vi} from 'vitest';
import {cleanup,render,screen,within} from '@testing-library/react';
vi.mock('next/navigation',()=>({useRouter:()=>({refresh:vi.fn()})}));
import RealAccountCreate from '@/components/live-access/RealAccountCreate';
afterEach(cleanup);
it('offers client and investor roles without employee sales on the external account page',()=>{
 render(<RealAccountCreate locale="zh" organizations={[]}/>);
 const roles=within(screen.getByLabelText('角色'));
 expect(roles.getByRole('option',{hidden:true,name:'企业客户'})).toBeTruthy();
 expect(roles.getByRole('option',{hidden:true,name:'投资人（全部业务只读）'})).toBeTruthy();
 expect(roles.queryByRole('option',{hidden:true,name:'销售与客服'})).toBeNull();
});
it('offers the existing sales role only on the internal account page',()=>{
 render(<RealAccountCreate locale="zh" organizations={[]} internal/>);
 const roles=within(screen.getByLabelText('角色'));
 expect(roles.getByRole('option',{hidden:true,name:'销售与客服'})).toBeTruthy();
 expect(roles.queryByRole('option',{hidden:true,name:'企业客户'})).toBeNull();
 expect(roles.queryByRole('option',{hidden:true,name:'投资人（全部业务只读）'})).toBeNull();
});
