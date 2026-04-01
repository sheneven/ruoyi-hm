import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { DetailConstants } from '../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../common/utils/ResourceUtil'

@Component
export struct CustomerServiceView {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;

  build() {
    Column() {
      Row() {
        NormalImage({ imageResource: $r('app.media.ic_public_back') })
          .margin({ right: $r('app.float.top_icon_right_margin') })
          .onClick(() => {
            this.pageInfos.pop();
          })
          .visibility(Visibility.Visible)
        NormalImage({ imageResource: $r('app.media.shop_logo') })
          .margin({ right: $r('app.float.top_icon_right_margin') })
        Text(DetailConstants.CUSTOMER_SERVICE_CONTENTS[0])
          .fontSize($r('app.float.customer_service_font'))
          .lineHeight($r('app.float.customer_service_line_height'))
          .fontWeight(CommonConstants.FONT_WEIGHT_500)
        Blank()
        NormalImage({ imageResource: $r('app.media.ic_public_more') })
          .margin({ right: $r('app.float.more_icon_margin_sm') })
        NormalImage({ imageResource: $r('app.media.ic_public_close') })
          .onClick(() => {
            this.pageInfos.pop();
          })
          .visibility(Visibility.None)
      }
      .height($r('app.float.service_shop_row_height'))
      .width(CommonConstants.FULL_PERCENT)
      .padding({
        left: $r('app.float.page_col_padding_sm'),
        right: $r('app.float.page_col_padding_sm')
      })
      .margin({ top: this.topRectHeight })

      Divider()
        .strokeWidth(1)
        .color(ResourceUtil.getCommonDividerColor())

      Scroll() {
        Column() {
          Row() {
            Image($r('app.media.shop_product'))
              .height(CommonConstants.FULL_PERCENT)
              .aspectRatio(1)

            Column() {
              Text(DetailConstants.CUSTOMER_SERVICE_CONTENTS[4])
                .fontSize($r('app.float.service_card_font_3'))
                .lineHeight($r('app.float.service_card_line_3'))
                .fontWeight(FontWeight.Normal)
                .width(CommonConstants.FULL_PERCENT)
                .maxLines(CommonConstants.TWO)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .margin({
                  bottom: $r('app.float.service_card_margin_3')
                })

              Row() {
                Text(DetailConstants.CUSTOMER_SERVICE_CONTENTS[1])
                  .fontSize($r('app.float.service_card_font_1'))
                  .lineHeight(CommonConstants.FULL_PERCENT)
                  .fontWeight(CommonConstants.FONT_WEIGHT_500)
                  .fontColor($r('app.color.service_font_color'))
                  .margin({ right: $r('app.float.service_card_margin') })
                  .displayPriority(2)
                Text(DetailConstants.CUSTOMER_SERVICE_CONTENTS[2])
                  .fontSize($r('app.float.service_card_font_2'))
                  .lineHeight($r('app.float.service_card_line_2'))
                  .fontWeight(FontWeight.Normal)
                  .fontColor($r('app.color.service_card_font'))
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
                  .decoration({
                    type: TextDecorationType.LineThrough,
                    color: $r('app.color.service_card_font')
                  })
                  .displayPriority(1)
                  .visibility(Visibility.None)
                Blank()
                  .displayPriority(3)
                Button(DetailConstants.CUSTOMER_SERVICE_CONTENTS[3])
                  .width($r('app.float.service_button_width'))
                  .height(CommonConstants.FULL_PERCENT)
                  .fontSize($r('app.float.service_button_font'))
                  .fontWeight(CommonConstants.FONT_WEIGHT_500)
                  .borderRadius(ResourceUtil.getCommonBorderRadius()[5])
                  .backgroundColor($r('app.color.service_font_color'))
                  .displayPriority(3)
              }
              .width(CommonConstants.FULL_PERCENT)
              .height($r('app.float.service_card_price_height'))
            }
            .layoutWeight(1)
            .height(CommonConstants.FULL_PERCENT)
            .padding({
              top: $r('app.float.service_card_padding_top'),
              bottom: $r('app.float.service_card_padding_bottom'),
              left: 0,
              right: $r('app.float.service_card_padding_right')
            })
          }
          .height($r('app.float.service_card_height'))
          .width((CommonConstants.FULL_PERCENT))
          .borderRadius(ResourceUtil.getCommonBorderRadius()[4])
          .backgroundColor(Color.White)

          MessageView({
            messageContent: DetailConstants.CUSTOMER_SERVICE_CONTENTS[5],
            isReceiving: false,
            isSameSender: false
          })
          MessageView({
            messageContent: DetailConstants.CUSTOMER_SERVICE_CONTENTS[6],
            isReceiving: true,
            isSameSender: false
          })
          MessageView({
            messageContent: DetailConstants.CUSTOMER_SERVICE_CONTENTS[7],
            isReceiving: true,
            isSameSender: true
          })
        }
        .width(CommonConstants.FULL_PERCENT)
        .padding({
          top: $r('app.float.service_padding_top_sm'),
          bottom: $r('app.float.service_padding_top_sm'),
          left: $r('app.float.service_padding_top_sm'),
          right: $r('app.float.service_padding_top_sm')
        })
      }
      .scrollBar(BarState.Off)
      .align(Alignment.Top)
      .layoutWeight(1)
      .width(CommonConstants.FULL_PERCENT)

      Divider()
        .strokeWidth(1)
        .color(ResourceUtil.getCommonDividerColor())

      Row() {
        NormalImage({ imageResource: $r('app.media.ic_public_voice') })
          .margin({
            right: $r('app.float.service_util_right_margin_sm')
          })
        TextInput()
          .height($r('app.float.text_input_height'))
          .layoutWeight(1)
          .margin({
            right: $r('app.float.service_util_right_margin_sm')
          })
        NormalImage({ imageResource: $r('app.media.ic_public_emoji') })
          .margin({
            right: $r('app.float.service_util_right_margin_sm')
          })
        NormalImage({ imageResource: $r('app.media.ic_public_add') })
      }
      .height(CommonConstants.TAB_BAR_HEIGHT + CommonConstants.BOTTOM_RECT_HEIGHT)
      .width(CommonConstants.FULL_PERCENT)
      .padding({
        left: $r('app.float.page_col_padding_sm'),
        right: $r('app.float.page_col_padding_sm'),
        bottom: CommonConstants.BOTTOM_RECT_HEIGHT
      })
    }
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
  }
}

