import type { Locale } from "@/lib/content";

const copy = {
  zh: {
    title: "关联服务",
    intro: "从广告投放、佣金对账到系统定制与跨境结算，为出海业务提供配套支持。",
    services: [
      {
        title: "佣金账户管理服务",
        description: "按周期汇总广告消耗金额和增长率，依据合作协议核对返点比例、计算基数与应结金额，便于双方对账。",
      },
      {
        title: "广告投放管理服务",
        description: "协助制定广告策略、制作素材、管理预算，并根据投放数据持续优化。服务费可按广告预算的一定比例或按约定的固定金额收取。",
      },
      {
        title: "SaaS 定制技术服务",
        description: "基于自主研发的广告管理系统，按客户需求配置自动化开户、充值、广告管理、数据分析和 AI 素材制作等功能。",
      },
      {
        title: "跨境支付及结算服务",
        description: "在合同约定及适用法规允许的范围内，为中国客户提供人民币结算、外币支付、发票开具、预充值及账期管理服务。",
      },
    ],
  },
  en: {
    title: "Related Services",
    intro: "Support for international campaigns, commission reconciliation, custom software and cross-border settlement.",
    services: [
      {
        title: "Commission Account Management",
        description: "Track ad spend and growth by period, then reconcile rebate rates, eligible spend and amounts due against your partnership agreement.",
      },
      {
        title: "Ad Campaign Management",
        description: "We help plan campaigns, produce creative, manage budgets and optimize performance using campaign data. Fees can be a percentage of the ad budget or an agreed fixed amount.",
      },
      {
        title: "Custom SaaS and Technology Services",
        description: "Our in-house advertising platform can be configured for automated account setup, top-ups, campaign management, analytics and AI-assisted creative production.",
      },
      {
        title: "Cross-Border Payments and Settlement",
        description: "Where permitted by contract and applicable law, we support Chinese clients with RMB settlement, foreign-currency payments, invoicing, prepayments and payment terms.",
      },
    ],
  },
} satisfies Record<Locale, {
  title: string;
  intro: string;
  services: { title: string; description: string }[];
}>;

export default function RelatedServices({ locale }: { locale: Locale }) {
  const { title, intro, services } = copy[locale];

  return (
    <section className="section wrap" id="related-services" aria-labelledby="related-services-heading">
      <div className="section-heading">
        <h2 id="related-services-heading">{title}</h2>
        <p>{intro}</p>
      </div>
      <div className="services">
        {services.map(({ title, description }) => (
          <article key={title}>
            <h3>{title}</h3>
            <p>{description}</p>
          </article>
        ))}
      </div>
    </section>
  );
}
