import { notFound } from "next/navigation";
import SiteHeader from "@/components/SiteHeader";
import SiteFooter from "@/components/SiteFooter";

type Props = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Props) {
  return { title: (await params).locale === "zh" ? "关于我们 | KBJM" : "About Us | KBJM" };
}

export default async function About({ params }: Props) {
  const { locale } = await params;
  if (locale !== "zh" && locale !== "en") notFound();
  const zh = locale === "zh";
  const offices = [
    {
      region: zh ? "加拿大 | 温哥华" : "Canada | Vancouver",
      name: "Auratic Canada Inc",
      description: zh
        ? "加拿大团队负责平台管理、技术开发和数字广告支持服务，并协调各国际市场的日常运营。"
        : "Our Canadian operations focus on platform management, technology development, digital advertising support services, and operational coordination across our international markets.",
    },
    {
      region: zh ? "中国香港" : "Hong Kong",
      name: "KBJM Digital Limited",
      description: zh
        ? "KBJM Digital Limited 是我们在香港的业务主体，负责国际广告合作、商务协议和跨境结算协调，并维护与国际广告服务商的合作关系。"
        : "KBJM Digital Limited is our Hong Kong business entity, responsible for international advertising partnerships, commercial agreements, cross-border commercial settlement coordination, and relationships with international advertising service providers.",
    },
    {
      region: zh ? "中国内地 | 深圳" : "Mainland China | Shenzhen",
      name: "深圳市智点未来信息科技有限公司",
      description: zh
        ? "中国内地团队负责本地业务拓展、广告客户开发、中文客户支持和客户关系管理，帮助中国企业通过数字广告开拓国际市场。"
        : "Our mainland China operations focus on local business development, advertiser acquisition, Chinese-language customer support, and client relationship management, helping Chinese businesses reach international markets through digital advertising.",
    },
  ];

  return <>
    <SiteHeader locale={locale} path="/about" />
    <main id="main" className="section wrap detail-page privacy-page">
      <p className="eyebrow">KBJM</p>
      <h1>{zh ? "关于我们" : "About Us"}</h1>
      <p className="detail-intro">{zh
        ? "KBJM 是一个提供跨境数字广告与技术解决方案的品牌，在温哥华、香港和深圳开展业务。"
        : "KBJM is a cross-border digital advertising and technology solutions brand with business operations in Vancouver, Hong Kong, and Shenzhen."}</p>
      <p style={{ lineHeight: 1.9 }}>{zh
        ? "加拿大、香港和中国内地的团队通过统一的数字广告与业务管理平台，共同开展客户开发、广告投放协调、账单管理、客户支持和日常运营工作。"
        : "Our integrated digital advertising and business management platform brings together our regional teams across Canada, Hong Kong, and mainland China, supporting collaboration in client acquisition, campaign coordination, billing, customer support, and business operations."}</p>
      <section>
        <h2>{zh ? "全球业务架构" : "Our Global Business Structure"}</h2>
        {offices.map(({ region, name, description }) => (
          <section key={name}>
            <h3 style={{ color: "var(--green)" }}>{region}</h3>
            <p><strong style={{ color: "var(--ink)" }}>{name}</strong></p>
            <p>{description}</p>
          </section>
        ))}
      </section>
      <section>
        <h2>{zh ? "统一平台，跨地区协作" : "One Platform, Connected Operations"}</h2>
        <p><a style={{ color: "var(--green)", textDecoration: "underline" }} href="https://www.kbjmcorp.com">www.kbjmcorp.com</a>{zh
          ? " 是我们在加拿大、香港和中国内地共用的数字广告与业务管理平台。"
          : " serves as a shared digital advertising and business management platform for our operations across Canada, Hong Kong, and mainland China."}</p>
        <p>{zh
          ? "广告主可以登录账户，查看广告投放和项目进度、核对账单，并与客服团队沟通。各地区团队通过统一的运营系统协调服务，确保业务记录一致。"
          : "Through this platform, advertisers can access their accounts, view campaign and project progress, review billing information, and communicate with our support team. Our regional teams collaborate through a centralized operational system to coordinate services and maintain consistent business records."}</p>
      </section>
    </main>
    <SiteFooter locale={locale} />
  </>;
}
