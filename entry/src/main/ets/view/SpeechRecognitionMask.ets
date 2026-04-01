/**
 * 语音识别遮罩层组件
 * 提供全屏遮罩、音频波形动画、状态提示和异常处理
 * 支持三阶段状态流转：识别中→识别完成待发送→发送中→发送成功
 */

@Component
export struct SpeechRecognitionMask {
  // 是否显示遮罩层
  @Prop @Watch('onVisibleChange') visible: boolean = false
  
  // 状态文字提示
  @Prop statusText: string = '正在识别，请稍候...'
  
  // 动画控制
  @State animationProgress: number = 0
  @State waveAmplitudes: number[] = [0.3, 0.5, 0.7, 0.5, 0.3, 0.6, 0.4, 0.8]
  @State animationMode: 'recognizing' | 'sending' = 'recognizing' // 动画模式：识别中起伏律动 / 发送中匀速律动
  private animationTimer: number = -1
  private lastVisibleState: boolean = false
  private animationStopped: boolean = false // 标记动画是否已停止（用于发送成功时的渐隐）
  
  aboutToAppear() {
    if (this.visible) {
      this.startWaveAnimation()
    }
    this.lastVisibleState = this.visible
  }
  
  aboutToDisappear() {
    this.stopWaveAnimation()
  }
  
  // 监听visible属性变化
  onVisibleChange() {
    if (this.visible !== this.lastVisibleState) {
      if (this.visible) {
        // 显示时重置状态并启动动画（默认为识别模式，显示波形动画）
        this.animationMode = 'recognizing'
        this.animationStopped = false
        this.animationProgress = 0
        this.startWaveAnimation()
      } else {
        // 隐藏时停止动画
        this.stopWaveAnimation()
      }
      this.lastVisibleState = this.visible
    }
  }
  
  /**
   * 设置动画模式
   * @param mode 动画模式：recognizing（识别中起伏律动）/ sending（发送中匀速律动）
   */
  setAnimationMode(mode: 'recognizing' | 'sending'): void {
    this.animationMode = mode
  }
  
  /**
   * 平滑终止动画（用于发送成功时的渐隐效果）
   * @param callback 动画停止后的回调
   */
  fadeOutAnimation(callback?: () => void): void {
    this.animationStopped = true
    // 渐隐效果在动画停止时自动处理
    setTimeout(() => {
      this.stopWaveAnimation()
      callback?.()
    }, 300)
  }
  
  /**
   * 启动动画
   * 模式1（识别中）：波形随采集进度起伏律动（随机变化）
   * 模式2（发送中）：环形动画匀速旋转
   */
  private startWaveAnimation() {
    this.stopWaveAnimation()
    
    // 使用定时器更新动画
    this.animationTimer = setInterval(() => {
      if (this.animationStopped) {
        return // 如果已标记停止，不再更新
      }
      
      if (this.animationMode === 'recognizing') {
        // 识别阶段：随机起伏律动（0.2 ~ 0.8 之间）
        this.waveAmplitudes = this.waveAmplitudes.map(() => {
          return Math.random() * 0.6 + 0.2
        })
      } else {
        // 发送阶段：环形动画匀速旋转
        this.animationProgress -= 10
        if (this.animationProgress < -280) {
          this.animationProgress = 0
        }
      }
    }, 50)
  }
  
  /**
   * 停止波形动画
   */
  private stopWaveAnimation() {
    if (this.animationTimer !== -1) {
      clearInterval(this.animationTimer)
      this.animationTimer = -1
    }
  }
  
  /**
   * 渲染波形动画
   */
  @Builder
  renderWaveAnimation() {
    Row() {
      ForEach(this.waveAmplitudes, (amplitude: number, index: number) => {
        Column() {
          // 波形条
          Rect()
            .width(4)
            .height(amplitude * 60)
            .fill('#007DFF')
            .borderRadius(2)
            .animation({
              duration: 100,
              curve: Curve.EaseInOut,
              iterations: -1
            })
        }
        .alignItems(HorizontalAlign.Center)
        .justifyContent(FlexAlign.Center)
        .margin({ left: index === 0 ? 0 : 3 })
      })
    }
    .height(80)
    .justifyContent(FlexAlign.Center)
  }
  
