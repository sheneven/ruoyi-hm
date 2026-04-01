import { CommonConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { ShoppingBagConstants } from '../../../common/constants/ShopCommonConstants';

@Component
export struct ShoppingCardFoot {
  isMoreDetail: boolean = false;

  build() {
    Row() {
      Row() {
        Checkbox()
          .selectedColor($r('app.color.classify_indicator_selected_color'))
          .width($r('app.float.check_box_size'))
          .height($r('app.float.check_box_size'))
          .margin({
            right: $r('app.float.shop_card_check_margin'),
            left: 0
          })
          .border({
            color: ResourceUtil.getCommonBorderColor()[2]
          })
          .shape(CheckBoxShape.ROUNDED_SQUARE)
        Text(ShoppingBagConstants.SHOPPING_CARD_FOOT_TITLES[0])
          .fontSize($r('app.float.shop_card_font_1'))
          .lineHeight($r('app.float.shop_card_line_1'))
          .fontWeight(FontWeight.Normal)
      }
      .height(CommonConstants.FULL_PERCENT)
      .justifyContent(FlexAlign.Start)

      Blank()

      Row() {
        Column() {
          Row() {
            Text(ShoppingBagConstants.SHOPPING_CARD_FOOT_TITLES[1])
              .fontSize($r('app.float.shop_card_font_1'))
              .lineHeight($r('app.float.shop_card_line_1'))
            Text(ShoppingBagConstants.SHOPPING_CARD_FOOT_TITLES[2])
              .fontSize($r('app.float.shop_card_font_1'))
              .lineHeight($r('app.float.shop_card_line_2'))
              .fontColor($r('app.color.shop_card_font_color'))
            Text(ShoppingBagConstants.SHOPPING_CARD_FOOT_TITLES[3])
              .fontSize($r('app.float.shop_card_font_2'))
              .lineHeight($r('app.float.shop_card_line_3'))
              .fontColor($r('app.color.shop_card_font_color'))
          }

          Row() {
            Text(ShoppingBagConstants.SHOPPING_CARD_FOOT_TITLES[4])
              .fontSize($r('app.float.shop_card_font_3'))
              .lineHeight($r('app.float.shop_card_line_4'))
              .fontWeight(FontWeight.Normal)
              .opacity(CommonConstants.TEXT_OPACITY[2])
              .margin({
                right: $r('app.float.arrow_up_margin')
              })
            Image($r('app.media.ic_public_arrow_up'))
              .width($r('app.float.arrow_up_width'))
              .height($r('app.float.arrow_up_height'))
              .opacity(CommonConstants.TEXT_OPACITY[1])
          }
        }

        Button(ShoppingBagConstants.SHOPPING_CARD_FOOT_TITLES[5], { type: ButtonType.Capsule, stateEffect: true })
          .labelStyle({
            font: {
              size: $r('app.float.shop_card_font_2')
            }
          })
          .backgroundColor($r('app.color.shop_card_foot_button'))
          .height($r('app.float.foot_button_height'))
          .width($r('app.float.foot_button_width'))
          .margin({
            left: $r('app.float.foot_button_margin')
          })
      }
      .height(CommonConstants.FULL_PERCENT)
      .alignItems(VerticalAlign.Center)
    }
    .justifyContent(FlexAlign.Start)
    .width(CommonConstants.FULL_PERCENT)
    .height($r('app.float.foot_height'))
    .padding({
      left: this.isMoreDetail ? $r('app.float.foot_padding_more') : 0,
      right: this.isMoreDetail ? $r('app.float.foot_padding_more') : 0
    })
  }
}