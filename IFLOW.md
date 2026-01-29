# RuoYi-HM 项目文档

## 项目概述

**RuoYi-HM** 是一个基于华为鸿蒙框架的移动应用解决方案，采用 ArkTS 和 TypeScript 语言开发，实现了与 [RuoYi-Vue](https://gitee.com/y_project/RuoYi-Vue) 对接的移动鸿蒙版。该项目是伊旗大数据智能政务助手，提供了完整的移动端功能。

### 主要技术栈
- **开发框架**: 华为鸿蒙 (HarmonyOS)
- **编程语言**: ArkTS / TypeScript
- **API版本**: 支持鸿蒙 NEXT (API12) 和鸿蒙 4.0 (API9)
- **HTTP客户端**: @ohos/axios
- **表单验证**: validator

### 项目结构
```
ruoyi-hm/
├── AppScope/              # 应用级资源
│   ├── app.json5         # 应用配置
│   └── resources/base/element/string.json
├── entry/                # 主模块
│   ├── src/main/ets/
│   │   ├── api/          # API接口定义
│   │   ├── common/       # 通用工具和常量
│   │   │   ├── bean/     # 数据模型
│   │   │   ├── constants/ # 常量定义
│   │   │   ├── store/    # 状态管理
│   │   │   └── utils/    # 工具函数
│   │   ├── config/       # 配置文件
│   │   ├── entryability/ # 应用入口
│   │   ├── model/        # 数据模型
│   │   ├── pages/        # 页面组件
│   │   ├── view/         # UI组件
│   │   └── viewmodel/    # 视图模型
│   └── oh-package.json5
├── oh-package.json5      # 项目依赖配置
└── build-profile.json5   # 构建配置
```

## 构建和运行

### 环境要求
- 华为鸿蒙开发环境
- Node.js 3.11.13
- hvigor 构建工具

### 构建命令
```bash
# 构建项目
hvigorw assembleHap

# 运行项目
hvigorw installHap

# 清理项目
hvigorw clean
```

### 测试命令
```bash
# 运行单元测试
hvigorw test
```

## 开发约定

### 代码结构约定
1. **页面组织**: 每个页面放在 `pages/` 目录下，组件放在 `view/` 目录下
2. **API管理**: 所有后端API接口定义在 `api/` 目录下
3. **工具函数**: 通用工具放在 `common/utils/`，常量放在 `common/constants/`
4. **状态管理**: 使用 `common/store/` 进行全局状态管理

### 命名约定
- **页面**: PascalCase (如 `HomePage.ets`)
- **组件**: PascalCase (如 `ButtonComponent.ets`)
- **变量**: camelCase (如 `userName`)
- **常量**: UPPER_SNAKE_CASE (如 `MAX_RETRY_COUNT`)

### 网络请求约定
- 使用 `request.ts` 作为统一的HTTP客户端
- 请求拦截器处理token认证和防重复提交
- 响应拦截器统一处理错误和401重定向
- 所有API接口通过 `api/` 目录下的模块暴露

### 状态管理约定
- 使用 `AppStorage` 进行全局状态管理
- 用户状态通过 `UserState` 和 `SessionStore` 管理
- CookieStore 用于会话管理

## 核心功能

### 已实现功能
- 用户登录/注册
- 个人信息管理
- 密码修改
- 工作台功能
- 我的页面
- 客服功能
- 隐私政策
- 商城实例模板
- 表单验证

### 页面结构
- `HomePage.ets`: 主页，包含推荐、热点和工具栏
- `LoginPage.ets`: 登录页面
- `MinePage.ets`: 我的页面
- `work/indexPage.ets`: 工作台
- `my/`: 个人中心相关页面
- `demo/`: 示例页面

## 配置说明

### 基础配置
- **baseUrl**: 后端API基础地址 (在 `config/setting.ts` 中配置)
- **token**: JWT认证令牌
- **theme**: 主题配置

### 权限配置
- `ohos.permission.INTERNET`: 网络访问权限

## 开发指南

### 添加新页面
1. 在 `pages/` 目录下创建新页面文件
2. 在 `module.json5` 的 abilities 中注册页面
3. 在 `config/theme.ets` 中配置页面路由

### 添加API接口
1. 在 `api/` 目录下创建对应的API模块
2. 定义接口函数，使用 `service.request()` 发送请求
3. 在需要的页面中导入并使用

### 添加UI组件
1. 在 `view/` 目录下创建组件文件
2. 使用 `@Entry` 装饰器标记入口组件
3. 在页面中导入并使用

## 注意事项

1. **鸿蒙版本兼容**: 项目支持鸿蒙NEXT和鸿蒙4.0，注意API版本差异
2. **网络请求**: 所有网络请求必须经过 `request.ts` 统一处理
3. **状态管理**: 用户登录状态需要通过 `validLogin()` 验证
4. **错误处理**: 网络错误和业务错误需要统一处理

## 相关文档

- [鸿蒙开发环境搭建](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/environment-0000001053662422-V3)
- [鸿蒙开发快速入门](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/start-overview-0000001478061421-V3)
- [ArkUI开发入门](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/arkts-ui-development-overview-0000001438467628-V3)
- [项目开发手册](https://luo-ji-xiang-liang-ke-ji.gitbook.io/ruo-yi-yi-dong-duan-hong-meng-ban/)

## 更新日志

### v1.0.0
- 新增商城实例模板
- 新增表单服务器端验证
- 新增表单前端验证规则
- 支持鸿蒙NEXT版本 (API12)
- 支持鸿蒙4.0版本 (API9)

---

*最后更新: 2026-01-19*