// npm prebuild runs before Next. Diagnostics contain check names and booleans only.
import {inspectProductionBoundary} from './check-production-boundaries.mjs';

if(process.env.VERCEL_ENV==='production'){
 const result=inspectProductionBoundary({
  ...process.env,
  EXPECTED_PRODUCTION_SUPABASE_REF:'rywmjguhvnppfxwhherl',
  EXPECTED_PREVIEW_SUPABASE_REF:'ziijwwbcpuynkaxsbdvg',
 });
 console.log(JSON.stringify(result,null,2));
 if(!result.passed)process.exitCode=1;
}
