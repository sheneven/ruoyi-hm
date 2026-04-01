import router from '@ohos.router';
import { footerMenu, home } from '../config/theme'
import { ToolBar } from '../config/type'
import { validLogin } from '../common/utils/auth'
import audio from '@ohos.multimedia.audio';
import media from '@ohos.multimedia.media';
import fs from '@ohos.file.fs';
import { BusinessError } from '@ohos.base';
import common from '@ohos.app.ability.common';
/*import { transcribeAudio } from '../api/speech'
import { sendMessage as sendChatMessage } from '../api/chat'*/
import { popMsg } from '../common/utils/ruoyi'
import { sendMessage } from '../api/smartAssistant'
import { SpeechRecognitionTool } from '../common/utils/SpeechRecognitionTool'
import { SpeechRecognitionMask } from '../view/SpeechRecognitionMask'
import { SpeechRecognitionMaskManager } from '../view/SpeechRecognitionMask'

interface ChatMessage {
  id: number
  text: string
  isUser: boolean
  time: string
}

interface RecognizerCallback {
  onSuccess: (text: string) => void
  onError: (errorMessage: string) => void
  onPartialResult?: (text: string) => void
  onStart?: () => void
  onComplete?: () => void
}

interface PersonResult {
  name?: string
  sex?: string
  birth?: string
  id_no?: string
  mobile_no?: string
  place?: string
  nation?: string
  career?: string
  gzdw?: string
  edu?: string
}

interface ApiResponseData {
  msg?: string
  data?: string
}

interface ApiResponse {
  data: Array<PersonResult> | ApiResponseData
}

/**
 * 主页
 */
@Entry
@Component
struct HomePage {
  pageStack: NavPathStack = new NavPathStack()
  @State tools: Array<ToolBar> = footerMenu.toolbar
  @State currentIndex: number = 0
  @State messageList: Array<ChatMessage> = [
    { id: 1, text: '你好！欢迎来到智能政务助手', isUser: false, time: '10:00' },
    { id: 2, text: '请问有什么可以帮您的？', isUser: false, time: '10:00' }
  ]
  @State inputText: string = ''
  @State isRecording: boolean = false
  @State recognitionPartialText: string = ''
  @State showRecognitionMask: boolean = false
  @State maskStatusText: string = '正在识别，请稍候...'
  @State maskAnimationMode: 'recognizing' | 'sending' = 'recognizing' // 遮罩层动画模式
  private recognitionTimer: number = -1

  onPageShow() {
    validLogin()
    this.currentIndex = 0
    
    // 应用启动时重置所有遮罩层状态
    SpeechRecognitionMaskManager.reset()
  }