  /**
   * 渲染环形加载动画
   */
  @Builder
  renderCircularAnimation() {
    Stack() {
      // 外圈
      Circle()
        .width(80)
        .height(80)
        .fill(Color.Transparent)
        .stroke('#E6F0FF')
        .strokeWidth(4)
      
      // 内圈（旋转动画）
      Circle()
        .width(80)
        .height(80)
        .fill(Color.Transparent)
        .stroke('#007DFF')
        .strokeWidth(4)
        .strokeDashArray([180, 100])
        .strokeDashOffset(this.animationProgress)
        .animation({
          duration: 1000,  // 优化：从1500ms减少到1000ms，提升动画响应速度
          curve: Curve.Linear,
          iterations: -1
        })
    }
  }
  
  build() {
    Stack() {
      // 半透明背景遮罩
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0, 0, 0, 0.6)')
        .hitTestBehavior(HitTestMode.Transparent)
      
      // 中心内容卡片
      Column() {
        // 根据动画模式显示不同的动效
        if (this.animationMode === 'recognizing') {
          // 语音转文字阶段：展示音频波形律动动效
          this.renderWaveAnimation()
        } else {
          // 结果发送阶段：切换为环形加载动画
          this.renderCircularAnimation()
        }
        
        // 状态文字
        Text(this.statusText)
          .fontSize(16)
          .fontColor('#FFFFFF')
          .margin({ top: 20 })
          .textAlign(TextAlign.Center)
      }
      .width(280)
      .padding(32)
      .backgroundColor('rgba(30, 30, 30, 0.95)')
      .borderRadius(16)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .shadow({
        radius: 20,
        color: 'rgba(0, 0, 0, 0.3)',
        offsetX: 0,
        offsetY: 4
      })
    }
    .width('100%')
    .height('100%')
    .position({ x: 0, y: 0 })
    .zIndex(9999)
    .visibility(this.visible ? Visibility.Visible : Visibility.None)
    .animation({
      duration: 300,
      curve: Curve.FastOutSlowIn
    })
  }
}

/**
 * 语音识别遮罩层状态管理类
 * 支持完整的三阶段状态流转和精细化异常处理
 */
export class SpeechRecognitionMaskManager {
  // 是否正在显示遮罩层
  private static isMaskVisible: boolean = false
  
  // 当前阶段状态
  private static currentPhase: 'collecting' | 'recognizing' | 'ready_to_send' | 'sending' | 'success' = 'collecting'
  
  // 异常状态
  private static currentStatus: 'normal' | 'interrupted' | 'failed' | 'timeout' | 'send_failed' | 'send_timeout' | 'send_interrupted' = 'normal'
  
  // 错误信息
  private static errorMessage: string = ''
  
  // 阶段文案映射
  private static phaseTextMap: Record<string, string> = {
    'collecting': '语音转文字',
    'recognizing': '正在识别中，请稍后',
    'ready_to_send': '识别完成，准备发送结果...',
    'sending': '正在发送中...',
    'success': '发送成功！'
  }
  
  // 异常文案映射
  public static errorTextMap: Record<string, string> = {
    'interrupted': '语音中断，未识别到内容，请重试',
    'failed': '识别失败，请检查麦克风或网络后重试',
    'timeout': '识别超时，建议缩短语音时长后重试',
    'send_failed': '结果发送失败，请检查网络后重新发送',
    'send_timeout': '结果发送超时，可手动点击重新发送',
    'send_interrupted': '结果发送中断，请重新发送'
  }
  
  /**
   * 显示遮罩层 - 阶段1：语音采集
   */
  static showCollecting(): void {
    SpeechRecognitionMaskManager.isMaskVisible = true
    // 强制重置为collecting阶段，无论之前是什么状态
    SpeechRecognitionMaskManager.currentPhase = 'collecting'
    SpeechRecognitionMaskManager.currentStatus = 'normal'
    SpeechRecognitionMaskManager.errorMessage = ''
  }
  
