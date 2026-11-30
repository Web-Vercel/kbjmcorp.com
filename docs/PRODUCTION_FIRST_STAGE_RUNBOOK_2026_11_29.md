# 首批受控执行方案（数据库阶段交付，尚未执行）

当前Production提交db5ce9e；独立本地候选be59333（64f3097加构建前配置拦截）。用户在Production LIVE运行最终只读检查，截图返回054_candidate_baseline_matches。正式数据库升级尚未执行。文件SHA256见reports/PRODUCTION_070_MANIFEST_2026_11_29.json；不能替换已验收文件。

## 执行顺序

1. 写入前核实当前部署提交、最新备份、恢复目标和维护时段。用户已确认正式SUPABASE_URL及空partner-documents；新增Turnstile secret的配对和生效仍待受控新部署验证。
2. 完整运行production_070_final_readonly_preflight.sql（保存查询75，只读；包含054基线与API角色高权限属性/成员关系检查）。出现漂移停止，不删除对象强行通过。旧成功截图不能豁免执行时复核。
3. 最终安全门槛通过后才执行固定哈希的054→070原子升级和隔离补丁。源候选继续保留LOCAL REHEARSAL CANDIDATE标识；正式交付使用11_Production_054至070正式升级_仅运行一次.sql，其仅替换注释头、事务SQL正文与已演练候选逐字节相同。禁止重跑旧040→053包或bootstrap。
4. 成功后执行production_070_isolated_postflight.sql，三项应全部通过：45个新增函数×3角色有效权限、业务RLS、无匿名业务策略。该摘要不证明业务金额或真实登录正确。
5. 使用Production自身配置重新构建部署候选，不Promote Preview构建、不改域名或DNS。三个自动化开关及数据库worker保持关闭；新员工授权/启停暂不开放。
6. 验证新部署提交、公共站点、员工/客户验证码与登录、企业身份和查询；先只读验证。人工财务保持独立制单复核，不用真实转账验收。

## 失败处理

- SQL失败：核对实际错误与目录。原子回滚已在本地演练，但不能据此忽略正式运行结果；不反向删表、不自动重试。
- 连接丢失/结果不明：先只读核实是否提交，不凭超时判定失败或再次执行。
- SQL成功而代码失败：保留数据库。旧代码在新结构上的兼容性须核实；代码回退不等于数据库回退。
- 需要恢复：在独立目标恢复，核对备份后的写入差额、Auth/MFA及文件；不覆盖原正式库。现有备份记录不等于已验证托管恢复。

## 仍需放行的事项

正式配置的有效值与验证码配对；发布时只读基线及API角色权限；维护窗口与独立恢复路径。客户账单、项目、停用会话及73/74已取得证据，见托管验收报告；双代理真人浏览器和真实文件字节下载未由数据库探针证明。Production桶当前为空的用户确认不代表未来文件恢复能力。不得混用069包和070页面。

当前不推送next-rebuild。取得29日新备份截图后，按用户持续授权交付11号正式数据库升级步骤；数据库提交、升级后核对与代码发布分阶段记录，不宣称整个平台已上线。正式代码构建配置拦截和实际登录检查仍属于后续阶段。

## 75号发布前只读核对

新增production_070_final_readonly_preflight.sql，保留已审054基线原文并先检查anon/authenticated无superuser、bypassrls、createrole、createdb及service_role/postgres/authenticator成员身份。本地054参考运行成功；故意授予authenticated继承service_role后被拒绝。没有线上写入。此检查不验证密钥归属、所有平台ACL或实际验证码；成功结果仍为054_candidate_baseline_matches。

75号已取得Production LIVE成功截图（054_candidate_baseline_matches）。本轮不要求重复运行；如实际执行前发生结构/权限变更或跨维护窗口，再复核。当前仍无正式SQL写入或Vercel发布。

## 正式构建配置拦截

新增npm prebuild生命周期：scripts/check-production-build.mjs。仅VERCEL_ENV=production强制执行既有配置边界检查，固定正式/Preview项目标识，不接受环境变量重定义目标；错误时退出1，使npm run build在Next构建前停止。Preview和普通本地构建不受此阶段生产配置要求影响。Vercel仓库buildCommand当前为npm run build；若控制台另有覆盖，需要确保没有绕过生命周期。报告仅检查名与布尔值，不输出密钥，不证明服务端密钥归属或Turnstile配对。

两个检查文件18项全部通过。受限环境Node子进程stdout为空使两个诊断JSON断言失败，在允许正常子进程输出的执行模式复验18项通过；未删除或放松断言。此变更仅构建前脚本与生命周期，无页面或SQL更改。

## 29日新备份已确认与数据库交付

