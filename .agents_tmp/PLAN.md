# 1. OBJECTIVE
将首页面 (HomePage) 的代码逻辑梳理并写入 README.md 文件中，便于项目成员理解首页结构和各标签页功能。

# 2. CONTEXT SUMMARY
- **项目类型**: Flutter 移动应用
- **目标文件**: `lib/pages/home/HomePage.dart` 及其相关标签页文件
- **输出文件**: `README.md`
- **涉及文件**:
  - `lib/pages/home/HomePage.dart` - 首页主组件
  - `lib/pages/home/tabs/FollowPage.dart` - 关注页
  - `lib/pages/home/tabs/RecommendPage.dart` - 推荐页
  - `lib/pages/home/tabs/FirstPushPage.dart` - 新发页
  - `lib/pages/home/tabs/PlayCardPage.dart` - 玩机页
  - `lib/pages/home/tabs/HotspotPage.dart` - 热点页

# 3. APPROACH OVERVIEW
1. 读取 HomePage.dart 分析页面结构（TabController、搜索栏、TabBar）
2. 读取各标签页文件了解功能实现
3. 将代码逻辑以结构化文档形式写入 README.md
4. 文档内容包括：页面结构、核心组件、各标签页功能说明、关键代码示例

# 4. IMPLEMENTATION STEPS
- **步骤1**: 读取 README.md 原有内容
- **步骤2**: 在 README.md 末尾追加首页代码逻辑说明
- **步骤3**: 写入页面结构概述
- **步骤4**: 写入核心组件详解 (TabController、HomeSearch、TabBar)
- **步骤5**: 写入各标签页功能说明 (FollowPage、RecommendPage 等)
- **步骤6**: 写入布局关键代码示例

# 5. TESTING AND VALIDATION
- 确认 README.md 文件已更新
- 确认文档包含完整的页面结构说明
- 确认各标签页功能已记录
- 确认关键代码示例已包含
---

# 1. OBJECTIVE
将代码库中的网络请求代码从原生 HttpClient 重构为使用 dio 网络库，提高代码可维护性和扩展性。

# 2. CONTEXT SUMMARY
- **项目类型**: Flutter 移动应用
- **当前实现**: 使用 Dart 原生 `HttpClient` 进行网络请求（位于 RecommendPage.dart 第 130-157 行）
- **目标**: 引入专业的网络库并统一管理网络请求
- **涉及文件**:
  - `lib/pages/home/tabs/RecommendPage.dart` - 包含现有网络请求代码
  - `pubspec.yaml` - 需要添加 dio 依赖

# 3. APPROACH_OVERVIEW
1. **添加 dio 依赖**: 在 pubspec.yaml 中添加 dio 包
2. **创建网络工具类**: 创建统一的网络请求管理类 (HttpUtils)
3. **重构请求方法**: 将现有 HttpClient 代码替换为 dio
4. **保持接口兼容**: 确保重构后按钮点击行为不变

**方案选择理由**:
推荐使用 **dio** 而非 `http` 包，因为 dio 功能更完善：
- 支持请求拦截器
- 支持响应拦截器  
- 支持请求取消
- 支持超时配置
- 支持 FormData
- 社区活跃度高

# 4. IMPLEMENTATION_STEPS
- **步骤1**: 在 pubspec.yaml 添加 dio 依赖
- **步骤2**: 创建 `lib/utils/http_utils.dart` 网络工具类
- **步骤3**: 在 HttpUtils 中封装 GET/POST 方法
- **步骤4**: 重构 RecommendPage.dart 中的 request() 方法
- **步骤5**: 清理不再需要的 dart:io 导入

# 5. TESTING_AND_VALIDATION
- 确认项目可以正常编译 (flutter pub get / flutter build)
- 确认重构后网络请求功能正常工作
- 确认代码风格一致
