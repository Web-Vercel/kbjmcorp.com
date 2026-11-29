# 首批生产同步依赖审查

日期：2026-11-28（温哥华）。准备阶段，无托管写入或Production部署。

## 已实施的发布保护

`scripts/check-production-boundaries.mjs` 新增三个首批发布检查：MONTHLY_AUTOMATION_ENABLED、MONTHLY_AUTO_RELEASE_ENABLED、PARTNER_AUTOMATION_ENABLED不能为true。客户自动扣减与代理批准须分别验收后再有计划地调整门槛；不会因复制Preview变量而通过初次发布检查。

验证：production-boundaries与production-postflight-summary两个测试文件19项通过。检查只证明配置形状与开关状态，不验证实际密钥项目归属、验证码配对、备份或在线会话。

## 迁移与代码依赖

| 范围 | 关键依赖 | 当前发布判断 |
| --- | --- | --- |
| 041–053 人工业务、代理/退款、凭证与客户查询 | 当前生产基线、既有RLS与函数指纹、独立审批及文件权限 | 旧包可作为审查材料；不能以旧记录认定当前库仍为040 |
| 054–058 投资人登录、费率、任务与账务概览 | Auth角色、客户范围、费率生效月份、现有业务接口 | 必须与候选前端/接口一起核对；不能单纯挑UI文件 |
| 059–063 自动发布、稳定性核对和账后差异 | 钱包记账、授权快照、任务重试及来源核对 | 自动执行保持关闭，需单独验证和正式适配 |
| 064 Preview授权测试企业 | 硬编码的两个广告账号、虚构收款账户、测试钱包与专用函数 | 需显式审查生产是否应安装/撤销调用权；不能默认为普通生产功能 |
| 065–069 代理自动化、账号创建、计佣基数、等待期及历史兼容 | 前述结构、代理/客户归属、测试组织与审批证明 | 账号API和worker仍有Preview限定；不直接移除保护。15天仅为新归属默认，不修改旧30天约定 |

064定义`preview_billing_test_org`，以两个广告账号识别测试企业；`open_preview_test_wallet`可创建测试钱包并关联不可付款收款配置。虽然应用迁移本身不创建这些业务记录，安装后的调用权限与真实广告账号重合仍须作为生产边界专门评审。关闭定时任务不等于所有数据库测试入口均不可调用。

## 下一步

1. 根据已准备的`production_schema_inventory.sql`取得实际正式库目录信息；不读取业务行或凭证。
2. 结合候选提交，逐个核对缺失迁移及测试专用数据库入口；明确生产安装范围、权限、接口与导航行为。
3. 生成与已核实基线匹配的原子增量包，演练成功、漂移拒绝、重复拒绝、失败回滚和既有资料保留。
4. 再取得当前备份恢复及托管真实权限证据，安排维护窗口。此文不构成生产SQL执行指令。

尚无实际正式库目录结果，不能推断生产版本或生成可执行的最终升级包。下一轮可继续本地迁移和测试入口权限审查，无需等待15天。

## 测试入口有效权限核对

已新增`supabase/upgrades/production_test_entry_audit.sql`，只读检查三个064测试入口是否存在，以及anon/authenticated/service_role的有效EXECUTE权限（包含PUBLIC及角色继承），不输出业务资料。入口不存在时视为不可调用，不要求先安装测试功能。该脚本只是局部入口审查，不代替完整数据库权限与全部测试函数审计。

本地对001–069完整迁移执行验证：三个入口均可被authenticated调用，anon不可调用；调用仍受函数内部业务权限约束，不能将此发现称为匿名漏洞。正式发布时需决定不安装或撤销API调用权限，并核对security-definer函数之间的内部调用依赖。仅禁用导航或定时任务不覆盖这些RPC。

`tests/production-test-entry-audit.test.ts`通过：检查脚本不改函数ACL；人为在隔离库增加PUBLIC EXECUTE后能报告anon实际获得调用权。仅为本地证据。未向托管库执行撤权，也未提供未经审查的生产写入脚本。

## 隔离演练结果

