import {afterEach,expect,it,vi} from 'vitest';
import {authorizedTestOrganization,validTestWallet,collectionTestOrganization} from '@/lib/collections/test-mode';
const id='aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';
afterEach(()=>vi.unstubAllEnvs());
it.each(['production','development',''])('does not activate test mode in %s',env=>{vi.stubEnv('VERCEL_ENV',env);vi.stubEnv('COLLECTIONS_TEST_ORGANIZATION_ID',id);expect(collectionTestOrganization()).toBeNull();});
it('requires an explicit valid Preview organization and fails closed on malformed configuration',()=>{vi.stubEnv('VERCEL_ENV','preview');vi.stubEnv('COLLECTIONS_TEST_ORGANIZATION_ID','');expect(collectionTestOrganization()).toBeNull();vi.stubEnv('COLLECTIONS_TEST_ORGANIZATION_ID','bad');expect(()=>collectionTestOrganization()).toThrow();vi.stubEnv('COLLECTIONS_TEST_ORGANIZATION_ID',id);expect(collectionTestOrganization()).toBe(id);});

it('permits only a server-verified approved binding wallet, preserving the legacy scope and currency checks',async()=>{
 vi.stubEnv('VERCEL_ENV','preview');vi.stubEnv('COLLECTIONS_TEST_ORGANIZATION_ID',id);
 const org='bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb';let currency='CNY';
 const rpc=vi.fn().mockResolvedValue({data:true,error:null});const chain={select:()=>chain,eq:()=>chain,maybeSingle:async()=>({data:{organization_id:org,currency},error:null})};const client={rpc,from:()=>chain} as any;
 expect(await validTestWallet(client,'wallet',id)).toBe(true);expect(rpc).toHaveBeenCalledWith('preview_billing_test_org',{p_org:org});
 rpc.mockResolvedValue({data:null,error:{message:'unavailable'}});expect(await authorizedTestOrganization(client,org)).toBe(false);
 currency='USD';expect(await validTestWallet(client,'wallet',id)).toBe(false);
 vi.stubEnv('VERCEL_ENV','production');rpc.mockClear();expect(await authorizedTestOrganization(client,org)).toBe(false);expect(rpc).not.toHaveBeenCalled();
});
