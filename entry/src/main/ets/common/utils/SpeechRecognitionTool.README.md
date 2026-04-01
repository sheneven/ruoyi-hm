# 实时语音识别功能说明

## 概述

本项目新增了实时语音识别功能，使用鸿蒙系统的 `speechRecognizer` 和 `audio` API 实现。该功能与原有的录音上传功能并存，用户可以根据需要选择使用。

## 功能对比

| 功能 | 录音上传 | 实时语音识别 |
|------|----------|--------------|
| 按钮名称 | 录音上传 | 实时识别 |
| 使用方式 | 长按录音，松开上传 | 点击开始/停止 |
| 转换方式 | 上传到服务器转换 | 本地实时识别 |
| 响应速度 | 较慢（需要网络上传） | 快速（实时显示） |
| 网络依赖 | 依赖网络上传 | 仅依赖识别服务 |
| 适用场景 | 需要高质量转换 | 需要快速响应 |

## 修改的文件

### 1. 新增文件

- `entry/src/main/ets/common/utils/SpeechRecognitionTool.ts`
  - 语音识别工具类
  - 实现单例模式
  - 提供权限请求、初始化、开始/停止识别、释放资源等方法

### 2. 修改文件

- `entry/src/main/ets/pages/HomePage.ets`
  - 导入 `SpeechRecognitionTool` 及相关接口
  - 添加状态变量：`isRealTimeRecognizing`、`realTimeRecognitionText`
  - 添加方法：
    - `startRealTimeRecognition()` - 开始实时语音识别
    - `stopRealTimeRecognition()` - 停止实时语音识别
    - `releaseRealTimeRecognition()` - 释放语音识别资源
  - 修改 `renderInputBar()` - 添加实时识别按钮和识别文字显示
  - 添加 `aboutToDisappear()` - 页面销毁时释放资源

## 使用方法

### 用户操作流程

1. **开始识别**
   - 点击输入栏中的"实时识别"按钮（绿色）
   - 首次使用会请求麦克风权限
   - 按钮变为红色"识别中"，显示"正在聆听..."提示

2. **识别过程**
   - 开始说话，系统实时显示识别结果
   - 识别结果会显示在输入框上方

3. **停止识别**
   - 再次点击"识别中"按钮
   - 系统自动停止识别并释放资源
   - 识别结果会自动填充到输入框并发送消息

### 代码调用示例

```typescript
import { 
  SpeechRecognitionTool, 
  RecognitionListener, 
  requestPermissionAndStartRecognition 
} from '../common/utils/SpeechRecognitionTool'
import common from '@ohos.app.ability.common'

// 1. 设置识别监听器
const listener: RecognitionListener = {
  onStart: (sessionId: string, eventMessage: string) => {
    console.info('识别开始:', sessionId)
  },
  onResult: (sessionId: string, result: string, isFinal: boolean) => {
    console.info('识别结果:', result, '是否最终:', isFinal)
  },
  onComplete: (sessionId: string, eventMessage: string) => {
    console.info('识别完成:', sessionId)
  },
  onError: (sessionId: string, errorCode: number, errorMessage: string) => {
    console.error('识别错误:', errorMessage)
  }
}

// 2. 请求权限并开始识别
const context = getContext(this) as common.UIAbilityContext
const success = await requestPermissionAndStartRecognition(context, listener)

// 3. 停止识别
const tool = SpeechRecognitionTool.getInstance()
const result = await tool.stopRecognition()

// 4. 释放资源
await tool.release()
```

## API 说明

### SpeechRecognitionTool 类

#### 方法

| 方法名 | 参数 | 返回值 | 说明 |
|--------|------|--------|------|
| `getInstance()` | 无 | `SpeechRecognitionTool` | 获取单例实例 |
| `init(context)` | `common.UIAbilityContext` | `Promise<boolean>` | 初始化语音识别引擎 |
| `setListener(listener)` | `RecognitionListener` | `void` | 设置识别监听器 |
| `startRecognition()` | 无 | `Promise<boolean>` | 开始语音识别 |
| `stopRecognition()` | 无 | `Promise<string>` | 停止语音识别，返回识别结果 |
| `release()` | 无 | `Promise<void>` | 释放所有资源 |
| `isBusy()` | 无 | `boolean` | 是否正在识别 |
| `getCurrentResult()` | 无 | `string` | 获取当前识别结果 |