用户新截图为正确Production LIVE项目，最新物理备份2026-11-29 21:53:25 UTC（温哥华11月29日13:53:25），Restore入口可见。PITR此前截图未启用。此次确认结束等待下一备份的暂停，不要求购买附加服务或点击Restore。备份记录不等于已执行托管恢复；备份不包含Storage文件字节，用户此前确认正式桶为空。

按用户持续要求安全分阶段同步，交付11号SQL进行054→070数据库升级；12号为升级后只读检查。正式交付SQL仅注释头与原候选不同，正文SHA256固定，详见reports/PRODUCTION_070_DATABASE_HANDOFF_2026_11_29.json。原子升级本身重新核对054基线、设置锁/语句超时、运行055–070和隔离补丁、核对新增API权限与RLS后提交；失败或结果不明不重试。操作期间暂停其他后台资料/财务修改。用户需整段运行一次并提供完成结果，助手没有数据库连接权限、未执行线上写入。

预期11号返回054_to_070_isolated_candidate_complete且无错误；这不等于页面代码已经发布。用户回报成功后执行12号，只读三项检查应全部true。随后才进入正式候选构建/发布；真实密钥项目归属、Turnstile配对及托管登录不由SQL成功代替。任何恢复均需核算备份后写入，不自动覆盖正式库。

11号正式升级结果：用户截图项目rywmjguhvnppfxwhherl/智点未来-production（LIVE），结果054_to_070_isolated_candidate_complete，末尾commit可见。记录用户执行054→070升级成功结果；12号独立只读事后检查尚待，网站代码尚未发布。不要重跑11号、10号或旧054基线检查；后续应使用070只读核对，不因基线已升级而回退或删除对象。截图不替代实际业务金额与正式登录验收。

12号Production LIVE只读事后核对已取得截图：new_function_permission_matrix=true/135，public_business_rls=true/88，no_anonymous_business_policy=true/71。数据库054→070升级及该权限/RLS摘要检查通过。135为45个函数×3个角色；88是业务表数量；71是业务策略总数，不是匿名策略数量。不得扩大为全部业务金额、真实登录或文件下载验收。10/11/12无需重跑，代码发布仍待。

## 正式代码已提交发布，Ready待确认

用户12号Production LIVE结果三项全部true（135/88/71）。远端fetch确认next-rebuild仍为db5ce9e。独立候选最终be52d363057c85e73d1fa8080e45683c329efc37，正常快进push成功：db5ce9e..be52d36 -> next-rebuild；没有强推、没有修改环境变量/DNS或再执行SQL。正式Vercel应按既有Git集成重新构建，Ready及实际提供服务提交尚待页面证据，不将push成功当作上线成功。

候选最终两个构建配置检查文件18项通过，tsc --noEmit通过。复核过程中测试夹具缺NODE_ENV导致类型检查失败，已补明确production值后全部通过，未放松断言。此增量无src/public/SQL变更；受保护官网文件、资源、锁文件、Next配置及vercel.json相对db5ce9e无差异。旧64f3097完整构建证据与最终be52d36的增量检查分开记录。

GitHub部署状态API查询Forbidden，不能独立读取Vercel Ready。下一步用户查看Production最新部署，确认来源next-rebuild及be52d36、Ready或Error；失败只看构建日志诊断，不重复11号SQL、不回滚数据库。生产配置拦截输出仅检查名与布尔值；正式密钥配对、实际管理员/客户登录等需受控托管验证，自动财务worker保持关闭。

## Production Ready 已确认

用户Vercel截图：顶部部署Production标记，Ready，分支next-rebuild，提交be52d36，耗时1m36s。正式数据库070升级及12号三项true、正式代码Ready均已取得证据。不是全部业务验收完成；Production实际管理员登录/MFA、客户企业范围及只读功能仍需托管验证。自动财务执行不启用，Preview测试资料不复制。

助手尝试匿名GET正式官网zh/en、两种登录页、admin与客户资金页；环境网络代理均返回Tunnel connection failed:403 Forbidden，未取得目标网站响应，不将其记成网站403或匿名访问失败，也不记为通过。由用户浏览器继续验证https://kbjmcorp.com/zh/admin/login（正式员工入口），不用官网“后台演示”的Preview外部门户。

Production收尾验证：用户截图/zh/operations/funds正常渲染，显示暂无可访问客户企业；随后明确确认退出后后退刷新、前进后退均不能重新进入后台，截图为正式员工登录页。本轮资金查询空状态与退出会话检查通过。第一阶段数据库070、be52d36 Ready、管理员只读页面与退出基础验收完成，不再要求重复10/11/12或该组退出测试。真实客户/代理登录隔离、实际资金制单复核、文件下载及自动化上线未在Production验收；无相应正式数据时不创建虚构客户/账单来补齐，不将Preview记录搬入。自动化与内部员工provisioning仍按阶段限制。
