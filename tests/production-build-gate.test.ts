import {spawnSync} from 'node:child_process';
import {readFileSync} from 'node:fs';
import {expect,it} from 'vitest';

const fixture={
 NODE_ENV:'production' as const,
 PATH:process.env.PATH,
 VERCEL_ENV:'production',
 SUPABASE_URL:'https://rywmjguhvnppfxwhherl.supabase.co',
 SUPABASE_PUBLISHABLE_KEY:'sb_publishable_FIXTURE',
 SUPABASE_SECRET_KEY:'sb_secret_'+'s'.repeat(40),
 AUTH_RATE_LIMIT_SECRET:'r'.repeat(40),
 NEXT_PUBLIC_TURNSTILE_SITE_KEY:'FICTIONAL-SITE',
 TURNSTILE_SECRET_KEY:'FICTIONAL-SECRET',
};
const run=(env:NodeJS.ProcessEnv)=>spawnSync(process.execPath,['scripts/check-production-build.mjs'],{env,encoding:'utf8'});

it('runs the production gate before the normal npm build lifecycle',()=>{
 const pkg=JSON.parse(readFileSync('package.json','utf8'));
 const vercel=JSON.parse(readFileSync('vercel.json','utf8'));
 expect(pkg.scripts.prebuild).toBe('node scripts/check-production-build.mjs');
 expect(vercel.buildCommand).toBe('npm run build');
 expect(run({...fixture,VERCEL_ENV:'preview',SUPABASE_SECRET_KEY:''}).status).toBe(0);
 expect(run({...fixture,SUPABASE_SECRET_KEY:''}).status).toBe(1);
});

it('accepts configured boundaries without printing secrets or claiming provider verification',()=>{
 const result=run(fixture);
 expect(result.status).toBe(0);
 expect(JSON.parse(result.stdout)).toMatchObject({passed:true,providerScopeVerified:false,captchaPairingVerified:false});
 for(const secret of [fixture.SUPABASE_SECRET_KEY,fixture.AUTH_RATE_LIMIT_SECRET,fixture.TURNSTILE_SECRET_KEY]){
  expect(result.stdout+result.stderr).not.toContain(secret);
 }
});

it('rejects Preview project configuration even if environment overrides try to redefine the production project',()=>{
 const result=run({...fixture,SUPABASE_URL:'https://ziijwwbcpuynkaxsbdvg.supabase.co',EXPECTED_PRODUCTION_SUPABASE_REF:'ziijwwbcpuynkaxsbdvg',EXPECTED_PREVIEW_SUPABASE_REF:'different'});
 expect(result.status).toBe(1);
 expect(JSON.parse(result.stdout).checks).toContainEqual({check:'separate_project_identity',passed:false});
});