### RecognitionListener 接口

| 方法名 | 参数 | 说明 |
|--------|------|------|
| `onStart` | `sessionId`, `eventMessage` | 识别开始回调 |
| `onEvent` | `sessionId`, `eventCode`, `eventMessage` | 识别事件回调 |
| `onResult` | `sessionId`, `result`, `isFinal` | 识别结果回调（核心） |
| `onComplete` | `sessionId`, `eventMessage` | 识别完成回调 |
| `onError` | `sessionId`, `errorCode`, `errorMessage` | 识别错误回调 |

### requestPermissionAndStartRecognition 函数

便捷方法，一次性完成权限请求、初始化、设置监听器和开始识别。

```typescript
async function requestPermissionAndStartRecognition(
  context: common.UIAbilityContext,
  listener: RecognitionListener
): Promise<boolean>
```

## 权限配置

已在 `module.json5` 中配置以下权限：

```json5
{
  "name": "ohos.permission.MICROPHONE",
  "reason": "$string:microphone_reason",
  "usedScene": {
    "abilities": ["EntryAbility"],
    "when": "inuse"
  }
}
```

## 识别参数

当前使用的识别参数：

```typescript
{
  language: 'zh-CN',           // 中文识别
  online: 1,                   // 在线识别
  audioType: 'pcm',            // PCM 音频格式
  sampleRate: 16000,           // 采样率 16kHz
  soundChannel: 1,             // 单声道
  sampleBit: 16,               // 16位采样
  vadBegin: 2000,              // 语音开始检测时间 2秒
  vadEnd: 3000,                // 语音结束检测时间 3秒
  maxAudioDuration: 40000      // 最长识别时长 40秒
}
```

## 注意事项

1. **权限管理**：首次使用需要用户授予麦克风权限
2. **资源释放**：页面销毁时会自动释放资源，建议手动调用 `release()` 确保资源清理
3. **识别时长**：最长识别时长为 40 秒，超时会自动停止
4. **网络依赖**：在线识别需要网络连接
5. **并发限制**：同时只能进行一个识别任务
6. **UI 线程**：识别结果回调在主线程执行，避免耗时操作

## 日志输出

识别过程中的关键日志：

```
[SpeechRecognitionTool] 创建语音识别引擎
[SpeechRecognitionTool] 语音识别引擎创建成功
[SpeechRecognitionTool] 开始语音识别
[SpeechRecognitionTool] 语音识别引擎已启动
[SpeechRecognitionTool] 音频捕获器创建成功
[SpeechRecognitionTool] 开始录音
[SpeechRecognitionTool] onStart, sessionId: xxx, eventMessage: xxx
[SpeechRecognitionTool] onResult, sessionId: xxx, result: xxx
[SpeechRecognitionTool] onComplete, sessionId: xxx, eventMessage: xxx
[SpeechRecognitionTool] 识别结果: xxx
[SpeechRecognitionTool] 停止语音识别
[SpeechRecognitionTool] 录音已停止
[SpeechRecognitionTool] 识别引擎已完成
[SpeechRecognitionTool] 释放资源
[SpeechRecognitionTool] 音频捕获器已释放
[SpeechRecognitionTool] 识别引擎已关闭
```

## 常见问题

### 1. 识别失败

- 检查麦克风权限是否已授予
- 检查网络连接是否正常
- 查看日志输出了解具体错误信息

### 2. 识别结果不准确

- 确保环境安静，避免噪音干扰
- 说话清晰，语速适中
- 检查麦克风是否正常工作

### 3. 资源未释放

- 确保在页面销毁时调用 `release()` 方法
- 检查是否有异常导致资源未正确释放

## 与原有功能的关系

新增的实时语音识别功能与原有的录音上传功能完全独立：

- **录音上传**：使用 `media.AVRecorder` 录制音频文件，上传到服务器进行转换
- **实时识别**：使用 `speechRecognizer` 和 `audio.AudioCapturer` 进行本地实时识别

两者互不影响，可以同时使用，但建议根据场景选择合适的功能：

- 需要高质量转换 → 使用录音上传
- 需要快速响应 → 使用实时识别

## 更新日志

### v1.0.0 (2026-02-02)

- 新增实时语音识别功能
- 添加 `SpeechRecognitionTool` 工具类
- 在 HomePage 中集成实时识别按钮
- 优化识别结果显示和交互体验