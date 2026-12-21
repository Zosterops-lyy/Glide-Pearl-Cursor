// Offline browser fixture. All navigations are intercepted in the test context.
const { chromium } = require('playwright');
const assert = require('node:assert/strict');
const path = require('node:path');
const ext = __dirname;
const roles=['col-resize','row-resize','cell','vertical-text','zoom-in','zoom-out','grab','grabbing','copy','alias','context-menu'];
(async()=>{
 for (const scale of [1,2]) {
  const ctx=await chromium.launchPersistentContext('',{headless:true,channel:'chromium',deviceScaleFactor:scale,
    args:['--disable-extensions-except='+ext,'--load-extension='+ext]});
  try {
   const page=await ctx.newPage();
   const html='<meta http-equiv="Content-Security-Policy" content="default-src \'none\'; style-src \'unsafe-inline\'; img-src data:"><style>div{width:180px;height:28px} .drag:active{cursor:grabbing!important}</style>'+
    roles.concat(['text','pointer','ew-resize','default','none']).map(role=>'<div id="'+role+'" style="cursor:'+role+'"><span>fixture</span></div>').join('')+'<div class="drag" style="cursor:grab">drag</div>';
   await ctx.route('**/*',route=>route.fulfill({contentType:'text/html',body:html}));
   const hover=async sel=>{
    await page.locator(sel).hover();
    return page.locator(sel).evaluate(async x=>{await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)));return [x.getAttribute('data-glide-pearl'),getComputedStyle(x).cursor]});
   };
   await page.goto('https://chatgpt.com/');
   for(const role of roles) {
    const [attr,css]=await hover('#'+role+' span');
    assert.equal(attr,role);
    assert.ok(css.includes('data:image/png')&&css.endsWith(role),role+' '+css.slice(0,40));
    assert.equal(await page.locator('[data-glide-pearl]').count(),1);
   }
   for(const role of ['text','pointer','ew-resize','default','none']) assert.deepEqual(await hover('#'+role+' span'),[null,role]);
   await hover('.drag');await page.mouse.down();
   await page.waitForSelector('.drag[data-glide-pearl="grabbing"]',{timeout:2500});
   await page.mouse.up();await page.waitForSelector('.drag[data-glide-pearl="grab"]',{timeout:2500});
   await page.goto('https://example.org/');
   assert.deepEqual(await hover('#col-resize span'),[null,'col-resize']);
   console.log('PASS',scale+'x, 11 web roles, 5 passthroughs, active drag, release, origin isolation');
  }finally{await ctx.close()}
 }
})().catch(e=>{console.error(e);process.exitCode=1});
