# 语音转文字功能实现说明

## 概述
已完成语音转文字功能的实现，包括录音、文件上传、语音转换和自动发送消息的完整流程。

## 修改的文件

### 1. `entry/src/main/ets/api/smartAssistant.ts`
**改进内容:**
- 修复了 `speechToText` 函数，使其能够正确处理文件上传
- 使用 `fs.openSync` 和 `fs.readSync` 读取音频文件的二进制数据
- 使用 ArrayBuffer 格式上传文件到服务器
- 添加了详细的日志记录用于调试

**关键实现:**
```typescript
export async function speechToText<T>(audioFile: string) {
  // 1. 读取音频文件
  const file = fs.openSync(audioFile, fs.OpenMode.READ_ONLY)
  const stat = fs.statSync(audioFile)
  const buffer = new ArrayBuffer(stat.size)
  fs.readSync(file.fd, buffer)
  fs.closeSync(file)

  // 2. 创建 FormData 并上传
  const formData = new FormData()
  formData.append('file', buffer, fileName)

  // 3. 调用 API
  const response = await service.request<T>({
    url: '/coze/Transcription',
    method: 'post',
    data: formData,
    headers: { 'Content-Type': 'multipart/form-data' },
    baseURL: globalCfg.speechBaseUrl,
  })

  return response
}
```

### 2. `entry/src/main/ets/pages/HomePage.ets`
**改进内容:**
- 导入 `speechToText` 函数
- 实现完整的 `transcribeAndSend` 函数
- 修复临时文件删除逻辑（检查文件是否存在）
- 转换成功后自动发送消息

**流程:**
1. 用户按住"按住说话"按钮开始录音
2. 松开按钮停止录音
3. 自动调用语音转文字 API
4. 转换成功后将文本设置为输入内容
5. 自动调用 `sendMessage()` 发送消息
6. 清理临时音频文件

### 3. `entry/src/main/ets/config/setting.ts`
**配置信息:**
```typescript
speechBaseUrl: 'http://116.115.106.230:61014'
```

## API 端点

**语音转文字 API:**
- URL: `{speechBaseUrl}/coze/Transcription`
- 方法: POST
- Content-Type: multipart/form-data
- 参数: file (音频文件的 ArrayBuffer)

**响应格式:**
```typescript
{
  data: {
    data: string  // 转换后的文本
  }
}
```

## 使用方法

1. **开始录音**: 长按"按住说话"按钮
2. **停止录音**: 松开按钮
3. **自动处理**: 系统自动完成以下步骤:
   - 停止录音并释放音频资源
   - 调用语音转文字 API
   - 显示"正在转换语音..."提示
   - 转换成功后自动发送消息
   - 删除临时音频文件

## 日志输出

完整的日志链路:
```
[HomePage] 开始录音流程
[HomePage] 创建临时录音文件: /cache/audio_xxx.m4a
[HomePage] 音频捕获器启动成功，开始录音
[HomePage] 停止录音流程
[HomePage] 音频捕获器停止成功
[HomePage] 音频捕获器资源释放成功
[HomePage] 录音状态已重置
[HomePage] 开始调用语音转文字流程
[speechToText] 开始读取音频文件
[speechToText] 音频文件读取成功, 大小: xxx
[speechToText] 开始上传音频到服务器
[speechToText] 语音转文字API调用成功
[HomePage] 语音转文字成功，文本内容: xxx
[HomePage] 临时音频文件删除成功
```

## 注意事项

1. **文件格式**: 录音使用 M4A 格式 (AAC 编码, 48kHz)
2. **录音时长**: 最长 60 秒，超时自动停止
3. **临时文件**: 录音文件存储在应用的 cacheDir 中，使用后自动删除
4. **错误处理**: 所有步骤都有 try-catch 保护，失败时会显示提示信息
5. **网络超时**: API 超时设置为 60 秒

## 可能需要调整的地方

1. **API 响应格式**: 如果后端返回的数据结构不同，需要调整 `response.data.data` 的访问路径
2. **音频质量**: 可以在 `initAudioCapturer` 中调整音频编码参数
3. **提示文案**: 可以修改 `popMsg` 中的提示文字
4. **录音时长**: 修改 `setTimeout` 中的 60000 (毫秒) 来改变最长录音时间

## 测试建议

1. 测试不同时长的录音（短、中、长）
2. 测试网络异常情况
3. 测试语音识别准确性
4. 检查临时文件是否正确清理
5. 检查消息是否正确发送和显示