在一次性001–069测试库中撤销上述三个函数对PUBLIC、anon、authenticated、service_role的EXECUTE后：

- 权限核对报告三个入口均隔离。
- 分别SET ROLE到三个API角色，实际调用三个入口共九种组合，均被数据库拒绝。
- 隔离库额外创建一个同属主SECURITY DEFINER测试调用者，authenticated通过该调用者访问内部helper成功并得到false。这仅验证属主内部调用机制，不证明全部业务路径通过，也说明撤销直接RPC权限不阻止其他SECURITY DEFINER入口间接调用。
- 没有创建钱包或流水。只在一次性测试库变更ACL，未改Preview和Production权限。
- 与生产配置边界测试合跑16项通过。

应用调用检查：`src/lib/collections/test-mode.ts`在非Preview环境返回null/空列表，不调用三个测试RPC；`src/app/api/collections/route.ts`的测试开户仍需检查其分支条件。金融SECURITY DEFINER函数引用helper的路径仍须逐一审核，不能将本演练作为全部测试模式均已封闭的结论。

## 间接金融调用检查

已确认实际完整迁移定义中的`release_automatic_month`、`run_partner_automation`和`publish_monthly_adjustment`均引用Preview helper。SECURITY DEFINER属主内部调用不会被helper对API角色的撤权挡住；不能将三个直接入口的隔离当作完整隔离。

首批自动化关闭方案需同时覆盖应用开关和数据库worker权限。一次性库演练确认两个worker原本允许service_role调用；撤销PUBLIC及三个API角色EXECUTE后，service_role的实际调用均被拒绝。该权限改变仅用于本地演练，未来正式启用需独立受审的恢复授权，不修改既有Preview权限。

`publish_monthly_adjustment`兼有正常管理员调整用途，内置管理员、独立复核、金额和余额检查。不能为封闭测试分支而直接删除或一律撤销正常人工功能；应在正式候选中限制非空测试组织参数或实施对应受审包装，并单独回归正常调整。尚未完成该生产适配。

新增`production_test_callers_audit.sql`供实际库只读核对函数存在、属主、SECURITY DEFINER及有效API权限。它基于直接文本引用，不宣称完整动态调用图。扩展的隔离测试通过，未生成钱包/流水。已核对collections API：test_wallet在非Preview因testOrg为空返回403。

## 已完成的本地隔离候选

`scripts/prepare-production-isolation.mjs`从064原始函数生成`supabase/upgrades/production_isolation_candidate.sql`，只写本地文件，不连接托管数据库。候选用一个事务完成以下变更：

1. 校验当前`publish_monthly_adjustment`函数体MD5与审查源一致；缺失、漂移或重复应用时拒绝，不覆盖未知逻辑。
2. 保留原函数签名和正常NULL测试组织参数路径，新增非NULL测试组织参数的42501拒绝；原管理员、独立复核、金额、余额和幂等性逻辑保留。
3. 撤销三个测试入口与两个自动worker对PUBLIC及三个API角色的直接执行权限。SECURITY DEFINER内部引用helper仍存在，不能据此宣称全部测试分支被移除。其他任务入口与整体RPC权限仍须结合生产候选审查。

候选未加入通用迁移，未应用到Preview/Production，未作为用户执行脚本导出。它依赖完整新结构，不能代替基于实际Production基线的增量升级。将来启用自动化需要另行审核worker授权，不能盲目恢复全部API角色权限。

验证命令：`TEST_PRODUCTION_ADJUSTMENT_ISOLATION=1 npx vitest run tests/production-test-entry-audit.test.ts tests/monthly-source-stabilization-database.test.ts tests/monthly-adjustments-api.test.ts`，18项通过。调整数据库测试确实在应用隔离后的函数上运行，覆盖正常扣减/返还、独立复核、重复发布只记一次、来源变化阻断、服务身份不能发布等既有场景。完整候选在001–069一次性库应用并验证API拒绝与重放拒绝。

下一发布依赖仍为当前Production只读目录、备份恢复证据、托管真实身份验收和候选范围决定。到此具备本地隔离候选及回归证据，不具备生产执行条件。

