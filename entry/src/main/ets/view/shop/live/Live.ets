import { deviceInfo } from '@kit.BasicServicesKit';
import { CommonConstants, LiveConstants } from '../../../common/constants/ShopCommonConstants';
import { CommentInput } from '../product/CommentInput';
import { LiveMaskLayer } from './LiveMaskLayer';
import { LiverHeader } from './LiverHeader';
import { AvPlayerUtil } from '../../../common/utils/AvPlayerUtil'
import { PipWindowUtil } from '../../../common/utils/PipWindowUtil'

@Component
export struct Live {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @Link detailType: string;
  @Link isMoreDetail: boolean;

  @Builder
  shopCarBuilder() {
  };

  @Builder
  liveCloseBuilder() {
  };

  @BuilderParam shopCarButton: () => void = this.shopCarBuilder;
  @Consume('pageInfos') pageInfos: NavPathStack;
  private pipWindowUtil: PipWindowUtil | undefined = PipWindowUtil.getPipWindowUtil();
  private surfaceId: string = '';
  private avPlayerUtil: AvPlayerUtil | undefined = AvPlayerUtil.getAvPlayerUtil();

  aboutToDisappear(): void {
    if (this.avPlayerUtil === undefined) {
      return;
    }
    this.avPlayerUtil.release();
  }

  build() {
    Column() {
      Stack({ alignContent: Alignment.Start }) {
        Column() {
          XComponent({
            id: LiveConstants.X_COMPONENT_PARAMS[0],
            type: LiveConstants.X_COMPONENT_PARAMS[1],
            controller: this.pipWindowUtil?.getXComponentController()
          })
            .onLoad(() => {
              if (this.pipWindowUtil === undefined) {
                return;
              }
              this.surfaceId = this.pipWindowUtil.getXComponentController().getXComponentSurfaceId();
              if (this.avPlayerUtil === undefined) {
                return;
              }
              this.avPlayerUtil.createAvPlayer(this.surfaceId);
            })
            .width($r('app.float.live_video_width_sm'))
            .aspectRatio(LiveConstants.X_COMPONENT_ASPECT_RATIO)
        }
        .width(CommonConstants.FULL_PERCENT)
        .height(CommonConstants.FULL_PERCENT)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)

        Column() {
          LiverHeader()
          LiveMaskLayer({
            detailType: this.detailType,
            isMoreDetail: this.isMoreDetail
          })
        }
        .height(CommonConstants.FULL_PERCENT)
        .width(CommonConstants.FULL_PERCENT)
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .layoutWeight(1)
      .width(CommonConstants.FULL_PERCENT)
      .onClick(() => {
        if (this.avPlayerUtil === undefined) {
          return;
        }
        this.avPlayerUtil.playerStateControl();
      })

      CommentInput({
        shopCarButton: (): void => {
          this.shopCarButton()
        }
      })
    }
    .backgroundColor(Color.Black)
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
    .padding({ top: deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[0] ? 0 : this.topRectHeight })
  }
}