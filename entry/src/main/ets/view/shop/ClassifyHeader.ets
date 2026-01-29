import { deviceInfo } from '@kit.BasicServicesKit';
import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { ClassifyConstants } from '../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../common/utils/ResourceUtil'

@Component
export struct ClassifyHeader {
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    Row() {
      Row() {
        Stack({ alignContent: Alignment.Start }) {
          TextInput({ placeholder: ClassifyConstants.INPUT_PROMPT_STRING })
            .placeholderFont({
              size: $r('app.float.classify_header_input_font_size'),
              weight: FontWeight.Normal
            })
            .placeholderColor($r('app.color.classify_header_input_placeholder'))
            .backgroundColor($r('app.color.classify_header_input_background'))
            .width(CommonConstants.FULL_PERCENT)
            .height($r('app.float.classify_header_input_height'))
            .fontSize($r('app.float.classify_header_input_font_size'))
            .padding({
              left: $r('app.float.classify_header_input_padding_left'),
              right: $r('app.float.classify_header_input_padding_right')
            })
          Image($r('app.media.ic_public_search'))
            .width($r('app.float.classify_header_input_search_size'))
            .height($r('app.float.classify_header_input_search_size'))
            .margin({ left: $r('app.float.classify_header_input_search_margin') })
        }
        .layoutWeight(1)

        Image($r('app.media.ic_public_comments'))
          .width(ResourceUtil.getCommonImgSize()[0])
          .height(ResourceUtil.getCommonImgSize()[0])
          .margin({
            left: $r('app.float.classify_header_image_margin_sm')
          })
      }
      .width(CommonConstants.FULL_PERCENT)
      .padding({
        left: $r('app.float.classify_header_padding_left_sm'),
        right: $r('app.float.classify_header_padding_right_sm')
      })
    }
    .padding({ top: deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[0] ? 0 : this.topRectHeight })
    .height(deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[0] ? CommonConstants.TAB_BAR_HEIGHT :
      CommonConstants.TAB_BAR_HEIGHT + this.topRectHeight)
    .width(CommonConstants.FULL_PERCENT)
    .justifyContent(FlexAlign.Center)
  }
}