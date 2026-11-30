import {mkdirSync,readFileSync,writeFileSync} from 'node:fs';
import {renderToStaticMarkup} from 'react-dom/server';
import {expect,it,vi} from 'vitest';
const state=vi.hoisted(()=>({path:'/zh/admin'}));
vi.mock('next/navigation',()=>({usePathname:()=>state.path}));
vi.mock('@/components/SignOutButton',()=>({default:({locale}:{locale:string})=><button className="button">{locale==='zh'?'退出登录':'Sign out'}</button>}));
import Staff from '@/components/admin/StaffIdentityBar';
import External from '@/components/session/ExternalIdentityBar';
import switchClasses from '@/components/workspace/WorkspaceLanguageSwitch.module.css';
import identityClasses from '@/components/session/ExternalIdentityBar.module.css';

it('prepares bilingual staff and external identity bars using their actual scoped styles',()=>{
 const dir='/tmp/kbjm-workspace-language-visual';mkdirSync(dir,{recursive:true});
 let css=readFileSync('src/app/globals.css','utf8');
 for(const [file,classes] of [['workspace/WorkspaceLanguageSwitch',switchClasses],['session/ExternalIdentityBar',identityClasses]] as const){
  css+=readFileSync('src/components/'+file+'.module.css','utf8').replace(/\.([a-zA-Z][\w-]*)/g,(match,key)=>classes[key]?'.'+classes[key]:match);
 }
 for(const locale of ['zh','en'] as const)for(const kind of ['staff','client','agent'] as const){
  state.path=`/${locale}/${kind==='staff'?'admin':kind==='agent'?'agent':'account/transactions'}`;
  const bar=kind==='staff'?<Staff locale={locale} email="administrator@example.invalid" role="admin" context={{owner:true,roles:[],canSource:false,canPrepare:false,canReview:false,canSupport:false}}/>:<External locale={locale} email="business-account@example.invalid" label="TEST-ONLY Company" role={kind} company="TEST-ONLY Company"/>;
  const html=renderToStaticMarkup(bar);
  expect(html).toContain('中文');expect(html).toContain('English');expect(html).toContain('aria-current="true"');
  writeFileSync(`${dir}/${locale}-${kind}.html`,'<!doctype html><html lang="'+locale+'"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><style>'+css+'</style>'+html+'<main style="padding:32px"><h1>'+ (locale==='zh'?'工作总览':'Work overview')+'</h1></main></html>');
 }
});
