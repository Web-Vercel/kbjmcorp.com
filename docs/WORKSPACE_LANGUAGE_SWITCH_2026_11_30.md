# 后台中英文切换

用户要求后台像官网一样提供中文/English切换，并同步Preview及Production。此增量仅界面导航：有效登录会话不主动退出、不修改身份/企业/角色，不执行业务写入或数据库升级。

统一WorkspaceLanguageSwitch位于内部StaffIdentityBar及外部ExternalIdentityBar。覆盖管理员/员工、客户、代理、销售及投资人身份栏；原内部面包屑/投资人次级栏的小语言入口去重，旧无身份栏fallback保留。登录前页面本次不改，官网SiteHeader及受保护公共站点源不改。

切换使用同源普通链接，仅替换URL开头zh/en，保留路径中的记录ID、筛选/分页等query及hash。点击时读取当前URL，避免挂载后查询变化丢失。正常会话沿用同源cookie，权限仍由现有服务端控制；会话自然到期等情况仍应要求正常登录。

表单初始值在当前页面内存中记录（不持久化、不发送），动态插入字段也纳入。更改后点击语言链接提示可能丢失未保存内容；取消则留在原页面。只读、隐藏及按钮字段不作为编辑输入。存在aria-busy=true的表单时提示等待结果，阻止本标签页切换。另开标签页不离开原页面。提示是保守的输入变更提醒，保留输入的已保存表单也可能收到确认；不是通用草稿自动保存或所有导航拦截。

本地9文件55项通过，覆盖URL、取消丢弃、controlled字段、动态表单、提交中阻止及现有身份/门户导航。初步tsc通过；发布前完整构建另外记录。Chromium以实际SSR组件及作用域CSS的虚构样例进行zh/en × staff/client/agent ×360/1280宽度共12项布局检查通过，未冒充真实托管登录切换验收。样例/tmp/kbjm-workspace-language-visual。file导航受浏览器策略限制，改用page.setContent本地HTML，未修改浏览器策略。真实托管A→B语言后身份/范围仍需用户浏览器确认。

发布使用独立Production工作树从当前正式be52d36提取本次组件/测试/文档允许列表；不合并Preview历史、不改环境变量或自动化开关、不复制测试业务资料。用户已明确授权此功能同时发布两环境。

## 发布记录

Preview 57ae602已正常推送preview/tenant-isolation；独立Production 0d57d6c从be52d36仅cherry-pick本次12文件允许范围，已正常推送next-rebuild。两边组件/测试一致，无整支Preview历史合并。源完整Next构建通过，独立Production候选11文件73项通过及VERCEL_ENV=production完整Next编译/类型检查通过。因真实生产密钥不在本地，本地直接运行Next编译器；线上npm prebuild未删除或跳过，构建检查不冒称真实生产配置已验证。两环境Vercel Ready和真实会话切换尚待，不能以push代替Ready。
