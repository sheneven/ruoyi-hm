import { CommonConstants, LiveConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'

@Component
export struct CommentInput {
  @Builder
  shopCarBuilder() {
  };

  @BuilderParam shopCarButton: () => void = this.shopCarBuilder;

  build() {
    Row() {
      TextInput({ placeholder: $r('app.string.comment_placeholder') })
        .layoutWeight(1)
        .backgroundColor($r('app.color.comment_background_color'))
        .placeholderColor(Color.White)
        .fontSize($r('app.float.comment_font_size'))
        .enableKeyboardOnFocus(false)
        .margin({
          right: $r('app.float.comment_icon_margin_right_sm_md')
        })

      Image($r('app.media.icon_share'))
        .width(ResourceUtil.getCommonImgSize()[0])
        .height(ResourceUtil.getCommonImgSize()[0])
        .margin({
          right: $r('app.float.comment_icon_margin_right_sm_md')
        })

      Image($r('app.media.icon_like'))
        .width(ResourceUtil.getCommonImgSize()[0])
        .height(ResourceUtil.getCommonImgSize()[0])
        .margin({
          right: $r('app.float.comment_icon_margin_right_sm_md')
        })

      this.shopCarButton()
    }
    .width(CommonConstants.FULL_PERCENT)
    .height($r('app.float.comment_height'))
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: $r('app.float.page_col_padding_sm')
    })
    .margin({
      top: $r('app.float.comment_margin_top'),
      bottom: LiveConstants.EIGHT + CommonConstants.BOTTOM_RECT_HEIGHT
    })
  }
}