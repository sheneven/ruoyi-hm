import { speechRecognizer } from '@kit.CoreSpeechKit'
import { audio } from '@kit.AudioKit'
import { Log } from './log'
import common from '@ohos.app.ability.common'
import abilityAccessCtrl from '@ohos.abilityAccessCtrl'
import { Permissions } from '@ohos.abilityAccessCtrl'
import { BusinessError } from '@ohos.base'

/**
 * 语音识别结果回调接口
 */
export interface RecognizerCallback {
  onSuccess: (text: string) => void
  onError: (errorMessage: string) => void
  onPartialResult?: (text: string) => void
  onStart?: () => void
  onComplete?: () => void
}

/**
 * 语音识别工具类
 * 使用 speechRecognizer 和 audio API 实现实时语音转文字
 */
export class SpeechRecognitionTool {
  // 录音音频捕获对象
  private static audioCapturer: audio.AudioCapturer | null = null
  
  // 语音识别引擎对象
  private static asrEngine: speechRecognizer.SpeechRecognitionEngine | null = null
  
  // 语音识别的会话 ID
  private static sessionId: string = ''
  
  // 识别结果文本
  private static recognitionText: string = ''
  
  // 是否正在识别
  private static isRecognizing: boolean = false
  
  // 回调函数
  private static callback: RecognizerCallback | null = null
  
  // 兼容性校验定时器
  private static compatibilityCheckTimer: number = -1
  
  // 上一次写入数据时间
  private static lastWriteTime: number = 0
  
  // 是否检测到遮罩层干扰
  private static maskInterferenceDetected: boolean = false
  
  // 遮罩层状态变更回调
  private static maskStateChangeCallback: ((visible: boolean, status: 'normal' | 'error' | 'timeout' | 'interrupted', message: string) => void) | null = null
  
  /**
   * 设置遮罩层状态变更回调
   */
  static setMaskStateChangeCallback(callback: (visible: boolean, status: 'normal' | 'error' | 'timeout' | 'interrupted', message: string) => void): void {
    this.maskStateChangeCallback = callback
  }
  
  /**
   * 通知遮罩层状态变更
   */
  private static notifyMaskStateChange(visible: boolean, status: 'normal' | 'error' | 'timeout' | 'interrupted' = 'normal', message: string = ''): void {
    if (this.maskStateChangeCallback) {
      this.maskStateChangeCallback(visible, status, message)
    }
  }

  /**
   * 请求麦克风权限
   */
  static async requestPermission(context: common.UIAbilityContext): Promise<boolean> {
    try {
      const permissions: Array<Permissions> = ['ohos.permission.MICROPHONE']
      const atManager = abilityAccessCtrl.createAtManager()
      
      Log.info('[SpeechRecognitionTool] 请求麦克风权限')
      const result = await atManager.requestPermissionsFromUser(context, permissions)
      
      if (result.authResults[0] === 0) {
        Log.info('[SpeechRecognitionTool] 麦克风权限授予成功')
        return true
      } else {
        Log.error('[SpeechRecognitionTool] 麦克风权限被拒绝')
        return false
      }
    } catch (error) {
      Log.error('[SpeechRecognitionTool] 请求权限异常:', error)
      return false
    }
  }

