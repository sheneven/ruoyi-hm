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
import { sendMessage, speechToText } from '../api/smartAssistant'

interface ChatMessage {
  id: number
  text: string
  isUser: boolean
  time: string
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

interface SpeechToTextResponse {
  data: string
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
  private audioCapturer: media.AVRecorder | null = null
  private audioFilePath: string = ''
  private recordingTimer: number = -1

  onPageShow() {
    validLogin()
    this.currentIndex = 0
  }

  async initAudioCapturer() {
    console.info('[HomePage] 初始化音频捕获器')
    try {
      const audioStreamInfo: media.AVRecorderConfig = {
        audioSourceType: media.AudioSourceType.AUDIO_SOURCE_TYPE_MIC,
        profile: {
          audioBitrate: 48000,
          audioChannels: 2,
          audioCodec: media.CodecMimeType.AUDIO_AAC,
          audioSampleRate: 48000,
          fileFormat: media.ContainerFormatType.CFT_MPEG_4A,
        },
        url: `file://${this.audioFilePath}`
      }

      console.info('[HomePage] 创建AVRecorder实例')
      this.audioCapturer = await media.createAVRecorder()
      console.info('[HomePage] AVRecorder实例创建成功，开始准备录音配置')
      await this.audioCapturer.prepare(audioStreamInfo)
      console.info('[HomePage] 音频捕获器初始化完成')
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 初始化录音器失败:', err.message)
      popMsg('初始化录音器失败')
    }
  }

  async startRecording() {
    console.info('[HomePage] 开始录音流程')
    try {
      // 创建临时录音文件
      const context = getContext(this) as common.UIAbilityContext
      let cacheDir = context.cacheDir

      // 预览器环境检查：如果无法获取cacheDir，使用备用路径
      if (!cacheDir) {
        console.warn('[HomePage] 预览器环境：使用临时路径')
        // 在预览器中使用临时目录（仅在内存中，真机会使用正常路径）
        cacheDir = '/data/storage/el2/base/haps/entry/cache'
      }

      const timestamp = new Date().getTime()
      this.audioFilePath = `${cacheDir}/audio_${timestamp}.m4a`
      console.info('[HomePage] 创建临时录音文件:', this.audioFilePath)

      await this.initAudioCapturer()
      console.info('[HomePage] 音频捕获器初始化完成')

      if (this.audioCapturer) {
        await this.audioCapturer.start()
        this.isRecording = true
        console.info('[HomePage] 音频捕获器启动成功，开始录音')

        // 60秒自动停止录音
        this.recordingTimer = setTimeout(() => {
          if (this.isRecording) {
            console.info('[HomePage] 录音60秒超时，自动停止')
            this.stopRecording()
          }
        }, 60000)
      }
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 开始录音失败:', err.message)
      popMsg('开始录音失败')
      this.isRecording = false
    }
  }

  async stopRecording() {
    console.info('[HomePage] 停止录音流程')
    try {
      if (this.recordingTimer !== -1) {
        clearTimeout(this.recordingTimer)
        this.recordingTimer = -1
        console.info('[HomePage] 清除录音定时器')
      }

      if (this.audioCapturer) {
        await this.audioCapturer.stop()
        console.info('[HomePage] 音频捕获器停止成功')
        await this.audioCapturer.release()
        console.info('[HomePage] 音频捕获器资源释放成功')
        this.audioCapturer = null
      }

      this.isRecording = false
      console.info('[HomePage] 录音状态已重置')

      // 调用语音转文字接口
      console.info('[HomePage] 开始调用语音转文字流程')
      await this.transcribeAndSend()
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 停止录音失败:', err.message)
      this.isRecording = false
    }
  }

  async transcribeAndSend() {
    console.info('[HomePage] 开始语音转文字流程')
    try {
      popMsg('正在转换语音...')
      console.info('[HomePage] 开始调用语音转文字API')

      const response = await speechToText<SpeechToTextResponse>(this.audioFilePath)
      console.info('[HomePage] 语音转文字API调用成功')

      if (response && response.data) {
        const transcriptionText = response.data
        console.info('[HomePage] 语音转文字成功，文本内容:', transcriptionText)

        // 将转换的文本设置为输入内容并发送
        this.inputText = transcriptionText
        await this.sendMessage()
      } else {
        console.warn('[HomePage] 语音转文字返回空结果')
        popMsg('语音转换失败，未获取到文本')
      }

      // 删除临时文件
      try {
        if (this.audioFilePath && fs.accessSync(this.audioFilePath)) {
          fs.unlinkSync(this.audioFilePath)
          console.info('[HomePage] 临时音频文件删除成功')
        } else {
          console.info('[HomePage] 临时音频文件不存在，跳过删除')
        }
      } catch (e) {
        console.error('[HomePage] 删除临时文件失败', e)
      }
    } catch (error) {
      const err = error as BusinessError
      console.error('[HomePage] 语音转文字失败:', err.message)
      popMsg('语音转文字失败')
    }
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
            .fillColor(this.currentIndex == item.num ? '#1FBD88' : '#182431')
          Text(item.text)
            .fontColor(this.currentIndex == item.num ? '#1FBD88' : '#182431')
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
    .backgroundColor(Color.Transparent)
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

  // 清空对话记录
  clearChat() {
    this.messageList = [
      { id: 1, text: '你好！我是AI问答助理，有什么可以帮助您的吗?', isUser: false, time: '09:30' }
    ]
    popMsg('已清空聊天记录')
  }

  //显示输入框
  @Builder
  renderInputBar() {
    Row({ space: 10 }) {
      // 清空按钮
      Button() {
        Image($r('app.media.ic_public_refresh'))
          .width(20)
          .height(20)
          .fillColor('#1FBD88')
      }
      .height(40)
      .width(40)
      .borderRadius(20)
      .backgroundColor('#F5F5F5')
      .onClick(() => {
        this.clearChat()
      })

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

      // 麦克风按钮（按住说话）
      Button() {
        Image($r('app.media.icon_voice'))
          .width(24)
          .height(24)
          .fillColor('#1FBD88')
      }
      .height(40)
      .width(40)
      .backgroundColor(Color.Transparent)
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

      // 发送按钮
      Button() {
        Image($r('app.media.icon_send'))
          .width(24)
          .height(24)
          .fillColor('#FFFFFF')
      }
      .height(40)
      .width(40)
      .backgroundColor('#1FBD88')
      .borderRadius(20)
      .enabled(this.inputText.trim() !== '')
      .opacity(this.inputText.trim() ? 1 : 0.5)
      .onClick(() => {
        this.sendMessage()
      })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 10, bottom: 10 })
    //.backgroundColor('#FFFFFF')
  }

  build() {
    Navigation(this.pageStack) {
      Column() {
        // 自定义标题栏
        Row() {
          Text(home.title)
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .layoutWeight(1)
        }
        .width('100%')
        .height(56)
        .padding({ left: 20, right: 20 })

        this.renderMessageList()
        this.renderInputBar()
      }
      .height('100%')
      .width('100%')
    }
    .height('100%')
    .width('100%')
    .linearGradient({
      angle: 135,
      colors: [['#1FBD88', 0.0], ['#FFFFFF', 1.0]]
    })
    .toolbarConfiguration(this.renderToolbar())
  }
}