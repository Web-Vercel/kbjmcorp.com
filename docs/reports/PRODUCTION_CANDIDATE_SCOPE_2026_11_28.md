# 候选与当前正式版差异

核对基线：用户Vercel截图当前Ready正式提交`db5ce9e`，分支next-rebuild。被核对候选`6c7af71`，本记录之后的文档提交需作为后续提交单独记录。

共270个差异文件：95个src/public运行文件、27个数据库文件、65个测试文件、83个其他文件（主要文档/脚本）。此数字不是风险级别或发布许可。

## 已核对保留项

- `public/`资源与正式基线无差异。
- 受保护首页、content/services/faq、BrandLogo、HeroVisual、SiteHeader、SiteFooter、MobileNavigation、InquiryForm、Faq及globals.css均无差异。
- package-lock.json、next.config.ts无差异；package.json仅新增本地verify:auto-release脚本，依赖无变化。
- src中没有删除文件。没有因此断言所有路由行为兼容，运行时鉴权/数据库差异仍需验收。

## 首批范围

客户/代理/内部账号的既有查询、凭证维护、人工收款与独立复核、人工账单调整和后台展示等，随审核过的数据库结构一起评估。员工账号新增授权与状态变更、客户自动出账/扣减、代理自动批准及后台任务直接执行明确延后；新员工相关页面在正式环境提示暂未开放，Preview能力保留。15天只影响新代理归属默认，不重写旧约定。

不直接把Preview部署Promote或把整个工作树覆盖Production。候选分支应基于已核实正式提交构造，保留正式文档和发布记录，按运行依赖审核允许文件；不得复制Preview数据库记录、测试授权或环境变量。

## 尚未完成

当前并未创建或发布最终Production候选分支；现有代码仍在Preview开发分支，本地提交未推送。真实会话验收、受控实际Production配置验证、文件恢复证据以及最终ACL保护仍未全部完成。备份截图只证明存在可恢复记录，不证明真实恢复成功。

真实会话集中步骤：`docs/PREPRODUCTION_HOSTED_ACCEPTANCE_2026_11_28.md`。已知缺少第二代理实际会话，需标未验收；不自动创建新账号、发邮件或要求分享密码。
