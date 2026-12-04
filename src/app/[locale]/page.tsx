import accessStyles from '@/components/PublicAccess.module.css';
import ChatGPTServices from '@/components/ChatGPTServices';
import CustomerExperience from '@/components/CustomerExperience';
import PartnersSection from '@/components/PartnersSection';
import PlatformShowcase from '@/components/PlatformShowcase';
import Link from "next/link";
import { notFound } from "next/navigation";
import { content } from "@/lib/content";
import InquiryForm from "@/components/InquiryForm";
import Faq from "@/components/Faq";
import HeroVisual from "@/components/HeroVisual";
import SiteHeader from "@/components/SiteHeader";
import SiteFooter from "@/components/SiteFooter";
import { serviceSlugs } from "@/lib/services";
export function generateStaticParams(){return [{locale:"zh"},{locale:"en"}];}
export async function generateMetadata({params}: {params:Promise<{locale:string}>}){const {locale}=await params; return {title:locale==="en"?"智点未来 | ChatGPT Advertising & Commerce":"智点未来 | ChatGPT 广告与电商接入",description:locale==="en"?"ChatGPT advertising and commerce integration for Chinese businesses: campaign planning, product catalogs, Product Feed preparation and market assessment.":"智点未来为中国企业提供 ChatGPT 广告代理与电商接入服务，涵盖广告策略、素材与投放管理，以及商品目录、Product Feed 梳理和目标市场评估。",alternates:{languages:{"zh-CN":"/zh",en:"/en"}}};}
export default async function Page({params}: {params:Promise<{locale:string}>}) {
 const {locale}=await params; if(locale!=="zh"&&locale!=="en")notFound(); const t=content[locale];
 return <><SiteHeader locale={locale}/> <main id="main"><section className="hero-stage"><div className="hero wrap"><div className="hero-copy"><p className="eyebrow"><span className="dot"/>{t.tag}</p><h1>{t.headline[0]}<br/><em>{t.headline[1]}</em></h1><div className="hero-description"><p className="intro">{t.intro}</p><p className="intro">{t.introSecondary}</p></div><div className="actions"><a className="text-link" href="#services">{t.secondary} ↓</a></div></div><HeroVisual locale={locale}/></div><svg className="hero-wave" viewBox="0 0 1440 180" preserveAspectRatio="none" aria-hidden="true"><path d="M0 0C230 180 380 170 570 130S830 130 960 180H0Z" fill="#edf7e6"/><path d="M0 92C200 180 330 180 485 155S710 80 910 180H0Z" fill="#f5faef"/></svg></section>
 <div className="market-strip"><div className="wrap market-inner"><p>{t.market}</p>{t.markets.map(m=><span key={m}>{m}<b aria-hidden="true">↗</b></span>)}</div></div>
 <ChatGPTServices locale={locale}/>
 <section className="section wrap" id="advertising-delivery"><p className="eyebrow">{t.serviceLabel}</p><div className="section-heading"><h2>{t.serviceTitle}</h2><p>{t.serviceIntro}</p></div><div className="services">{t.services.map(([n,title,desc,meta],i)=><article key={n}><div className="card-top"><span>{n}</span><span aria-hidden="true">↗</span></div><h3>{title}</h3><p>{desc}</p><small>{meta}</small><Link className="service-link" href={`/${locale}/services/${serviceSlugs[i]}`}>{locale==="zh"?"了解服务":"Explore service"} ↗</Link></article>)}</div></section>
 <CustomerExperience locale={locale}/>
 <PlatformShowcase locale={locale}/>
 <Faq locale={locale}/><PartnersSection locale={locale}/><section className="section wrap contact" id="contact"><div><p className="eyebrow">{t.contactLabel}</p><h2>{t.contactTitle}</h2><p>{t.contactText}</p><address className={accessStyles.contactDetails}><p><span>{locale === "zh" ? "地址：" : "Address: "}</span>{locale === "zh" ? "广东省深圳市南山区前海深港合作区南山街道前湾一路285号5楼" : "5th Floor, No. 285 Qianwan 1st Road, Nanshan Subdistrict, Qianhai Shenzhen–Hong Kong Cooperation Zone, Nanshan District, Shenzhen, Guangdong, China"}</p><p><span>{locale === "zh" ? "温哥华地址：" : "Vancouver address: "}</span>F14, Royal Bank Canada Building, 885 West Georgia Street, Vancouver, BC, Canada</p><p>{locale === "zh" ? "电话：" : "Phone: "}<a href="tel:+8613976007282">13976007282</a></p><p>{locale === "zh" ? "电邮：" : "Email: "}<a href="mailto:info@kbjmcorp.com">info@kbjmcorp.com</a></p></address><p className={accessStyles.staff}><Link href={`/${locale}/admin/login`}>{locale === "zh" ? "员工登录" : "Employee sign-in"} ↗</Link></p><p className={accessStyles.demo}><a href={`https://new-kbjmcorp-git-preview-tenant-isolation-kenny-ai-team.vercel.app/${locale}/access/login`} target="_blank" rel="noopener noreferrer">{locale === "zh" ? "后台演示 ↗" : "Workspace demo ↗"}</a><span>{locale === "zh" ? "使用体验账号登录，演示资料均为虚拟数据。" : "Sign in with a trial account. All demonstration data is fictional."}</span></p><div className="contact-mark" aria-hidden="true">Let’s<br/><em>go global.</em><span>↗</span></div></div><InquiryForm locale={locale}/></section></main>
 <SiteFooter locale={locale}/></>;
}