  /**
   * 切换到阶段2：识别中
   */
  static switchToRecognizing(): void {
    if (SpeechRecognitionMaskManager.isMaskVisible) {
      SpeechRecognitionMaskManager.currentPhase = 'recognizing'
    }
  }
  
  /**
   * 切换到阶段3：识别完成待发送
   */
  static switchToReadyToSend(): void {
    if (SpeechRecognitionMaskManager.isMaskVisible) {
      SpeechRecognitionMaskManager.currentPhase = 'ready_to_send'
    }
  }
  
  /**
   * 切换到阶段3：发送中
   */
  static switchToSending(): void {
    if (SpeechRecognitionMaskManager.isMaskVisible) {
      SpeechRecognitionMaskManager.currentPhase = 'sending'
    }
  }
  
  /**
   * 切换到发送成功
   */
  static switchToSuccess(): void {
    if (SpeechRecognitionMaskManager.isMaskVisible) {
      SpeechRecognitionMaskManager.currentPhase = 'success'
    }
  }
  
  /**
   * 显示异常状态
   * @param errorType 异常类型：interrupted/failed/timeout/send_failed/send_timeout/send_interrupted
   * @param customMessage 自定义错误信息（可选）
   */
  static showError(errorType: 'interrupted' | 'failed' | 'timeout' | 'send_failed' | 'send_timeout' | 'send_interrupted', customMessage?: string): void {
    SpeechRecognitionMaskManager.isMaskVisible = true
    SpeechRecognitionMaskManager.currentStatus = errorType
    SpeechRecognitionMaskManager.errorMessage = customMessage || ''
  }
  
  /**
   * 隐藏遮罩层
   */
  static hideMask(): void {
    SpeechRecognitionMaskManager.isMaskVisible = false
    SpeechRecognitionMaskManager.currentPhase = 'recognizing'
    SpeechRecognitionMaskManager.currentStatus = 'normal'
    SpeechRecognitionMaskManager.errorMessage = ''
  }
  
  /**
   * 获取当前状态文字
   */
  static getStatusText(): string {
    // 如果是异常状态，返回异常文案
    if (SpeechRecognitionMaskManager.currentStatus !== 'normal') {
      if (SpeechRecognitionMaskManager.errorMessage) {
        return SpeechRecognitionMaskManager.errorMessage
      }
      return SpeechRecognitionMaskManager.errorTextMap[SpeechRecognitionMaskManager.currentStatus] || '发生错误，请重试'
    }
    
    // 正常状态，返回阶段文案
    return SpeechRecognitionMaskManager.phaseTextMap[SpeechRecognitionMaskManager.currentPhase] || '正在识别，请稍候...'
  }
  
  /**
   * 检查遮罩层是否可见
   */
  static isVisible(): boolean {
    return SpeechRecognitionMaskManager.isMaskVisible
  }
  
  /**
   * 获取当前阶段
   */
  static getCurrentPhase(): 'collecting' | 'recognizing' | 'ready_to_send' | 'sending' | 'success' {
    return SpeechRecognitionMaskManager.currentPhase
  }
  
  /**
   * 获取当前状态
   */
  static getCurrentStatus(): 'normal' | 'interrupted' | 'failed' | 'timeout' | 'send_failed' | 'send_timeout' | 'send_interrupted' {
    return SpeechRecognitionMaskManager.currentStatus
  }
  
  /**
   * 判断是否为异常状态
   */
  static isErrorState(): boolean {
    return SpeechRecognitionMaskManager.currentStatus !== 'normal'
  }
  
  /**
   * 重置所有状态（应用重启时调用）
   */
  static reset(): void {
    SpeechRecognitionMaskManager.isMaskVisible = false
    SpeechRecognitionMaskManager.currentPhase = 'collecting'
    SpeechRecognitionMaskManager.currentStatus = 'normal'
    SpeechRecognitionMaskManager.errorMessage = ''
  }
}