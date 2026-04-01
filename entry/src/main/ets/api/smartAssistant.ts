import service from '../common/utils/request'
import { globalCfg } from '../config/setting'
import { FormData } from '@ohos/axios'
import fs from '@ohos.file.fs'
import { Log } from '../common/utils/log'

// 发送消息/智能查询
export function sendMessage<T>(question: string) {
  const data = {
    question,
  }
  return service.request<T>({
    url: '/data/sql/personResult',
    method: 'post',
    data
  })
}

// 语音转文字
export async function speechToText<T>(audioFile: string) {
  try {
    Log.info('[speechToText] 开始读取音频文件:', audioFile)

    // 读取文件内容
    const file = fs.openSync(audioFile, fs.OpenMode.READ_ONLY)
    const stat = fs.statSync(audioFile)
    const buffer = new ArrayBuffer(stat.size)
    fs.readSync(file.fd, buffer)
    fs.closeSync(file)

    Log.info('[speechToText] 音频文件读取成功, 大小:', stat.size)

    // 从文件路径中提取文件名
    const fileName = audioFile.split('/').pop() || 'audio.m4a'

    const formData = new FormData()
    // 使用 ArrayBuffer 上传文件
    formData.append('file', buffer, fileName)

    Log.info('[speechToText] 开始上传音频到服务器')

    const response = await service.request<T>({
      url: '/coze/Transcription',
      method: 'post',
      data: formData,
      headers: {
        'Content-Type': 'multipart/form-data',
      },
      baseURL: globalCfg.speechBaseUrl,
    })

    Log.info('[speechToText] 语音转文字API调用成功')
    return response
  } catch (error) {
    Log.error('[speechToText] 语音转文字失败:', error)
    
    // 添加更详细的错误信息
    if (error instanceof Error) {
      if (error.message.includes('500')) {
        throw new Error('服务器内部错误，请稍后重试');
      } else if (error.message.includes('Network Error')) {
        throw new Error('网络连接异常，请检查网络设置');
      }
    }
    
    throw error;
  }
}