import { CommonConstants, DetailConstants } from '../../../common/constants/ShopCommonConstants';
import { PipWindowUtil } from '../../../common/utils/PipWindowUtil'
import { ResourceUtil } from '../../../common/utils/ResourceUtil'

@Component
export struct LiverHeader {
  @Consume('pageInfos') pageInfos: NavPathStack;

  @Builder
  liveCloseBuilder() {
  };

  @BuilderParam liveCloseButton: () => void = this.liveCloseBuilder;
  private pipWindowUtil: PipWindowUtil | undefined = PipWindowUtil.getPipWindowUtil();

  build() {
    Row() {
      Row() {
        Image($r('app.media.live_vmall'))
          .width($r('app.float.live_store_map_size'))
          .aspectRatio(1)
          .margin({ right: $r('app.float.live_store_map_margin') })
        Column() {
          Text($r('app.string.store_name'))
            .fontSize($r('app.float.store_name_font_size'))
            .fontColor(Color.White)
          Text($r('app.string.number_of_viewers'))
            .fontSize($r('app.float.number_of_viewers_font_size'))
            .fontColor(Color.White)
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ right: $r('app.float.store_margin_right') })
      }
      .height($r('app.float.store_height'))
      .backgroundColor($r('app.color.store_background_color'))
      .border({ radius: $r('app.float.store_border_radius') })

      Image($r('app.media.icon_close_3'))
        .width(ResourceUtil.getCommonImgSize()[0])
        .height(ResourceUtil.getCommonImgSize()[0])
        .onClick(() => {
          if (this.pipWindowUtil === undefined) {
            return;
          }
          this.pipWindowUtil.startPip(DetailConstants.NAVIGATION_ID, this.pipWindowUtil.getXComponentController(),
            getContext(this), this.pageInfos);
        })
    }
    .width(CommonConstants.FULL_PERCENT)
    .height($r('app.float.store_height'))
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: $r('app.float.page_col_padding_sm'),
    })
    .margin({ top: $r('app.float.store_margin_top') })
    .justifyContent(FlexAlign.SpaceBetween)
  }
}