# 正式库补充目录审核

来源：用户上传`Supabase Snippet Untitled query (1).csv`，包含production_extended_inventory。依用户前文操作为Production LIVE导出；文件自身不带项目身份或采集时间，不单独证明项目归属。

比对001–054参考结构结果：

- 147个索引、58个非内部触发器完全一致。
- 正式库550条约束。PGlite使用的较新PostgreSQL还在pg_constraint中记录567条NOT NULL约束；排除contype=n后，550条约束名称、定义及验证状态完全一致。非空要求已由首份目录的列attnotnull独立核对。脚本据此兼容不同PostgreSQL版本，不忽略其他约束差异。
- 唯一文件桶partner-documents为私有，大小上限4194304字节，PDF/PNG/JPEG类型，与参考一致；两条storage策略完全一致。
- 73个关系中62项ACL差异全部仅为service_role权限更广；其他角色授权无差异。24项默认授权及24项角色关系已取得目录，未更改任何平台角色。
- 生产postgres/public默认向anon、authenticated、service_role授予新函数执行与新表权限。升级演练已模拟这部分默认授权；仍需对所有新增对象有效授权逐项审查，不能只依据迁移中的REVOKE文字推断安全。

候选guard已增加bucket和storage策略一致性检查，新增演练将partner-documents改为公开后候选在写入迁移前拒绝。已有未知索引漂移拒绝、末尾故障回滚、重放拒绝与用户/钱包/流水保留验证继续执行。

这些是目录与本地演练证据，不等于文件实际内容恢复、当前备份可用、Auth/MFA恢复或线上会话隔离通过。候选仍为本地演练文件，未执行Production写入。
