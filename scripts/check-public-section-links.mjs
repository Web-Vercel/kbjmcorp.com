import {chromium,expect} from '@playwright/test';
import assert from 'node:assert/strict';

const base=process.env.SECTION_LINK_BASE_URL||'http://127.0.0.1:3038';
assert(['127.0.0.1','localhost','[::1]'].includes(new URL(base).hostname),'Use a local application instance.');
const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||'/usr/bin/chromium',headless:true,args:['--no-sandbox']});
let checks=0;
try{
 for(const locale of ['zh','en'])for(const width of [390,1440]){
  const page=await browser.newPage({viewport:{width,height:900}});
  await page.goto(`${base}/${locale}`,{waitUntil:'networkidle'});
  await page.evaluate(()=>window.__sectionLinkProbe=true);
  async function follow(hash){
   // Disable animation in this check so an earlier smooth scroll cannot race the reset.
   await page.evaluate(()=>{document.documentElement.style.scrollBehavior='auto';window.scrollTo(0,0);});
   await expect.poll(()=>page.evaluate(()=>scrollY)).toBe(0);
   if(width<850)await page.getByRole('button',{name:locale==='zh'?'菜单':'Menu',exact:false}).click();
   const nav=width<850?page.locator('nav[id^="mobile-navigation-"]'):page.locator('.header > nav');
   await nav.locator(`a[href="/${locale}#${hash}"]`).click();
   await expect.poll(()=>new URL(page.url()).hash).toBe('#'+hash);
   await expect.poll(()=>page.locator('#'+hash).evaluate(element=>{
    const top=element.getBoundingClientRect().top;return top>=-2&&top<90;
   })).toBe(true);
   if(width<850)await expect(page.locator('.menu-toggle')).toHaveAttribute('aria-expanded','false');
   checks++;
  }
  // First click, then repeated clicks while the URL already has this exact hash.
  for(const hash of ['contact','services','partners'])for(let repeat=0;repeat<3;repeat++)await follow(hash);
  if(width<850)for(let repeat=0;repeat<2;repeat++)await follow('faq');
  assert.equal(await page.evaluate(()=>window.__sectionLinkProbe),true,'Same-page section navigation must not reload the document.');
  await page.goto(`${base}/${locale}/platforms/google-ads`,{waitUntil:'networkidle'});
  await follow('contact');
  await page.close();
 }
 console.log(JSON.stringify({passed:true,checks,languages:['zh','en'],widths:[390,1440],sameHashRepeat:true,crossPage:true,formSubmissions:0}));
}finally{await browser.close();}