  async startRecording() {
    console.info('[HomePage] 开始语音识别流程')

    try {
      if (this.isRecording) {
        console.warn('[HomePage] 语音识别正在进行中')
        return
      }

      const context = getContext(this) as common.UIAbilityContext

      // 设置语音识别回调
      const callback: RecognizerCallback = {
        onStart: (): void => {
          console.info('[HomePage] 语音识别开始 - 阶段1：语音采集')
          this.isRecording = true
          this.recognitionPartialText = ''
          
          // 阶段1：显示遮罩层，状态为"语音转文字"
          // 先调用showCollecting强制重置状态
          SpeechRecognitionMaskManager.showCollecting()
          this.maskStatusText = SpeechRecognitionMaskManager.getStatusText()
          this.showRecognitionMask = true
          
          // 设置动画模式为识别中（起伏律动）
          this.maskAnimationMode = 'recognizing'
        },
        onPartialResult: (text: string): void => {
          console.info('[HomePage] 识别中间结果:', text)
          this.recognitionPartialText = text
        },
        onComplete: (): void => {
          console.info('[HomePage] 语音识别完成 - 准备进入发送阶段')
          this.isRecording = false

          // 优化：移除 ready_to_send 状态，直接等待 onSuccess 触发发送流程
          // 减少不必要的状态切换，提升响应速度
          console.info('[HomePage] 等待识别结果返回')
        },
        onSuccess: (text: string): void => {
          console.info('[HomePage] 语音识别成功，结果:', text)

          // 优化：移除冗余的状态切换，直接进入发送流程
          // 设置动画模式为发送中（环形动画）
          this.maskAnimationMode = 'sending'
          this.maskStatusText = '正在发送结果...'
          console.info('[HomePage] 开始发送消息，动画模式：', this.maskAnimationMode)

          // 将识别结果设置为输入内容并发送
          this.inputText = text
          this.recognitionPartialText = ''

          // 执行发送
          this.sendRecognitionResult()
        },
        onError: (errorMessage: string): void => {
          console.error('[HomePage] 语音识别错误:', errorMessage)
          this.isRecording = false
          this.recognitionPartialText = ''
          
          // 根据错误类型显示对应状态
          let errorType: 'interrupted' | 'failed' | 'timeout' = 'failed'
          if (errorMessage.includes('中断')) {
            errorType = 'interrupted'
          } else if (errorMessage.includes('超时')) {
            errorType = 'timeout'
          }
          
          // 强制显示异常状态，不受任何条件限制
          this.maskStatusText = SpeechRecognitionMaskManager.errorTextMap[errorType]
          SpeechRecognitionMaskManager.showError(errorType)
          popMsg('识别失败: ' + errorMessage)
          console.info('[HomePage] 强制显示异常状态，类型：', errorType, '提示词：', this.maskStatusText)
          
          // 延迟隐藏遮罩层（确保用户能看到异常提示）
          setTimeout(() => {
            this.showRecognitionMask = false
            SpeechRecognitionMaskManager.hideMask()
            console.info('[HomePage] 异常处理完成，遮罩层已隐藏')
          }, 2000)
        }
      }

      // 开始语音识别
      const success = await SpeechRecognitionTool.startRecognition(context, callback)

      if (!success) {
        console.error('[HomePage] 启动语音识别失败')
        this.isRecording = false
        this.showRecognitionMask = false
        SpeechRecognitionMaskManager.hideMask()
        return
      }

      console.info('[HomePage] 语音识别启动成功')

      // 60秒自动停止识别
      this.recognitionTimer = setTimeout(() => {
        if (this.isRecording) {
          console.info('[HomePage] 识别60秒超时，自动停止')
          // 显示超时状态
          this.maskStatusText = SpeechRecognitionMaskManager.errorTextMap['timeout']
          SpeechRecognitionMaskManager.showError('timeout')
          this.stopRecording()
        }
      }, 60000)
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 开始语音识别失败:', err.message)
      popMsg('开始语音识别失败')
      this.isRecording = false
      this.showRecognitionMask = false
      SpeechRecognitionMaskManager.hideMask()
    }
  }

  async stopRecording() {
    console.info('[HomePage] 停止语音识别流程')
    try {
      if (this.recognitionTimer !== -1) {
        clearTimeout(this.recognitionTimer)
        this.recognitionTimer = -1
        console.info('[HomePage] 清除识别定时器')
      }

      // 用户松开按住说话，切换到识别中阶段
      if (SpeechRecognitionMaskManager.getCurrentPhase() === 'collecting') {
        SpeechRecognitionMaskManager.switchToRecognizing()
        this.maskStatusText = SpeechRecognitionMaskManager.getStatusText()
        console.info('[HomePage] 用户松开按住说话，切换到识别中阶段，提示词：', this.maskStatusText)
      }

      // 停止语音识别
      const result = await SpeechRecognitionTool.stopRecognition()
      console.info('[HomePage] 语音识别停止，结果:', result)

      this.isRecording = false
      this.recognitionPartialText = ''
      // 注意：不在此处隐藏遮罩层，遮罩层将在发送完成后才隐藏
      console.info('[HomePage] 识别状态已重置，遮罩层保持展示')
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 停止语音识别失败:', err.message)
      this.isRecording = false
      // 注意：不在此处隐藏遮罩层
    }
  }

