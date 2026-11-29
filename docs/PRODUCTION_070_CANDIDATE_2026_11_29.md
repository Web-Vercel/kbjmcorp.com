# 生产同步主线：人员追溯增量

用户确认继续以Production同步为主线，必要功能允许先在Preview开发再合入候选。本轮将已开发的收款人员追溯纳入显式054→070候选，不改既有054→069包的范围。

生成：`node scripts/prepare-production-054-upgrade.mjs --include-receipt-trace`。不带参数仍生成069；未知目标拒绝。新文件production_054_to_070_candidate.sql在同一事务安装055–070及生产隔离补丁，新增函数权限检查从44项增至45项，三个API角色均核对。只读事后检查为production_070_isolated_postflight.sql。哈希清单见reports/PRODUCTION_070_MANIFEST_2026_11_29.json。

本地070升级、资料保留、故障回滚、重放拒绝及权限测试通过；原069升级回归通过。原生PG17使用PRODUCTION_UPGRADE_TARGET=70执行脚本，升级、回滚、原用户/钱包/流水保留、pg_dump独立恢复、RLS和worker隔离全部通过，无线上写入。

Preview：用户报告72号查询成功，页面提交8f7dfc5已推送preview/tenant-isolation，实际新人员记录页面截图已确认加载制单/复核标签及时间，账号标识未展开。Production仍为db5ce9e，未应用070或首批升级。候选文件仍仅供审查，不能因为本地演练通过就向正式库执行。

必须配套更新生产候选运行代码、070迁移及只读事后检查，不能只替换SQL；发布清单保留自动化关闭、员工授权启停暂不开放的限制。原生产文件与公共站点保持，Preview测试账号/流水不搬迁。

新增托管证据：73号完整无报错、两项回滚计数为0，数据库自批拒绝及独立复核通过；74号完整无报错、四项回滚计数为0，双向跨代理数据库/RPC与Storage元数据隔离通过。两项使用模拟claims，不冒充真实双代理浏览器登录或文件字节下载。人员记录页面已有截图。配置配对及受控部署后的实际登录仍需验证；不重测已通过项目。

## 独立候选已更新

本地release/staged-production-20261129候选现为64f3097（取代b32801b作为最新受测候选），基于同一正式db5ce9e，未推送或部署。候选运行源码与受审Preview 2db2a78一致，公共首页、资源、样式与正式基线保持不变，正式历史文档未删除。

候选工作树以TEST_PRODUCTION_TARGET=70运行升级、人员追溯、收款范围和生产配置边界四文件，23项通过；类型检查与完整VERCEL_ENV=production构建通过，未复制Preview .env.local。日志/tmp/kbjm-production-070-build.log。真实密钥未参与本地构建，因此不代表验证码配对或实际正式连接已验证。

这次是把新增功能同步进“生产候选”，并非已经同步到线上Production。剩余门槛按原清单继续，最终发布须使用070版本配套包，不能混用069 SQL和070页面。
