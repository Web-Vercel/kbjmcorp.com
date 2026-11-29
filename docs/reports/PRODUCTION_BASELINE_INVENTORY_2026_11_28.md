# 正式库目录比对结果

证据：用户上传`Supabase Snippet Untitled query.csv`；配套截图显示Production LIVE项目`rywmjguhvnppfxwhherl`。目录自身不包含项目标识，项目归属依据截图。采集时间2026-11-29 06:07:46 UTC。仅目录，不含业务行或密码。

## 结论

不能再用040→053升级包。实际目录与001–054的受审本地结构相符：73张表、666列、66条策略、156个函数。此为结构及函数指纹比对结论，不是迁移执行历史或备份恢复证明。

逐项比对本地001–053及001–054：

- 表、列（含类型、空值要求和默认表达式指纹）、RLS/强制RLS状态和策略均无缺失、额外项或差异。
- 053函数定义有三处差异；054后`require_live_account(boolean)`完全匹配，说明该功能修订已在正式库存在。
- 其余两个定义差异为`prepare_monthly_settlement(uuid,uuid,text,text)`和`publish_monthly_statement(uuid,text,jsonb)`；均精确匹配已知历史bootstrap去除行尾空白后的指纹，不需要忽略任意逻辑差异。
- 156个函数的SECURITY DEFINER标志均匹配。
- 151个函数ACL与本地fixture不同，全部仅为正式库多出`service_role=X/postgres`；未发现其他角色授权差异。没有因此自动撤销现有正式权限，也不能用这一结果证明所有实际角色继承及函数安全性。

已知历史格式指纹：prepare_monthly_settlement=`45ba415d6c7ba53ed18cecde6aebc911`；publish_monthly_statement=`8fc9c9bb957dd3561ce45adbb1746ffb`。

## 下一升级准备范围

以已核实的054等效结构作为候选起点，审核055–069及生产隔离补丁的组合，不重跑041–054，不导入Preview测试数据或用户。不因当前目录匹配而直接运行写入SQL。

最终包仍需基线guard、事务/锁超时、来源哈希、完整失败回滚/重放拒绝/原有业务资料保留演练；同时验证Supabase默认service_role授权对新函数权限的影响。测试专用入口和自动worker需要生产隔离；正常人工调整保留。备份恢复、托管真实会话与部署配置验收仍是独立门槛。

当前未向Production执行任何写入。原始上传文件保留在附件目录；上述比对使用PGlite逐条应用原始001–054迁移生成参考目录，并执行同一只读目录查询。