  /**
   * 发送语音识别结果（包含完整的三阶段状态流转）
   */
  async sendRecognitionResult() {
    if (this.inputText.trim() === '') {
      console.warn('[HomePage] 发送消息内容为空，跳过发送')
      this.showRecognitionMask = false
      SpeechRecognitionMaskManager.hideMask()
      return
    }

    const userMessage = this.inputText
    const now = new Date()
    const time = `${now.getHours().toString().padStart(2, '0')}:${now.getMinutes().toString().padStart(2, '0')}`
    
    console.info('[HomePage] 开始发送识别结果:', { content: userMessage, time: time })

    try {
      // 调用智能助手API发送消息
      console.info('[HomePage] 开始调用智能助手API')

      const response = await sendMessage<ApiResponse>(userMessage)
      console.info('[HomePage] 智能助手API调用成功')

      if (response && response.data) {
        // 处理返回的数据，提取查询结果
        let replyText = '抱歉,我无法回答这个问题'

        if (Array.isArray(response.data) && response.data.length > 0) {
          // 如果返回的是数组，格式化显示
          const result: PersonResult = response.data[0]
          replyText = `查询结果：\n姓名：${result.name || '未知'}\n性别：${result.sex || '未知'}\n出生日期：${result.birth || '未知'}\n身份证号：${result.id_no || '未知'}\n手机号：${result.mobile_no || '未知'}\n地址：${result.place || '未知'}\n民族：${result.nation || '未知'}\n职业：${result.career || '未知'}\n工作单位：${result.gzdw || '未知'}\n学历：${result.edu || '未知'}`
        } else {
          // 不是数组，作为 ApiResponseData 处理
          const apiData = response.data as string;
          if (apiData) {
            replyText = apiData
          }
        }

        console.info('[HomePage] 收到智能助手回复:', replyText)

        // 添加用户消息
        this.messageList.push({
          id: this.messageList.length + 1,
          text: userMessage,
          isUser: true,
          time: time
        })
        this.inputText = ''

        // 添加智能助手回复
        const replyTime = new Date()
        this.messageList.push({
          id: this.messageList.length + 1,
          text: replyText,
          isUser: false,
          time: `${replyTime.getHours().toString().padStart(2, '0')}:${replyTime.getMinutes().toString().padStart(2, '0')}`
        })
        console.info('[HomePage] 智能助手回复已添加到消息列表')
        
        // 发送成功：切换到发送成功状态
        this.handleSendSuccess()
      } else {
        console.error('[HomePage] 智能助手API响应数据为空')
        throw new Error('响应数据为空')
      }
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 发送消息失败:', err.message)
      popMsg('发送消息失败')

      // 发送失败：显示发送失败状态
      this.handleSendError()
    }
    console.info('[HomePage] 消息发送流程结束')
  }
  
  /**
   * 处理发送成功（发送成功阶段的正常结束机制）
   */
  private handleSendSuccess(): void {
    console.info('[HomePage] 发送成功 - 执行正常结束流程')
    
    // 强制切换到发送成功状态，不受任何条件限制
    SpeechRecognitionMaskManager.switchToSuccess()
    this.maskStatusText = SpeechRecognitionMaskManager.getStatusText()
    console.info('[HomePage] 强制切换到发送成功状态，提示词：', this.maskStatusText)
    
    // 平滑终止视觉加载动效（≤300ms）
    // 通过状态控制动画模式
    this.maskAnimationMode = 'sending'

    // 动画停止后，临时切换状态文字为"发送成功！"（优化：从500ms减少到200ms）
    setTimeout(() => {
      // 隐藏遮罩层（与动效终止同步执行）
      this.showRecognitionMask = false
      SpeechRecognitionMaskManager.hideMask()

      // 恢复所有被遮罩层限制的可交互元素的操作权限
      // 界面已回归正常交互状态，消息已填充至展示区域
      console.info('[HomePage] 遮罩层已隐藏，界面恢复正常交互')
    }, 200)
  }
  