## 054→069整合候选演练

收到正式库目录后新增`scripts/prepare-production-054-upgrade.mjs`，生成`production_054_to_069_candidate.sql`，不连接线上。候选固定001–069连续迁移范围，基于001–054重新生成参考目录；核对表/列/策略与函数定义（接受确切历史行尾空白格式），再在同一事务应用055–069原始迁移及生产隔离候选。附源SHA256、锁/语句超时与专用事务锁。

`tests/production-054-upgrade.test.ts`本地演练通过：在054库保留用户、钱包与12345分原流水；整包末尾注入故障后所有新结构回滚；成功应用后原记录逐字段相同；再次执行被结构guard拒绝；代理worker直接授权已撤销，账单调整测试参数被拒绝。

此文件仍标为LOCAL REHEARSAL CANDIDATE，不是生产执行包。当前guard尚未覆盖函数ACL、触发器、约束、storage与所有生产对象；不能凭这一次演练宣布正式库升级就绪。下一阶段需补齐这些目录证据和基线保护，特别是实际Supabase默认service_role授权。备份恢复、独立身份验收、实际生产候选构建仍未完成。

## 扩展保护与补充只读资料

后续已补充候选guard：核对054参考结构的全部public约束（含validated状态）、非内部触发器（含enabled状态）及索引定义，任何差异在迁移写入前停止。新增隔离演练：054库人为增加索引后整包拒绝，恢复原结构后成功；原有回滚、资料保留、重放拒绝仍通过。本地参考值不是托管值，出现托管差异需逐项审查，不允许忽略或删除对象强行通过。

新增`production_extended_inventory.sql`，一次性只读导出上述目录以及public关系ACL、默认授权、角色成员关系、bucket配置和storage策略。不读取客户记录、Auth用户、密码或文件内容；角色/桶名称属于配置资料。文件内容与Auth/MFA恢复仍需要独立证据，目录查询不能证明备份可用。

当前约束/触发器/索引已有本地guard；ACL、角色继承和storage尚待用户补充正式库结果后审查并固定保护。候选仍不供正式执行。

## 新增对象有效权限回归

已在模拟实际postgres/public默认函数、表授权的054升级库中提取44个新增函数的anon/authenticated/service_role有效EXECUTE权限，固定为`tests/fixtures/production-new-function-permissions.json`并逐项回归。新增函数均无anon执行权，内部helper无直接API执行权；authenticated保留受内部身份检查的查询/配置/人工操作入口。此清单不替代各函数业务身份与跨企业检查。

首批自动化关闭进一步补齐数据库权限：除自动出账与代理worker外，同时撤销claim_monthly_automation、claim_statement_recheck、complete_monthly_automation、fail_monthly_automation、observe_monthly_source、record_statement_recheck的直接API执行权。因此不能仅打开环境变量恢复自动化，启用需独立审核授权恢复。

后续已将权限矩阵变成事务内实际guard：054现有函数anon/authenticated有效EXECUTE与参考值必须一致；44个新增函数在事务提交前核对三个API角色有效权限，所有业务RLS必须启用且不存在匿名业务策略。测试注入旧函数匿名授权以及新worker普通用户授权，均在升级事务内拒绝，原记录保留。原生PG17完整候选与独立pg_dump恢复重跑通过。旧函数service_role、关系ACL/默认ACL及平台角色继承仍不等同已全部固定，不宣称全对象ACL已穷尽。

生成器另外输出`production_054_readiness.sql`，只读复用相同基线guard，不安装新结构；用于发布窗口之前复核目录是否漂移。它不检查真实密钥、备份可恢复性、验证码配对或托管会话，不代替其余门槛。

升级测试同时确认全部public业务表RLS启用，public策略不存在anon或PUBLIC受权对象。该结论只覆盖本地候选及当前已安装业务策略，不等于线上真实会话验收完成。两项整包/隔离数据库测试通过，涵盖44项权限矩阵断言、漂移拒绝、回滚和数据保留。未修改线上授权。
