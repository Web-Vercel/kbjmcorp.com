// @vitest-environment jsdom
import React from 'react';
import {render,screen,fireEvent,cleanup,waitFor} from '@testing-library/react';
import {afterEach,beforeEach,expect,it,vi} from 'vitest';
const state=vi.hoisted(()=>({path:'/en/account/statements'}));
vi.mock('next/navigation',()=>({usePathname:()=>state.path}));
import Switch,{languageHref} from '@/components/workspace/WorkspaceLanguageSwitch';
beforeEach(()=>{state.path='/en/account/statements';window.history.replaceState({},'',state.path+'?statement=fixture-id&wallet=own-wallet#receipt');});
afterEach(()=>{cleanup();vi.restoreAllMocks();});
const click=()=>{const link=screen.getByRole('link');const event=new MouseEvent('click',{bubbles:true,cancelable:true});link.dispatchEvent(event);return event;};

it('replaces only the leading locale and preserves record path, exact search and hash',()=>{
 expect(languageHref('/en/account/projects/record-zh','en','?q=%E4%B8%AD&wallet=x&month=2026-10','#version-2')).toBe('/zh/account/projects/record-zh?q=%E4%B8%AD&wallet=x&month=2026-10#version-2');
 expect(languageHref('/zh/agent/commissions','zh','page=2')).toBe('/en/agent/commissions?page=2');
 render(<Switch locale="en"/>);
 expect(screen.getByRole('navigation',{name:'Interface language'})).toBeTruthy();
 expect(screen.getByRole('link',{name:'中文'}).getAttribute('href')).toBe('/zh/account/statements?statement=fixture-id&wallet=own-wallet#receipt');
});

it('keeps edited text and cancels navigation when the user declines losing unsaved input',()=>{
 const confirm=vi.spyOn(window,'confirm').mockReturnValue(false);
 render(<><form><label>Note<textarea name="note"/></label></form><Switch locale="en"/></>);
 fireEvent.change(screen.getByLabelText('Note'),{target:{value:'Keep this draft'}});
 const event=click();expect(event.defaultPrevented).toBe(true);expect(confirm).toHaveBeenCalledOnce();
 expect((screen.getByLabelText('Note') as HTMLTextAreaElement).value).toBe('Keep this draft');
});

it('detects controlled fields even when React updates their defaultValue',()=>{
 const confirm=vi.spyOn(window,'confirm').mockReturnValue(false);
 function Form(){const [text,setText]=React.useState('original');return <form><label>Amount<input value={text} onChange={e=>setText(e.target.value)}/></label></form>;}
 render(<><Form/><Switch locale="en"/></>);fireEvent.change(screen.getByLabelText('Amount'),{target:{value:'changed'}});
 expect(click().defaultPrevented).toBe(true);expect(confirm).toHaveBeenCalledOnce();
});

it('does not warn for unchanged or restored fields, and reads the latest URL on click',()=>{
 const confirm=vi.spyOn(window,'confirm').mockReturnValue(false);
 render(<><form><label>Search<input defaultValue="original"/></label></form><Switch locale="en"/></>);
 fireEvent.change(screen.getByLabelText('Search'),{target:{value:'changed'}});fireEvent.change(screen.getByLabelText('Search'),{target:{value:'original'}});
 window.history.replaceState({},'',state.path+'?page=3#latest');
 // Prevent jsdom's unsupported real navigation after our handler runs.
 document.addEventListener('click',event=>event.preventDefault(),{once:true});click();
 expect(confirm).not.toHaveBeenCalled();expect(screen.getByRole('link').getAttribute('href')).toBe('/zh/account/statements?page=3#latest');
});

it('blocks switching while a form submission is pending, without submitting or resetting it',()=>{
 const alert=vi.spyOn(window,'alert').mockImplementation(()=>{}),submit=vi.fn();
 render(<><form aria-busy="true" onSubmit={submit}><input defaultValue="pending"/></form><Switch locale="en"/></>);
 expect(click().defaultPrevented).toBe(true);expect(alert).toHaveBeenCalledOnce();expect(submit).not.toHaveBeenCalled();
});

it('tracks forms inserted after initial mount and warns about a changed selection',async()=>{
 const confirm=vi.spyOn(window,'confirm').mockReturnValue(false);
 const view=render(<Switch locale="en"/>);
 view.rerender(<><form><label>Company<select defaultValue="a"><option value="a">A</option><option value="b">B</option></select></label></form><Switch locale="en"/></>);
 await waitFor(()=>expect(screen.getByLabelText('Company')).toBeTruthy());
 fireEvent.focusIn(screen.getByLabelText('Company'));fireEvent.change(screen.getByLabelText('Company'),{target:{value:'b'}});
 expect(click().defaultPrevented).toBe(true);expect(confirm).toHaveBeenCalledOnce();
});
