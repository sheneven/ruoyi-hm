import { CommonConstants, DetailConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { RightArrow } from '../CommonView';

@Component
export struct ProductDiscount {
  build() {
    Column() {
      Text(DetailConstants.PRODUCT_DISCOUNT_NAMES[0])
        .fontSize($r('app.float.discount_text_font_1'))
        .lineHeight($r('app.float.discount_text_line'))
        .fontWeight(CommonConstants.FONT_WEIGHT_500)
        .margin({ bottom: $r('app.float.discount_text_margin_1') })
      Text(DetailConstants.PRODUCT_DISCOUNT_NAMES[1])
        .fontSize($r('app.float.discount_text_font_2'))
        .fontColor($r('app.color.products_info_text'))
        .lineHeight($r('app.float.discount_text_line'))
        .fontWeight(FontWeight.Normal)
        .margin({ bottom: $r('app.float.discount_text_margin_2') })
      Row() {
        Text(DetailConstants.PRODUCT_DISCOUNT_NAMES[2])
          .fontSize($r('app.float.discount_text_font_2'))
          .fontColor($r('app.color.products_info_text'))
          .fontWeight(FontWeight.Normal)
          .margin({ right: $r('app.float.discount_text_margin_3') })
        Text(DetailConstants.PRODUCT_DISCOUNT_NAMES[3])
          .layoutWeight(1)
          .fontSize($r('app.float.discount_text_font_2'))
          .fontWeight(FontWeight.Normal)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Blank()
        RightArrow()
      }
      .padding({
        left: $r('app.float.discount_row_padding'),
        right: $r('app.float.discount_row_padding')
      })
      .borderRadius(ResourceUtil.getCommonBorderRadius()[5])
      .backgroundColor($r('app.color.products_info_background_1'))
      .width(CommonConstants.FULL_PERCENT)
    }
    .alignItems(HorizontalAlign.Start)
    .backgroundColor(Color.White)
    .width(CommonConstants.FULL_PERCENT)
    .borderRadius(ResourceUtil.getCommonBorderRadius()[6])
    .padding($r('app.float.discount_col_padding'))
    .margin({
      bottom: $r('app.float.discount_col_margin_sm')
    })
  }
}