  /**
   * 开始语音识别
   * @param context UIAbility上下文
   * @param callback 回调函数
   */
  static async startRecognition(context: common.UIAbilityContext, callback: RecognizerCallback): Promise<boolean> {
    try {
      // 强制清理可能存在的旧资源
      if (this.asrEngine || this.audioCapturer) {
        Log.warn('[SpeechRecognitionTool] 检测到未清理的资源，执行强制清理')
        await this.cleanup()
      }

      // 检查是否已经在识别中
      if (this.isRecognizing) {
        Log.warn('[SpeechRecognitionTool] 语音识别正在进行中，先清理之前的资源')
        await this.cleanup()
      }

      // 请求权限
      const hasPermission = await this.requestPermission(context)
      if (!hasPermission) {
        callback.onError('请授予麦克风权限')
        return false
      }

      this.isRecognizing = true
      this.callback = callback
      this.recognitionText = ''
      
      // 生成会话ID
      this.sessionId = `session_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
      Log.info('[SpeechRecognitionTool] 开始语音识别，会话ID:', this.sessionId)

      try {
        // 1. 创建语音识别引擎（设置超时）
        Log.info('[SpeechRecognitionTool] 创建语音识别引擎')
        
        const createEnginePromise = speechRecognizer.createEngine({
          language: 'zh-CN',
          online: 1,
          extraParams: { 
            "locate": "CN", 
            "recognizerMode": "short" 
          }
        })
        
        const timeoutPromise = new Promise((_, reject) => {
          setTimeout(() => reject(new Error('创建引擎超时')), 10000)
        })
        
        this.asrEngine = await Promise.race([createEnginePromise, timeoutPromise]) as speechRecognizer.SpeechRecognitionEngine
        Log.info('[SpeechRecognitionTool] 语音识别引擎创建成功')

        // 2. 设置识别监听器
        const listener: speechRecognizer.RecognitionListener = {
          // 开始识别成功回调
          onStart: (sessionId: string, eventMessage: string) => {
            Log.info(`[SpeechRecognitionTool] onStart, sessionId: ${sessionId}, eventMessage: ${eventMessage}`)
            this.callback?.onStart?.()
          },
          
          // 事件回调
          onEvent: (sessionId: string, eventCode: number, eventMessage: string) => {
            Log.info(`[SpeechRecognitionTool] onEvent, sessionId: ${sessionId}, eventCode: ${eventCode}, eventMessage: ${eventMessage}`)
          },
          
          // 识别结果回调，包括中间结果和最终结果
          onResult: (sessionId: string, result: speechRecognizer.SpeechRecognitionResult) => {
            Log.info(`[SpeechRecognitionTool] onResult, sessionId: ${sessionId}, result: ${JSON.stringify(result)}`)
            
            // 保存识别结果
            this.recognitionText = result.result
            
            // 通知中间结果
            if (this.callback?.onPartialResult && !result.isLast) {
              this.callback.onPartialResult(result.result)
            }
            
            Log.info('[SpeechRecognitionTool] 识别结果:', result.result, '是否最终:', result.isLast)
          },
          
          // 识别完成回调
          onComplete: (sessionId: string, eventMessage: string) => {
            Log.info(`[SpeechRecognitionTool] onComplete, sessionId: ${sessionId}, eventMessage: ${eventMessage}`)
            this.isRecognizing = false
            this.callback?.onComplete?.()
            
            // 返回最终识别结果
            if (this.recognitionText && this.recognitionText.trim()) {
              this.callback?.onSuccess(this.recognitionText)
            } else {
              this.callback?.onError('未识别到语音内容')
            }
            
            // 延迟清理资源
            setTimeout(() => {
              this.cleanup()
            }, 1000)
          },
          
          // 错误回调
          onError: (sessionId: string, errorCode: number, errorMessage: string) => {
            Log.error(`[SpeechRecognitionTool] onError, sessionId: ${sessionId}, errorCode: ${errorCode}, errorMessage: ${errorMessage}`)
            this.isRecognizing = false
            
            let errorMsg = '语音识别失败'
            let status: 'normal' | 'error' | 'timeout' | 'interrupted' = 'error'
            
            if (errorCode === 1002200006) {
              errorMsg = '识别引擎正忙，请稍后再试'
            } else if (errorCode === 1002200001) {
              errorMsg = '网络异常，请检查网络连接'
              status = 'error'
            } else if (errorCode === 1002200005) {
              errorMsg = '识别超时'
              status = 'timeout'
            } else if (errorCode === 1002200003) {
              errorMsg = '语音中断，未识别到内容'
              status = 'interrupted'
            } else if (errorMessage) {
              errorMsg = errorMessage
            }
            
            // 通知遮罩层状态变更
            SpeechRecognitionTool.notifyMaskStateChange(true, status, errorMsg)
            
            this.callback?.onError(errorMsg)
            
            // 延迟清理资源
            setTimeout(() => {
              this.cleanup()
            }, 1000)
          }
        }
        
        this.asrEngine.setListener(listener)

        // 3. 设置识别参数并开始识别
        const recognizerParams: speechRecognizer.StartParams = {
          sessionId: this.sessionId,
          audioInfo: {
            audioType: 'pcm',
            sampleRate: 16000,
            soundChannel: 1,
            sampleBit: 16
          },
          extraParams: { 
            "vadBegin": 2000, 
            "vadEnd": 3000, 
            "maxAudioDuration": 40000 
          }
        }
        
        Log.info('[SpeechRecognitionTool] 启动语音识别引擎')
        this.asrEngine.startListening(recognizerParams)

        // 4. 创建音频捕获器
        const audioCapturerOptions: audio.AudioCapturerOptions = {
          streamInfo: {
            samplingRate: audio.AudioSamplingRate.SAMPLE_RATE_16000,
            channels: audio.AudioChannel.CHANNEL_1,
            sampleFormat: audio.AudioSampleFormat.SAMPLE_FORMAT_S16LE,
            encodingType: audio.AudioEncodingType.ENCODING_TYPE_RAW
          },
          capturerInfo: {
            source: audio.SourceType.SOURCE_TYPE_MIC,
            capturerFlags: 0
          }
        }

        Log.info('[SpeechRecognitionTool] 创建音频捕获器')
        this.audioCapturer = await audio.createAudioCapturer(audioCapturerOptions)

        // 5. 监听音频数据并写入识别引擎
        this.audioCapturer.on('readData', (buffer: ArrayBuffer) => {
          if (this.asrEngine && this.isRecognizing) {
            try {
              this.asrEngine.writeAudio(this.sessionId, new Uint8Array(buffer))
              // 更新写入时间用于兼容性校验
              this.updateWriteTime()
            } catch (e) {
              Log.error('[SpeechRecognitionTool] 写入音频数据失败:', e)
            }
          }
        })

        // 6. 开始录音
        Log.info('[SpeechRecognitionTool] 开始录音')
        await this.audioCapturer.start()
        
        // 7. 启动兼容性校验
        this.startCompatibilityCheck()
        
        return true
      } catch (engineError) {
        const err = engineError as BusinessError
        Log.error('[SpeechRecognitionTool] 创建引擎或启动识别失败:', err.message)
        this.isRecognizing = false
        await this.cleanup()
        callback.onError('启动语音识别失败: ' + err.message)
        return false
      }
    } catch (error) {
      const err = error as BusinessError
      Log.error('[SpeechRecognitionTool] 开始语音识别异常:', err.message, err)
      this.isRecognizing = false
      await this.cleanup()
      callback.onError('启动语音识别失败: ' + err.message)
      return false
    }
  }

  /**
   * 停止语音识别
   */
  static async stopRecognition(): Promise<string> {
    try {
      Log.info('[SpeechRecognitionTool] 停止语音识别')
      
      const result = this.recognitionText
      
      // 停止录音
      if (this.audioCapturer) {
        try {
          await this.audioCapturer.stop()
          Log.info('[SpeechRecognitionTool] 录音已停止')
        } catch (e) {
          Log.warn('[SpeechRecognitionTool] 停止录音失败:', e)
        }
      }

      // 完成识别
      if (this.asrEngine && this.sessionId) {
        try {
          this.asrEngine.finish(this.sessionId)
          Log.info('[SpeechRecognitionTool] 识别引擎已完成')
        } catch (e) {
          Log.warn('[SpeechRecognitionTool] 完成识别失败:', e)
        }
      }

      this.isRecognizing = false

      // 等待一小段时间确保识别完成（优化：从500ms减少到200ms）
      await new Promise<void>(resolve => setTimeout(resolve, 200))

      Log.info('[SpeechRecognitionTool] 识别结果:', result)
      return result
    } catch (error) {
      const err = error as BusinessError
      Log.error('[SpeechRecognitionTool] 停止语音识别异常:', err.message)
      this.isRecognizing = false
      return this.recognitionText
    }
  }

  /**
   * 取消语音识别
   */
  static async cancelRecognition(): Promise<void> {
    try {
      Log.info('[SpeechRecognitionTool] 取消语音识别')
      
      this.isRecognizing = false
      
      // 停止录音
      if (this.audioCapturer) {
        try {
          await this.audioCapturer.stop()
        } catch (e) {
          Log.warn('[SpeechRecognitionTool] 停止录音失败:', e)
        }
      }

      // 取消识别
      if (this.asrEngine && this.sessionId) {
        try {
          this.asrEngine.finish(this.sessionId)
        } catch (e) {
          Log.warn('[SpeechRecognitionTool] 取消识别失败:', e)
        }
      }
      
      await this.cleanup()
    } catch (error) {
      const err = error as BusinessError
      Log.error('[SpeechRecognitionTool] 取消语音识别异常:', err.message)
      await this.cleanup()
    }
  }

  /**
   * 清理资源
   */
  private static async cleanup(): Promise<void> {
    Log.info('[SpeechRecognitionTool] 开始清理资源')
    
    // 停止兼容性校验
    this.stopCompatibilityCheck()
    
    try {
      // 释放音频捕获器
      if (this.audioCapturer) {
        try {
          // 先停止录音
          try {
            await this.audioCapturer.stop()
          } catch (e) {
            Log.warn('[SpeechRecognitionTool] 停止录音失败:', e)
          }
          
          // 释放资源
          try {
            await this.audioCapturer.release()
          } catch (e) {
            Log.warn('[SpeechRecognitionTool] 释放音频捕获器失败:', e)
          }
          
          Log.info('[SpeechRecognitionTool] 音频捕获器已释放')
        } catch (e) {
          Log.warn('[SpeechRecognitionTool] 音频捕获器清理异常:', e)
        }
        this.audioCapturer = null
      }

      // 关闭识别引擎
      if (this.asrEngine) {
        try {
          // 完成识别
          if (this.sessionId) {
            try {
              this.asrEngine.finish(this.sessionId)
            } catch (e) {
              Log.warn('[SpeechRecognitionTool] 完成识别失败:', e)
            }
          }
          
          // 关闭引擎
          try {
            await this.asrEngine.shutdown()
          } catch (e) {
            Log.warn('[SpeechRecognitionTool] 关闭识别引擎失败:', e)
          }
          
          Log.info('[SpeechRecognitionTool] 识别引擎已关闭')
        } catch (e) {
          Log.warn('[SpeechRecognitionTool] 识别引擎清理异常:', e)
        }
        this.asrEngine = null
      }

      // 清空状态
      this.isRecognizing = false
      this.recognitionText = ''
      this.callback = null
      this.sessionId = ''
      this.lastWriteTime = 0
      this.maskInterferenceDetected = false
      
      Log.info('[SpeechRecognitionTool] 资源清理完成')
    } catch (error) {
      Log.error('[SpeechRecognitionTool] 清理资源异常:', error)
      // 即使清理失败，也要重置状态
      this.isRecognizing = false
      this.recognitionText = ''
      this.callback = null
      this.sessionId = ''
      this.audioCapturer = null
      this.asrEngine = null
      this.lastWriteTime = 0
      this.maskInterferenceDetected = false
    }
  }

  /**
   * 获取当前识别状态
   */
  static isBusy(): boolean {
    return this.isRecognizing
  }

  /**
   * 获取当前识别结果
   */
  static getCurrentResult(): string {
    return this.recognitionText
  }
  
  /**
   * 开始兼容性校验
   * 检查语音采集通道、音频数据传输、识别算法进程是否正常
   */
  private static startCompatibilityCheck(): void {
    // 清除之前的校验定时器
    this.stopCompatibilityCheck()
    
    this.lastWriteTime = Date.now()
    this.maskInterferenceDetected = false
    
    Log.info('[SpeechRecognitionTool] 开始兼容性校验')
    
    // 每2秒检查一次
    this.compatibilityCheckTimer = setInterval(() => {
      this.checkCompatibility()
    }, 2000)
  }
  
  /**
   * 停止兼容性校验
   */
  private static stopCompatibilityCheck(): void {
    if (this.compatibilityCheckTimer !== -1) {
      clearInterval(this.compatibilityCheckTimer)
      this.compatibilityCheckTimer = -1
      Log.info('[SpeechRecognitionTool] 停止兼容性校验')
    }
  }
  
  /**
   * 执行兼容性校验
   */
  private static checkCompatibility(): void {
    if (!this.isRecognizing) {
      this.stopCompatibilityCheck()
      return
    }
    
    const currentTime = Date.now()
    const timeSinceLastWrite = currentTime - this.lastWriteTime
    
    // 检查1: 音频数据是否持续传输
    if (timeSinceLastWrite > 3000) {
      Log.warn('[SpeechRecognitionTool] 检测到音频数据传输中断，超过3秒无数据')
      this.handleCompatibilityIssue('音频数据传输中断')
      return
    }
    
    // 检查2: 语音采集通道是否正常
    if (this.audioCapturer) {
      try {
        const state = this.audioCapturer.getCapturerInfo()
        if (!state) {
          Log.warn('[SpeechRecognitionTool] 检测到音频捕获器状态异常')
          this.handleCompatibilityIssue('音频捕获器状态异常')
          return
        }
      } catch (e) {
        Log.warn('[SpeechRecognitionTool] 检查音频捕获器状态失败:', e)
        this.handleCompatibilityIssue('音频捕获器检查失败')
        return
      }
    }
    
    // 检查3: 遮罩层是否干扰核心功能（通过回调检查）
    // 通知外部检查遮罩层状态
    if (this.maskInterferenceDetected) {
      // 如果长时间无识别结果且检测到干扰，可能存在遮罩层问题
      if (timeSinceLastWrite > 2000 && this.recognitionText.length === 0) {
        Log.warn('[SpeechRecognitionTool] 检测到可能存在遮罩层干扰')
        this.maskInterferenceDetected = true
      }
    }
    
    Log.info('[SpeechRecognitionTool] 兼容性校验通过')
  }
  
  /**
   * 处理兼容性问题
   */
  private static handleCompatibilityIssue(issue: string): void {
    Log.error('[SpeechRecognitionTool] 检测到兼容性问题:', issue)
    
    // 如果检测到遮罩层干扰，通知外部隐藏遮罩层但继续识别
    if (this.maskInterferenceDetected) {
      Log.warn('[SpeechRecognitionTool] 自动通知隐藏遮罩层以保障语音识别功能')
      this.notifyMaskStateChange(false, 'normal', '')
      // 记录日志
      Log.error('[SpeechRecognitionTool] 遮罩层干扰已记录，语音识别优先')
    }
    
    // 停止兼容性校验，避免重复触发
    this.stopCompatibilityCheck()
  }
  
  /**
   * 更新数据写入时间
   */
  private static updateWriteTime(): void {
    this.lastWriteTime = Date.now()
  }
}