  /**
   * 处理发送错误
   */
  private handleSendError(): void {
    console.error('[HomePage] 发送失败 - 显示异常状态')
    
    // 强制显示发送失败状态，不受任何条件限制
    this.maskStatusText = SpeechRecognitionMaskManager.errorTextMap['send_failed']
    SpeechRecognitionMaskManager.showError('send_failed')
    console.info('[HomePage] 强制显示发送失败状态，提示词：', this.maskStatusText)
    
    // 立即停止动效（通过状态控制）
    this.maskAnimationMode = 'sending'
    
    // 延迟隐藏遮罩层（确保用户能看到异常提示）
    setTimeout(() => {
      this.showRecognitionMask = false
      SpeechRecognitionMaskManager.hideMask()
      console.info('[HomePage] 发送失败，遮罩层已隐藏')
    }, 2000)
  }

  async sendMessage() {
    if (this.inputText.trim() === '') {
      console.warn('[HomePage] 发送消息内容为空，跳过发送')
      return
    }

    const userMessage = this.inputText
    const now = new Date()
    const time = `${now.getHours().toString().padStart(2, '0')}:${now.getMinutes().toString().padStart(2, '0')}`
    
    console.info('[HomePage] 开始发送消息:', { content: userMessage, time: time })

    // 添加用户消息
    this.messageList.push({
      id: this.messageList.length + 1,
      text: userMessage,
      isUser: true,
      time: time
    })
    this.inputText = ''

    try {
      // 调用智能助手API发送消息
      console.info('[HomePage] 开始调用智能助手API')

      const response = await sendMessage<ApiResponse>(userMessage)
      console.info('[HomePage] 智能助手API调用成功')

      if (response && response.data) {
        // 处理返回的数据，提取查询结果
        let replyText = '抱歉,我无法回答这个问题'

        if (Array.isArray(response.data) && response.data.length > 0) {
          // 如果返回的是数组，格式化显示
          const result: PersonResult = response.data[0]
          replyText = `查询结果：\n姓名：${result.name || '未知'}\n性别：${result.sex || '未知'}\n出生日期：${result.birth || '未知'}\n身份证号：${result.id_no || '未知'}\n手机号：${result.mobile_no || '未知'}\n地址：${result.place || '未知'}\n民族：${result.nation || '未知'}\n职业：${result.career || '未知'}\n工作单位：${result.gzdw || '未知'}\n学历：${result.edu || '未知'}`
        } else {

          // 不是数组，作为 ApiResponseData 处理
          const apiData = response.data as string;
          if (apiData) {
            replyText = apiData
          }
        }

        console.info('[HomePage] 收到智能助手回复:', replyText)

        // 添加智能助手回复
        const replyTime = new Date()
        this.messageList.push({
          id: this.messageList.length + 1,
          text: replyText,
          isUser: false,
          time: `${replyTime.getHours().toString().padStart(2, '0')}:${replyTime.getMinutes().toString().padStart(2, '0')}`
        })
        console.info('[HomePage] 智能助手回复已添加到消息列表')
      } else {
        console.error('[HomePage] 智能助手API响应数据为空')
        throw new Error('响应数据为空')
      }
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 发送消息失败:', err.message)
      popMsg('发送消息失败')

      // 添加错误提示消息
      const replyTime = new Date()
      this.messageList.push({
        id: this.messageList.length + 1,
        text: '抱歉,消息发送失败,请稍后重试',
        isUser: false,
        time: `${replyTime.getHours().toString().padStart(2, '0')}:${replyTime.getMinutes().toString().padStart(2, '0')}`
      })
      console.error('[HomePage] 已添加错误提示消息到列表')
    }
    console.info('[HomePage] 消息发送流程结束')
  }

  //定义场景切换动画
  pageTransition() {
    PageTransitionEnter({ duration: 300 })
      .slide(SlideEffect.Left)
    PageTransitionExit({ delay: 100 })
      .translate({ x: 100.0, y: 100.0 })
      .opacity(0)
  }

