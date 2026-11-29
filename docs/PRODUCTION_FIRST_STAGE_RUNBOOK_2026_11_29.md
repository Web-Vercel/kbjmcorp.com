# 首批执行方案（审查版，尚未放行）

当前Production提交db5ce9e；独立本地候选be59333（64f3097加构建前配置拦截）。用户在Production LIVE运行最终只读检查，截图返回054_candidate_baseline_matches。正式数据库升级尚未执行。文件SHA256见reports/PRODUCTION_070_MANIFEST_2026_11_29.json；不能替换已验收文件。

## 执行顺序

1. 写入前核实当前部署提交、最新备份、恢复目标和维护时段。用户已确认正式SUPABASE_URL及空partner-documents；新增Turnstile secret的配对和生效仍待受控新部署验证。
2. 完整运行production_070_final_readonly_preflight.sql（保存查询75，只读；包含054基线与API角色高权限属性/成员关系检查）。出现漂移停止，不删除对象强行通过。旧成功截图不能豁免执行时复核。
3. 最终安全门槛通过后才执行固定哈希的054→070原子升级和隔离补丁。当前文件仍标LOCAL REHEARSAL CANDIDATE，不供现在正式执行。禁止重跑旧040→053包或bootstrap。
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

当前不推送next-rebuild，不提供已批准正式SQL执行指令。本方案将已准备的结果整理为可审查顺序，不宣称Production已就绪。

## 75号发布前只读核对

新增production_070_final_readonly_preflight.sql，保留已审054基线原文并先检查anon/authenticated无superuser、bypassrls、createrole、createdb及service_role/postgres/authenticator成员身份。本地054参考运行成功；故意授予authenticated继承service_role后被拒绝。没有线上写入。此检查不验证密钥归属、所有平台ACL或实际验证码；成功结果仍为054_candidate_baseline_matches。

75号已取得Production LIVE成功截图（054_candidate_baseline_matches）。本轮不要求重复运行；如实际执行前发生结构/权限变更或跨维护窗口，再复核。当前仍无正式SQL写入或Vercel发布。

## 正式构建配置拦截

新增npm prebuild生命周期：scripts/check-production-build.mjs。仅VERCEL_ENV=production强制执行既有配置边界检查，固定正式/Preview项目标识，不接受环境变量重定义目标；错误时退出1，使npm run build在Next构建前停止。Preview和普通本地构建不受此阶段生产配置要求影响。Vercel仓库buildCommand当前为npm run build；若控制台另有覆盖，需要确保没有绕过生命周期。报告仅检查名与布尔值，不输出密钥，不证明服务端密钥归属或Turnstile配对。

两个检查文件18项全部通过。受限环境Node子进程stdout为空使两个诊断JSON断言失败，在允许正常子进程输出的执行模式复验18项通过；未删除或放松断言。此变更仅构建前脚本与生命周期，无页面或SQL更改。
