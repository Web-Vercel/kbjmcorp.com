'use client';
import {useEffect,useRef,useState,type MouseEvent} from 'react';
import {usePathname} from 'next/navigation';
import styles from './WorkspaceLanguageSwitch.module.css';

type Control=HTMLInputElement|HTMLTextAreaElement|HTMLSelectElement;
const value=(field:Control)=>field instanceof HTMLInputElement&&(field.type==='checkbox'||field.type==='radio')?String(field.checked):field instanceof HTMLInputElement&&field.type==='file'?String(field.files?.length||0):field instanceof HTMLSelectElement?JSON.stringify([...field.selectedOptions].map(option=>option.value)):field.value;

export function languageHref(path:string,locale:'zh'|'en',search='',hash=''){
 return path.replace(/^\/(?:zh|en)(?=\/|$)/,locale==='zh'?'/en':'/zh')+(search?(search.startsWith('?')?search:'?'+search):'')+hash;
}

/** Same-origin navigation only: no sign-out, session mutation or business writes. */
export default function WorkspaceLanguageSwitch({locale,search=''}:{locale:'zh'|'en';search?:string}){
 const path=usePathname(),zh=locale==='zh';
 const [href,setHref]=useState(()=>languageHref(path,locale,search));
 const fields=useRef(new Map<Control,string>());
 useEffect(()=>{
  const updateHref=()=>setHref(languageHref(window.location.pathname,locale,window.location.search,window.location.hash));
  const remember=()=>document.querySelectorAll<Control>('form input:not([type=hidden]):not([type=submit]):not([type=button]):not([type=reset]),form textarea,form select').forEach(field=>{if(!fields.current.has(field))fields.current.set(field,value(field));});
  updateHref();remember();
  const observer=new MutationObserver(remember);observer.observe(document.body,{childList:true,subtree:true});
  document.addEventListener('focusin',remember,true);
  window.addEventListener('hashchange',updateHref);window.addEventListener('popstate',updateHref);
  const tracked=fields.current;
  return ()=>{observer.disconnect();tracked.clear();document.removeEventListener('focusin',remember,true);window.removeEventListener('hashchange',updateHref);window.removeEventListener('popstate',updateHref);};
 },[path,locale]);
 function switchLanguage(event:MouseEvent<HTMLAnchorElement>){
  // Read the live URL, including same-page filter/hash changes since the last render.
  event.currentTarget.href=languageHref(window.location.pathname,locale,window.location.search,window.location.hash);
  if(event.metaKey||event.ctrlKey||event.shiftKey||event.altKey||event.button!==0)return;
  if(document.querySelector('form[aria-busy="true"]')){
   event.preventDefault();window.alert(zh?'正在提交，请等待处理结果后再切换语言。':'A submission is in progress. Wait for its result before switching language.');return;
  }
  const changed=[...fields.current].some(([field,initial])=>field.isConnected&&field.form&&!field.disabled&&!('readOnly'in field&&field.readOnly)&&value(field)!==initial);
  if(changed&&!window.confirm(zh?'页面中有已更改的表单输入。切换语言可能丢失尚未保存的内容，是否继续？':'Form inputs have changed. Switching language may discard unsaved changes. Continue?'))event.preventDefault();
 }
 return <nav className={styles.switch} aria-label={zh?'界面语言':'Interface language'}><span lang={zh?'zh-CN':'en'} aria-current="true">{zh?'中文':'English'}</span><span aria-hidden="true">/</span><a href={href} hrefLang={zh?'en':'zh-CN'} lang={zh?'en':'zh-CN'} onClick={switchLanguage}>{zh?'English':'中文'}</a></nav>;
}
