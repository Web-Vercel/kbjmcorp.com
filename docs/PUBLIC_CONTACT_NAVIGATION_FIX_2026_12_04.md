# 官网联系区域重复跳转修复

用户报告“联系我们”时好时坏。在实际已构建Next16.4.5应用复现：zh首页首次点击#contact滚到目标top30；手动回顶部但URL仍为#contact后，再次/第三次Next Link点击不滚动。1440宽目标停在top6001/scrollY0；390宽目标停在top10184/scrollY0。不是依据猜测诊断缓存。

SiteHeader三个首页section入口改用标准a，MobileNavigation的带hash页内入口改用标准a并保留关闭菜单；广告平台跨页链接继续使用Next Link。没有改变视觉、文案、布局、联系地址、表单或权限。相同页面的原生锚点可以重复定位，不刷新整页；跨页回首页使用浏览器正常导航。

完整Next构建/类型检查通过；既有mobile-navigation和workspace-portals共3项通过。新增scripts/check-public-section-links.mjs为loopback-only的真实浏览器回归：zh/en、390/1440、contact/services/partners各三次，手机FAQ两次，以及每组从Google Ads详情回联系区域，总44次通过；检查hash、目标位置、手机菜单关闭及同页不重载，没有提交表单。首次脚本重置被旧平滑滚动干扰，改为仅在本地检查中关闭动画，保留实际目标位置断言；生产CSS没有修改。

发布仅SiteHeader、MobileNavigation、回归脚本及此文档的允许范围，从各自当前基线正常快进；不整支合并Preview到Production、不修改数据库/环境变量。推送与Vercel Ready分开记录。