  @Builder
  renderToolbar() {
    Row() {
      ForEach(this.tools, (item: ToolBar) => {
        Column() {
          Image(item.ico)
            .width(24)
            .height(24)
            .fillColor(this.currentIndex == item.num ? '#007DFF' : '#182431')
          Text(item.text)
            .fontColor(this.currentIndex == item.num ? '#007DFF' : '#182431')
            .fontSize(10)
            .lineHeight(14)
            .fontWeight(500)
            .margin({ top: 3 })
        }.width(104).height(56)
        .onClick(() => {
          if (this.currentIndex != item.num) {
            if (item.url) {
              router.replaceUrl({
                url: item.url
              })
            }
          }
          this.currentIndex = item.num
        })
      })
    }
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor(0xFFFFFF)
    .padding({ top: 10 })
  }

  //显示消息列表
  @Builder
  renderMessageList() {
    List({ space: 10 }) {
      ForEach(this.messageList, (item: ChatMessage) => {
        ListItem() {
          if (item.isUser) {
            // 用户消息
            Row() {
              Text(item.time)
                .fontSize(12)
                .fontColor('#999999')
                .margin({ right: 8 })
              Column() {
                Text(item.text)
                  .fontSize(16)
                  .fontColor('#FFFFFF')
                  .padding(12)
                  .borderRadius(8)
                  .backgroundColor('#007DFF')
              }
              .alignItems(HorizontalAlign.End)

            }
            .width('100%')
            .justifyContent(FlexAlign.End)
          } else {
            // 系统消息
            Row() {
              Column() {
                Text(item.text)
                  .fontSize(16)
                  .fontColor('#182431')
                  .padding(12)
                  .borderRadius(8)
                  .backgroundColor('#FFFFFF')
              }
              .alignItems(HorizontalAlign.Start)
              Text(item.time)
                .fontSize(12)
                .fontColor('#999999')
                .margin({ left: 8 })
            }
            .width('100%')
            .justifyContent(FlexAlign.Start)
          }
        }
      })
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ left: 16, right: 16, top: 16, bottom: 16 })
  }

  //显示输入框
  @Builder
  renderInputBar() {
    Column() {
      // 实时识别结果显示
      if (this.recognitionPartialText) {
        Text(this.recognitionPartialText)
          .width('100%')
          .padding({ left: 16, right: 16, bottom: 8 })
          .fontSize(14)
          .fontColor('#666666')
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      
      Row({ space: 10 }) {
        TextInput({ placeholder: '请输入消息', text: this.inputText })
          .layoutWeight(1)
          .height(40)
          .borderRadius(20)
          .backgroundColor('#F5F5F5')
          .onChange((value: string) => {
            this.inputText = value
          })
          .onSubmit(() => {
            this.sendMessage()
          })

        Button(this.isRecording ? '松开结束' : '按住说话')
          .height(40)
          .width(90)
          .fontSize(14)
          .borderRadius(20)
          .backgroundColor(this.isRecording ? '#FF3B30' : '#007DFF')
          .onTouch((event: TouchEvent) => {
            if (event.type === TouchType.Down) {
              // 按下开始录音
              this.startRecording()
            } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
              // 松开或取消停止录音
              if (this.isRecording) {
                this.stopRecording()
              }
            }
          })

        Button('发送')
          .height(40)
          .width(70)
          .fontSize(14)
          .borderRadius(20)
          .backgroundColor('#007DFF')
          .onClick(() => {
            this.sendMessage()
          })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 10, bottom: 10 })
    .backgroundColor('#FFFFFF')
  }

  build() {
    Navigation(this.pageStack) {
      Stack() {
        Column() {
          this.renderMessageList()
          this.renderInputBar()
        }
        .height('100%')
        .width('100%')
        .backgroundColor('#F0F0F0')
        
        // 语音识别遮罩层
        SpeechRecognitionMask({
          visible: this.showRecognitionMask,
          statusText: this.maskStatusText,
          animationMode: this.maskAnimationMode
        })
      }
    }
    .title(home.title)
    .titleMode(NavigationTitleMode.Full)
    .toolbarConfiguration(this.renderToolbar())
  }
}