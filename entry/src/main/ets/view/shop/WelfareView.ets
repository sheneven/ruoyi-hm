import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants'
import { BreakpointType } from '../../common/utils/BreakpointType'
import { ResourceUtil } from '../../common/utils/ResourceUtil'
import { HomeConstants } from '../../common/constants/ShopCommonConstants';
import { Log as Logger } from '../../common/utils/log'
import { IconInfo, IconInfoViewModel } from '../../viewmodel/IconInfoViewModel';
import { HomeButton } from './CommonView';

@Component
export struct WelfareView {
  private welfareList: IconInfo[] = new IconInfoViewModel().getWelfareList();

  build() {
    Column() {
      Row() {
        Text(HomeConstants.HOME_TITLES[0])
          .fontSize($r('app.float.title_font'))
          .lineHeight($r('app.float.title_line'))
          .fontWeight(CommonConstants.FONT_WEIGHT_500)

        Blank()

        HomeButton({ buttonText: HomeConstants.BUTTON_TEXTS[0] })
      }
      .justifyContent(FlexAlign.Start)
      .height($r('app.float.title_height'))
      .width(CommonConstants.FULL_PERCENT)

      Row() {
        ForEach(this.getCurrentWelfareList(), (item: IconInfo) => {
          Column() {
            Image(item.getIcon())
              .width($r('app.float.welfare_image_size_sm'))
              .height($r('app.float.welfare_image_size_sm'))
            Text(HomeConstants.TIP_TEXTS[0])
              .fontSize($r('app.float.welfare_tip_font'))
              .fontWeight(FontWeight.Normal)
              .lineHeight($r('app.float.welfare_tip_line'))
              .width($r('app.float.welfare_tip_width'))
              .borderRadius(ResourceUtil.getCommonBorderRadius()[5])
              .backgroundColor($r('app.color.welfare_tip_background'))
              .textAlign(TextAlign.Center)
            Text(item.getInfo())
              .fontSize($r('app.float.welfare_info_font'))
              .lineHeight($r('app.float.welfare_info_line'))
              .fontWeight(CommonConstants.FONT_WEIGHT_500)
              .margin({ top: $r('app.float.welfare_info_margin') })
          }
          .height(CommonConstants.FULL_PERCENT)
          .justifyContent(FlexAlign.Start)
          .backgroundColor(Color.White)
        }, (item: IconInfo, index: number) => index + JSON.stringify(item))
      }
      .height($r('app.float.welfare_row_height_sm'))
      .width(CommonConstants.FULL_PERCENT)
      .borderRadius(ResourceUtil.getCommonBorderRadius()[6])
      .backgroundColor(Color.White)
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({
        left: $r('app.float.welfare_row_padding_sm'),
        right: $r('app.float.welfare_row_padding_sm')
      })
    }
    .height($r('app.float.welfare_col_height_sm'))
    .width(CommonConstants.FULL_PERCENT)
    .padding({
      left: $r('app.float.welfare_col_padding'),
      right: $r('app.float.welfare_col_padding')
    })
    .borderRadius(ResourceUtil.getCommonBorderRadius()[6])
    .linearGradient({
      direction: GradientDirection.Right,
      repeating: false,
      colors: [[HomeConstants.GRADIENT_COLORS[0], 0.0], [HomeConstants.GRADIENT_COLORS[1], 1.0]]
    })
  }

  getCurrentWelfareList(): IconInfo[] {
    return this.welfareList.slice(0, 3);
  }
}