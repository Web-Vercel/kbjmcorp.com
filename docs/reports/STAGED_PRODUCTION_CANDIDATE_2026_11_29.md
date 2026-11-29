# 独立生产候选组装

本地分支`release/staged-production-20261129`，工作树`/workspace/kbjmcorp-staged-production`。起点`db5ce9e`；候选提交`b32801b`。未推送，未修改next-rebuild，未触发Vercel部署。

从受审Preview提交`c65c459`按允许文件范围带入267个变更文件：src、supabase、scripts、tests、非删除docs及package.json。未合并AGENTS差异，未删除正式版历史文档，未复制未跟踪的用户文档、环境文件、数据库数据或凭证。仅修整一个新增文档末尾空行以通过diff检查。

比较证明候选src/public/package.json/package-lock.json/next.config.ts与受审Preview代码相同；受保护公共首页/头尾/样式/资源与原正式版一致。源码无删除。候选复用本地依赖目录链接用于验证，不是发布内容；不代表通过实际Production密钥构建。

候选工作树执行production-054-upgrade、production-boundaries、account-category-ui、production-automation-controls四文件23项通过，类型检查通过。部署构建另行记录，不将启动构建当作成功。

随后`VERCEL_ENV=production npm run build`完整成功，未复制.env.local；日志`/tmp/kbjm-staged-production-build.log`。这证明独立候选可编译与生成页面，不证明正式密钥配对、真实登录或托管数据兼容性。

真实会话结果见HOSTED_ROLE_ACCEPTANCE_2026_11_29.md；财务对账页面双向身份范围、客户/代理内部页面拦截、代理退出后后退刷新符合预期。账单及具体项目详情/下载/接口、跨代理、停用会话仍有缺口。上述部分验证不能作为全部权限验收通过。

该分支仅供审查与后续配置隔离验证。正式执行SQL包、线上环境值与验证码配对、文件恢复、剩余权限与维护窗口仍未全部确认，因此不能直接推送next-rebuild或Promote。
