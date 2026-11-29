import {expect,it} from 'vitest';
import {inspectProductionBoundary} from '../scripts/check-production-boundaries.mjs';
const fixture={VERCEL_ENV:'production',SUPABASE_URL:'https://productionfixture.supabase.co',EXPECTED_PRODUCTION_SUPABASE_REF:'productionfixture',SUPABASE_PUBLISHABLE_KEY:'sb_publishable_FIXTURE',SUPABASE_SECRET_KEY:'sb_secret_'+ 's'.repeat(40),AUTH_RATE_LIMIT_SECRET:'r'.repeat(40),NEXT_PUBLIC_TURNSTILE_SITE_KEY:'FICTIONAL-SITE',TURNSTILE_SECRET_KEY:'FICTIONAL-SECRET'};
it('accepts separate configured Production boundaries without claiming provider verification',()=>{expect(inspectProductionBoundary(fixture)).toMatchObject({passed:true,providerScopeVerified:false,captchaPairingVerified:false,backupVerified:false});});
it.each([{VERCEL_ENV:'preview'},{SUPABASE_URL:'https://ziijwwbcpuynkaxsbdvg.supabase.co'},{EXPECTED_PRODUCTION_SUPABASE_REF:'ziijwwbcpuynkaxsbdvg',SUPABASE_URL:'https://ziijwwbcpuynkaxsbdvg.supabase.co'},{AUTH_RATE_LIMIT_SECRET:fixture.SUPABASE_SECRET_KEY},{DEMO_LOGIN_ENABLED:'true'},{CLIENT_EMAIL_TEST_LOGIN_ENABLED:'true'},{COLLECTIONS_TEST_ORGANIZATION_ID:'fixture'},{SMS_AUTH_ENABLED:'true'},{CLIENT_APPLICATIONS_ENABLED:'true'},{SUPABASE_URL:'https://user:password@productionfixture.supabase.co'}])('rejects unsafe or incorrectly scoped configuration %j',bad=>{expect(inspectProductionBoundary({...fixture,...bad}).passed).toBe(false);});
it('never includes supplied secrets in diagnostic output and fails closed on missing configuration',()=>{const output=JSON.stringify(inspectProductionBoundary(fixture));for(const secret of [fixture.SUPABASE_SECRET_KEY,fixture.AUTH_RATE_LIMIT_SECRET,fixture.TURNSTILE_SECRET_KEY])expect(output).not.toContain(secret);expect(inspectProductionBoundary({}).passed).toBe(false);});
it.each([
 ['MONTHLY_AUTOMATION_ENABLED','monthly_automation_disabled'],
 ['MONTHLY_AUTO_RELEASE_ENABLED','automatic_statement_release_disabled'],
 ['PARTNER_AUTOMATION_ENABLED','partner_automation_disabled'],
])('blocks the initial staged release when %s is enabled',(flag,check)=>{
 const result=inspectProductionBoundary({...fixture,[flag]:'true'});
 expect(result.passed).toBe(false);
 expect(result.checks).toContainEqual({check,passed:false});
 expect(inspectProductionBoundary({...fixture,[flag]:'false'}).passed).toBe(true);
});
