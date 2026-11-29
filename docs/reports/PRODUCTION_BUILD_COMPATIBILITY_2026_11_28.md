# 生产候选构建与兼容性检查

本地工作树检查，不代表Vercel已部署，也不证明正式环境变量项目归属。构建使用`VERCEL_ENV=production`及已有本地.env.local；不能当作真实生产密钥/配置验收。

## 构建

初次受限环境中构建报TypeScript --showConfig输出解析失败。单独复现发现Node子进程stdout为空，而直接执行tsc能返回有效JSON；不是代码类型错误。在允许子进程正常输出的本地执行模式重跑，完整Next生产构建成功（含类型检查、84页生成及构建trace），未修改Next配置或node_modules，也未绕过类型检查。

`npm run db:bundle:check`通过，bootstrap与全部源迁移一致；该bootstrap仍禁止用于现有正式库升级。

## 导航回归

全量测试首次第一批发现unified-workspace旧断言期待10个operations菜单，实际为9。人员账号已迁移至admin/staff-accounts，当前结构正确。修正断言并显式检查内部/外部账号入口与旧operations/staff不再出现，6项定向测试通过。未删减实际菜单或关闭断言。

全量第七批另发现agent-password-context旧断言仍要求investor MFA，与已有054规则冲突。保留销售MFA断言，新增投资人数据库明确确认可免MFA及数据库拒绝时仍要求MFA的双向断言；没有改登录实现或降低权限。前六批通过结果保留，只重跑受改动影响的第七批和尚未执行的第八批。

最终八批汇总：279个测试文件、1451项通过、0失败、0跳过；核对全部测试文件各出现一次。机器结果`/tmp/kbjm-autonomous-tests/summary.json`与batch-1至batch-8.json。均属本地测试，不能替代真实生产配置、托管会话或恢复验收。

## 尚存的正式适配阻断

`AccountAccessWorkspace`显示内部员工创建/配置/状态表单，但对应`/api/admin/internal-account`仍仅允许Preview执行。完整构建通过不解决这个运行时限制。首批候选需要明确将该功能适配Production或在该环境禁用对应控制，并单独测试；不能直接删除API环境保护。自动授权页面与worker也应按首批关闭状态匹配，不得显示可启用而实际不可执行的操作。

数据库候选ACL/存储/默认授权固定、原生PostgreSQL与备份恢复、托管真实会话验收和实际生产配置构建仍是独立门槛。当前不能认定整批功能已可发布。

## 首批员工管理页面兼容修正

后续已消除上述表单/API不匹配：AccountAccessWorkspace依据服务端VERCEL_ENV决定员工provisioning是否可用；非Preview不提供管理员/财务/广告运营创建或已有用户配置选项，不显示其启用暂停表单，并明确提示分阶段尚未开放。销售继续走既有按企业授权接口，现有账号查询及密码邮箱维护保留。UnifiedAccountProvision额外在提交时拒绝不可用员工岗位，API Preview限制与AAL2/管理员检查均未删除。

相关account-category-ui、internal-account-api、account-maintenance-ui三文件16项通过，类型检查通过。该修改发生在1451项全量验收后，只重跑受影响的功能测试；全量数字不宣称覆盖后续修改。Production仍未写入或部署。员工账号功能是本批明确延后范围，不是已经完成Production启用。

## 自动化页面及原生数据库

非Preview下代理自动授权表单不渲染，并明确保持人工处理；月结页面不加载定时设置/自动发布授权组件，显示人工办理提示。Preview配置保留；后端执行环境保护未删除。针对代理页面及生产控制的回归21项通过，1项既有可选视觉产物检查未启用；类型检查通过。

新增`scripts/verify-production-054-upgrade.mjs`，使用本地postgres:17无网络临时容器。初次被约束目录比较拒绝，定位为默认排序规则不同，非约束缺失；扩展目录约束聚合显式使用COLLATE C排序，未忽略任何约束内容。重生成候选后，原生PostgreSQL17升级、末尾故障回滚、原用户/钱包/12345分流水逐字段保留、重放拒绝及worker撤权全部通过，hostedWrites=0，容器最终清理。

原生升级成功并不证明正式备份可恢复，也不替代线上真实会话及Vercel配置验收。候选仍为本地演练版本，正式权限guard与发布范围最终审查尚未结束。
