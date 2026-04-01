import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { window } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { deviceInfo } from '@kit.BasicServicesKit';
import { CommonConstants } from '../common/constants/CommonConstants';
import { WindowUtil } from '../common/utils/WindowUtil'
import { SpeechRecognitionMaskManager } from '../view/SpeechRecognitionMask'

/**
 * Lift cycle management of Ability.
 */
export default class EntryAbility extends UIAbility {
  private windowObj?: window.Window;
  private windowUtil?: WindowUtil;
  private onWindowSizeChange: (windowSize: window.Size) => void = (windowSize: window.Size) => {
    this.windowUtil?.updateBreakpoint(windowSize.width);
    AppStorage.setOrCreate('windowWidth', windowSize.width);
  };
  private onWindowStatusChange: (windowStatusType: window.WindowStatusType) => void =
    (windowStatusType: window.WindowStatusType) => {
      this.windowUtil?.updateWindowStatusType(windowStatusType);
    };

  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    this.windowUtil = WindowUtil.getInstance();
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onCreate');
    
    // 应用启动时重置所有遮罩层状态（包括冷启动、热重启）
    // 确保遮罩层默认为隐藏状态，无任何残留展示
    // 视觉动效恢复至初始未触发状态
    // 识别相关状态变量全部重置为默认值
    SpeechRecognitionMaskManager.reset()
    hilog.info(0x0000, 'testTag', '%{public}s', 'SpeechRecognitionMaskManager reset on app start');
  }

  onDestroy(): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  async onWindowStageCreate(windowStage: window.WindowStage): Promise<void> {
    // Main window is created, set main page for this ability
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    windowStage.getMainWindow().then((data: window.Window) => {
      this.windowObj = data;
      this.windowUtil?.updateBreakpoint(this.windowObj.getWindowProperties().windowRect.width);
      AppStorage.setOrCreate('windowWidth', this.windowObj.getWindowProperties().windowRect.width);
      this.windowObj.on('windowSizeChange', this.onWindowSizeChange);
      this.windowObj.on('windowStatusChange', this.onWindowStatusChange);
    })

    if (this.windowUtil !== undefined) {
      this.windowUtil.setWindowStage(windowStage);
      await this.windowUtil.setMainWindow();
      if (deviceInfo.deviceType !== CommonConstants.DEVICE_TYPES[0]) {
        this.windowUtil.setFullScreen();
      }
      this.windowUtil.setAvoidRectHeight();
    }
    windowStage.loadContent('pages/HomePage', (err, data) => {
      if (err.code) {
        hilog.error(0x0000, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err) ?? '');
        return;
      }
      hilog.info(0x0000, 'testTag', 'Succeeded in loading the content. Data: %{public}s', JSON.stringify(data) ?? '');
    });
  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onBackground');
  }
}