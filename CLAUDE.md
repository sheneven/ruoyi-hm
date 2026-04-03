# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

RuoYi-HM 是基于华为鸿蒙框架的智能政务助手应用，使用 ArkTS/TypeScript 开发，与 RuoYi-Vue 后端系统对接。支持鸿蒙 NEXT (API12) 和鸿蒙 4.0 (API9)。

## 构建和运行

```bash
# 构建项目
hvigorw assembleHap

# 安装运行
hvigorw installHap

# 清理构建
hvigorw clean

# 运行测试
hvigorw test
```

## 项目架构

### MVC 分层结构

```
entry/src/main/ets/
├── pages/          # 页面层 (@Entry 组件)
├── view/           # 可复用UI组件
├── viewmodel/      # 视图模型(状态管理)
├── api/            # API接口定义(调用后端)
├── common/
│   ├── utils/      # 工具函数(request.ts是核心HTTP客户端)
│   ├── constants/  # 常量定义
│   ├── bean/       # 数据模型
│   └── store/      # 本地存储(Token等)
└── config/         # 配置文件(setting.ts包含API地址)
```

### HTTP 请求架构

**必须使用 `common/utils/request.ts` 中导出的 `service` 实例**，它提供了：
- 请求拦截器：自动注入 Authorization Bearer Token
- 防重复提交：1秒内相同请求会被拦截
- 响应拦截器：统一处理401(跳转登录)和500错误
- 日志记录：通过 Log 工具记录所有请求

**不要直接创建 axios 实例**。

### API 接口定义规范

在 `api/` 目录下创建接口模块，使用 `service.request()` 发送请求：

```typescript
import service from '../common/utils/request'

export function sendMessage<T>(data: any) {
  return service.request<T>({
    url: '/your-endpoint',
    method: 'post',
    data
  })
}
```

### 状态管理约定

- 使用 `AppStorage` 管理全局状态（如 windowWidth）
- 使用 `common/store/` 管理本地存储（Token、用户信息）
- 用户登录状态必须通过 `validLogin()` 函数验证

### 页面导航

- 页面路由字符串定义在 `CommonConstants.ets` 中
- 使用 `router.replaceUrl()` 进行页面跳转
- Navigation 组件用于复杂导航场景

## 核心功能

### 智能助手 (HomePage)

位置：`entry/src/main/ets/pages/HomePage.ets`

核心功能：
1. **语音录音**：使用 `@ohos.multimedia.media` 的 AVRecorder
2. **语音转文字**：调用 `/coze/Transcription` 接口（baseURL: speechBaseUrl）
3. **智能查询**：调用 `/data/sql/personResult` 接口（baseURL: quanju）
4. **聊天界面**：消息列表 + 输入框 + 按住说话按钮

**录音流程**：
- `startRecording()`: 创建临时 m4a 文件 → 初始化 AVRecorder → 开始录音
- `stopRecording()`: 停止录音 → 释放资源 → 调用 `transcribeAndSend()`
- `transcribeAndSend()`: 上传音频 → 语音转文字 → 自动发送消息

### 音频文件处理

- 临时录音文件存储在 `context.cacheDir` 目录
- 文件命名：`audio_${timestamp}.m4a`
- 上传后必须删除临时文件

## 开发约定

### 文件命名
- 页面：PascalCase + Page 后缀，如 `HomePage.ets`
- 组件：PascalCase + Component 后缀，如 `ButtonComponent.ets`
- ViewModel：PascalCase + ViewModel 后缀，如 `LoginViewModel.ets`

### 导入顺序
1. 鸿蒙系统SDK (`@kit.*`, `@ohos.*`)
2. 第三方库 (`@ohos/axios`)
3. 项目内部模块（使用相对路径）

### 日志规范

使用 `common/utils/log.ts` 的 Log 工具：
```typescript
import { Log } from '../common/utils/log'
Log.info('[PageName] 操作描述', 数据)
Log.error('[PageName] 错误描述', error)
```

### 配置管理

全局配置在 `config/setting.ts`：
```typescript
export const globalCfg = {
  quanju: 'http://116.136.142.7:6679/prod-api',      // 主API
  speechBaseUrl: 'http://116.115.106.230:61014',     // 语音服务
  bundleName: 'com.hm.ruoyi',
  logTag: 'ruoyi-next'
}
```

## 权限配置

在 `module.json5` 中声明的权限：
- `ohos.permission.INTERNET`: 网络访问
- `ohos.permission.MICROPHONE`: 录音权限
- `ohos.permission.WRITE_AUDIO`: 音频写入权限

## 注意事项

1. **API版本兼容**：项目支持 API9 和 API12，部分API可能有差异
2. **网络请求**：所有请求必须经过 `request.ts` 的 service 实例
3. **Token管理**：401 响应会自动触发重新登录对话框
4. **录音限制**：录音最长60秒自动停止
5. **文件清理**：临时音频文件必须在使用后删除
6. **预览器兼容**：部分功能（如录音）在预览器中不可用，需真机测试
