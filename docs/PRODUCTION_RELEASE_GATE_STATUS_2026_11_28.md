> 最新状态（温哥华2026-11-29）：第一阶段正式数据库070及代码be52d36 Ready，管理员只读页面与退出验证完成。下方早期“未执行/未部署”是历史状态，当前以末尾记录及PRODUCTION_STAGE_ONE_COMPLETE_2026_11_29.md为准。

# 首批发布门槛状态

此记录是发布准备状态，不是执行指令。正式环境尚未变更。

| 门槛 | 状态 | 证据/剩余事项 |
| --- | --- | --- |
| 实际正式库基线 | 已比对 | 两份用户目录CSV，054等效结构；函数历史格式及平台授权差异已记录 |
| 055–069隔离候选 | 本地通过，未批准正式执行 | PGlite与原生PG17回滚、保留记录、重放拒绝；权限/平台配置guard还需最终审查 |
| 页面与首批功能范围 | 已调整 | 员工provisioning与自动授权尚不开放；查询、凭证维护、销售及人工财务按既有权限运行 |
| 编译与测试 | 本地通过 | 全量279文件1451测试为此前基线；后续改动有定向测试及重复完整构建。不是托管验收 |
| 本地恢复能力 | 已演练 | 原生PG17 pg_dump恢复到独立库后用户/钱包/流水/RLS/worker隔离保留；PGlite加密恢复与篡改/企业隔离验证通过。一次性虚构数据，不代表正式Supabase备份恢复通过 |
| 当前正式库备份 | 已见备份记录，恢复未托管验证 | 用户Production LIVE截图最新物理备份2026-11-28 21:53:27 UTC，提供Restore入口；实际发布前重核新鲜度，不等于已恢复 |
| 文件/身份恢复 | 缺托管证据 | 私有bucket目录相符不代表文件字节可恢复；Auth/MFA及外部配置另核对 |
| Vercel Production配置 | 已有部分证据，待有效配置验证 | 当前Ready部署db5ce9e、next-rebuild；Production变量截图与用户新增Turnstile secret确认，值及配对未独立验证 |
| 真实身份隔离 | 页面级部分通过 | 11月29日客户资金对账链接双向范围、客户内部页拦截、代理客户资金404/内部收款登录拦截及退出测试符合预期；账单/项目详情、下载、API、跨代理及停用会话未完整验收。详见HOSTED_ROLE_ACCEPTANCE_2026_11_29.md |
| 执行与回退窗口 | 未安排 | 上述门槛通过后固定提交、生成正式执行包、确定兼容旧代码的回退和观察方式 |

候选与db5ce9e差异已核对：受保护公共站点文件及资源、依赖/锁文件、Next配置保持一致，无src文件删除；95个运行文件差异需整体运行依赖审核。真实会话集中验收步骤已准备于`docs/PREPRODUCTION_HOSTED_ACCEPTANCE_2026_11_28.md`，当前仍未全部执行。

## 集中取得的线上资料

1. Supabase Production LIVE Backups：当前状态及最近成功时间，不要导出密钥或密码。是否可恢复到独立目标，以及文件内容是否另有备份，分别记录；仅备份成功不能冒称已演练恢复。
2. Vercel当前Production的Ready部署、来源分支与提交号；Production变量只提供名称和作用域，敏感值不要发到对话。项目标识/开关是否正确需在受控环境用check-production-boundaries验证，不能靠名称清单证明值。
3. 实际身份验收结果。需要相互独立浏览器配置文件；未知的结果标待验证，不按截图中的空列表判断隔离成功。

拿到这些资料前可继续本地最终权限guard审查，不能把候选改名为生产已就绪。线上SQL、Vercel写入与发布尚未执行。

## 后续线上配置证据

用户截图确认Production只有8个原变量：NEXT_PUBLIC_TURNSTILE_SITE_KEY、AUTH_RATE_LIMIT_SECRET、ADS_REPORTING_ENABLED、CLIENT_APPLICATIONS_ENABLED、SMS_AUTH_ENABLED、SUPABASE_SECRET_KEY、SUPABASE_PUBLISHABLE_KEY、SUPABASE_URL。两项开关CLIENT_APPLICATIONS_ENABLED和SMS_AUTH_ENABLED均由截图确认false。三个新自动化开关未列出，按当前实现默认关闭；截图不证明部署时的完整有效环境或历史构建值。

随后用户确认已将配对的Secret Key加入Vercel变量。按前述指引应为TURNSTILE_SECRET_KEY且仅Production；未查看密钥、不要求用户发送值、不独立确认配对或scope。现有部署不会因保存变量自动更新，待受控新部署后验证真实验证码流程。

2026-11-29：用户确认正式SUPABASE_URL一致、partner-documents当前为空；实际Production LIVE只读gate截图返回054_candidate_baseline_matches。升级前基线检查通过，尚未执行升级。执行方案审查版及文件哈希清单已准备，未改变剩余安全门槛。

截至此记录，助手未修改线上环境；用户自行新增变量的操作与助手执行的本地工作分开记录。后台服务Supabase key实际项目归属、AUTH_RATE_LIMIT_SECRET强度与独立性不从遮挡截图推断；须在受控环境执行配置检查，输出仅状态。

## 11月29日托管验收补充

客户具体账单、现有项目详情跨企业拒绝与停用后重新登录已有用户证据。人员追溯页面截图已取得。73号、74号完整执行无报错且回滚计数全部为0：数据库独立复核/自批拒绝、跨代理RPC及Storage元数据隔离通过，不再重跑。真实双代理浏览器登录及文件字节下载仍无证据；不得将模拟claims测试当成该项完成。正式配置配对及新部署后的登录验证继续作为发布检查。详见托管验收报告末尾补充，早期待验证描述以此为准。