@Component
struct NormalImage {
  imageResource: Resource = $r('app.media.ic_public_back');

  build() {
    Image(this.imageResource)
      .width(ResourceUtil.getCommonImgSize()[0])
      .height(ResourceUtil.getCommonImgSize()[0])
  }
}

@Component
struct MessageView {
  messageContent: string = '';
  isReceiving: boolean = false;
  isSameSender: boolean = false;

  build() {
    Flex({
      direction: this.isReceiving ? FlexDirection.Row : FlexDirection.RowReverse,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Start
    }) {
      Image(this.isReceiving ? $r('app.media.shop_logo') : $r('app.media.user_profile'))
        .width(ResourceUtil.getCommonImgSize()[2])
        .height(ResourceUtil.getCommonImgSize()[2])
        .objectFit(ImageFit.Contain)
        .visibility(this.isSameSender ? Visibility.None : Visibility.Visible)
        .margin({
          left: !this.isReceiving ? $r('app.float.message_image_margin') : 0,
          right: this.isReceiving ? $r('app.float.message_image_margin') : 0
        })
      Row() {
        Text(this.messageContent)
          .fontSize($r('app.float.message_content_font'))
          .lineHeight($r('app.float.message_content_line'))
          .fontWeight(FontWeight.Normal)
      }
      .borderRadius(ResourceUtil.getCommonBorderRadius()[3])
      .padding({
        top: $r('app.float.message_padding_top_bottom'),
        bottom: $r('app.float.message_padding_top_bottom'),
        left: $r('app.float.message_padding_left_right'),
        right: $r('app.float.message_padding_left_right')
      })
      .backgroundColor(this.isReceiving ? Color.White : $r('app.color.message_user_background'))
    }
    .margin({ top: this.isSameSender ? $r('app.float.message_flex_margin_same') : $r('app.float.message_flex_margin') })
    .width(CommonConstants.FULL_PERCENT)
    .padding({
      left: !this.isReceiving ? $r('app.float.message_flex_padding') : (this.isSameSender ?
      $r('app.float.message_flex_padding') : 0),
      right: this.isReceiving ? $r('app.float.message_flex_padding') : (this.isSameSender ?
      $r('app.float.message_flex_padding') : 0)
    })
  }
}