75号最终核对已有正确Production LIVE截图，054_candidate_baseline_matches。基线与API角色高权限检查通过。本轮不重复请求该结果。正式有效配置、维护/恢复安排仍需执行前落实，070尚未上线。

备份再次核对（11月29日温哥华13:36）：正确Production LIVE最新记录仍为11月28日21:53:27 UTC；未出现29日新备份。已记录，不宣称最新恢复点覆盖之后的写入。参考历史时间建议14:00后刷新，不保证该时刻新备份完成。候选be59333新增构建前配置拦截，线上仍db5ce9e。

29日新备份补充：正确Production LIVE截图最新物理备份2026-11-29 21:53:25 UTC（温哥华13:53:25）。等待新备份的暂停结束。按用户持续授权交付11号受控数据库升级文件（054→070，正文与原生PG17已演练候选一致）和12号只读事后检查；尚无正式执行结果、尚无代码发布。构建配置/真实登录等后续门槛保留，详见新数据库交付清单。

11号正式升级结果：用户截图项目rywmjguhvnppfxwhherl/智点未来-production（LIVE），结果054_to_070_isolated_candidate_complete，末尾commit可见。记录用户执行054→070升级成功结果；12号独立只读事后检查尚待，网站代码尚未发布。不要重跑11号、10号或旧054基线检查；后续应使用070只读核对，不因基线已升级而回退或删除对象。截图不替代实际业务金额与正式登录验收。

12号Production LIVE只读事后核对已取得截图：new_function_permission_matrix=true/135，public_business_rls=true/88，no_anonymous_business_policy=true/71。数据库054→070升级及该权限/RLS摘要检查通过。135为45个函数×3个角色；88是业务表数量；71是业务策略总数，不是匿名策略数量。不得扩大为全部业务金额、真实登录或文件下载验收。10/11/12无需重跑，代码发布仍待。

## 正式代码已提交发布，Ready待确认

用户12号Production LIVE结果三项全部true（135/88/71）。远端fetch确认next-rebuild仍为db5ce9e。独立候选最终be52d363057c85e73d1fa8080e45683c329efc37，正常快进push成功：db5ce9e..be52d36 -> next-rebuild；没有强推、没有修改环境变量/DNS或再执行SQL。正式Vercel应按既有Git集成重新构建，Ready及实际提供服务提交尚待页面证据，不将push成功当作上线成功。

候选最终两个构建配置检查文件18项通过，tsc --noEmit通过。复核过程中测试夹具缺NODE_ENV导致类型检查失败，已补明确production值后全部通过，未放松断言。此增量无src/public/SQL变更；受保护官网文件、资源、锁文件、Next配置及vercel.json相对db5ce9e无差异。旧64f3097完整构建证据与最终be52d36的增量检查分开记录。

GitHub部署状态API查询Forbidden，不能独立读取Vercel Ready。下一步用户查看Production最新部署，确认来源next-rebuild及be52d36、Ready或Error；失败只看构建日志诊断，不重复11号SQL、不回滚数据库。生产配置拦截输出仅检查名与布尔值；正式密钥配对、实际管理员/客户登录等需受控托管验证，自动财务worker保持关闭。

## Production Ready 已确认

用户Vercel截图：顶部部署Production标记，Ready，分支next-rebuild，提交be52d36，耗时1m36s。正式数据库070升级及12号三项true、正式代码Ready均已取得证据。不是全部业务验收完成；Production实际管理员登录/MFA、客户企业范围及只读功能仍需托管验证。自动财务执行不启用，Preview测试资料不复制。

助手尝试匿名GET正式官网zh/en、两种登录页、admin与客户资金页；环境网络代理均返回Tunnel connection failed:403 Forbidden，未取得目标网站响应，不将其记成网站403或匿名访问失败，也不记为通过。由用户浏览器继续验证https://kbjmcorp.com/zh/admin/login（正式员工入口），不用官网“后台演示”的Preview外部门户。

Production管理员页面验证：用户截图kbjmcorp.com/zh/admin/inquiries，当前身份管理员，统一业务管理中心及咨询列表正常渲染。确认正式管理员已进入受保护页面并读取该查询；不复述客户联系方式、不将截图扩大为所有财务/客户范围通过。未单独见密码/CAPTCHA/MFA步骤证据，不声称逐项验证。下一批只读查看CRM、资金及外部账号列表，不创建账号或执行财务动作。

Production只读页面补充：三张用户截图分别为/admin/role-accounts、/operations/collections、/admin/crm。CRM显示无记录，收款页提示先配置账户/钱包并显示无到账记录，未见加载错误；不等于真实财务写入通过。外部账号维护下拉渲染但无可选项，代码只有org/account读取成功及list_managed_accounts通过schema解析后才渲染该组件，且该页过滤内部管理员/员工/销售；因此不能据此说管理员丢失或所有Auth用户不存在。未实测创建/重置凭证。不能将collections截图记成/operations/funds已验证。当前资金查询与正式退出后回退刷新仍待。真实外部账号端隔离尚未在Production验收，Preview证据不冒充Production。

Production收尾验证：用户截图/zh/operations/funds正常渲染，显示暂无可访问客户企业；随后明确确认退出后后退刷新、前进后退均不能重新进入后台，截图为正式员工登录页。本轮资金查询空状态与退出会话检查通过。第一阶段数据库070、be52d36 Ready、管理员只读页面与退出基础验收完成，不再要求重复10/11/12或该组退出测试。真实客户/代理登录隔离、实际资金制单复核、文件下载及自动化上线未在Production验收；无相应正式数据时不创建虚构客户/账单来补齐，不将Preview记录搬入。自动化与内部员工provisioning仍按阶段限制。
