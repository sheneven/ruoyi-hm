import { BusinessError } from '@kit.BasicServicesKit';
import { AbilityConstant, common, StartOptions, Want } from '@kit.AbilityKit';
import { CommonConstants, DetailConstants, ClassifyConstants, } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { PipWindowUtil } from '../../../common/utils/PipWindowUtil'
import { Log as Logger } from '../../../common/utils/log'
import { ProductPrice } from './ProductPrice';
import { ProductDiscount } from './ProductDiscount';
import { ProductConfig, UserComments } from './ProductConfig';

@Component
export struct ProductPicture {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @StorageLink('isSplitMode') isSplitMode: boolean = false;
  @State currentSwiperIndex: number = 0;
  @Link isMoreLiveDetail: boolean;
  @Consume('pageInfos') pageInfos: NavPathStack;
  private pipWindowUtil: PipWindowUtil | undefined = PipWindowUtil.getPipWindowUtil();
  private abilityName: string = (getContext(this) as common.UIAbilityContext).abilityInfo.name;

  @Builder
  PictureIndicator(text: string) {
    Text(text)
      .fontSize($r('app.float.picture_indicator_font'))
      .fontWeight(FontWeight.Normal)
      .margin({ right: $r('app.float.picture_indicator_margin') })
  }

  build() {
    Column() {
      Stack({
        alignContent: Alignment.End
      }) {
        Swiper() {
          ForEach(DetailConstants.PRODUCT_DETAIL_RESOURCES, (item: Resource) => {
            Image(item)
              .width(CommonConstants.FULL_PERCENT)
          }, (item: Resource, index: number) => index + JSON.stringify(item))
        }
        .align(Alignment.Center)
        .indicator(false)
        .displayCount(1)
        .nextMargin(0)
        .prevMargin(0)
        .height(CommonConstants.FULL_PERCENT)
        .width(CommonConstants.FULL_PERCENT)
        .onChange((index: number) => {
          this.currentSwiperIndex = index;
        })

        Row() {
          Image($r('app.media.ic_back'))
            .height(ResourceUtil.getCommonImgSize()[1])
            .width(ResourceUtil.getCommonImgSize()[1])
            .margin({ right: $r('app.float.picture_icon_margin') })
            .onClick(() => {
              if (this.isMoreLiveDetail) {
                this.isMoreLiveDetail = false;
              } else {
                this.pageInfos.pop();
              }
            })
          Image($r('app.media.ic_zoom_out'))
            .height(ResourceUtil.getCommonImgSize()[1])
            .width(ResourceUtil.getCommonImgSize()[1])
            .visibility(Visibility.None)
          Blank()
          Image(this.isSplitMode ? $r('app.media.icon_split') : $r('app.media.ic_mate_pad_2'))
            .height(ResourceUtil.getCommonImgSize()[1])
            .width(ResourceUtil.getCommonImgSize()[1])
            .margin({
              right: $r('app.float.picture_icon_margin_sm')
            })
            .onClick(() => {
              if (!this.isSplitMode) {
                let want: Want = {
                  bundleName: 'com.huawei.multishoppingpricecomparison',
                  abilityName: 'SecondAbility'
                };
                let option: StartOptions = { windowMode: AbilityConstant.WindowMode.WINDOW_MODE_SPLIT_PRIMARY };
                (getContext(this) as common.UIAbilityContext).startAbility(want, option);
              } else {
                (getContext(this) as common.UIAbilityContext).terminateSelf();
              }
            })
            .visibility(Visibility.None)
          Image($r('app.media.ic_more'))
            .height(ResourceUtil.getCommonImgSize()[1])
            .width(ResourceUtil.getCommonImgSize()[1])
            .visibility(Visibility.Visible)
        }
        .width(CommonConstants.FULL_PERCENT)
        .position({ x: 0, y: DetailConstants.LIVE_ROW_Y_POSITION })
        .padding({
          left: $r('app.float.page_col_padding_sm'),
          right: $r('app.float.page_col_padding_sm')
        })

        Column() {
          Image($r('app.media.ic_public_living'))
            .width(ResourceUtil.getCommonImgSize()[0])
            .height(ResourceUtil.getCommonImgSize()[0])
            .borderRadius(ResourceUtil.getCommonBorderRadius()[4])
          Text(DetailConstants.LIVING)
            .fontSize($r('app.float.picture_live_font'))
            .lineHeight($r('app.float.picture_live_line'))
            .fontWeight(FontWeight.Normal)
        }
        .onClick(() => {
          if (this.isMoreLiveDetail) {
            return;
          }
          if (this.pipWindowUtil === undefined) {
            return;
          }
          if (this.pipWindowUtil.getIsShowingPip()) {
            this.pipWindowUtil.stopPip().then(() => {
              this.pageInfos.pushPath({ name: ClassifyConstants.PAGE_INFO_LIST[0] });
            }).catch((err: BusinessError) => {
              Logger.error(`Failed to stop pip. Cause: ${err.code}, message: ${err.message}`);
            });
          } else {
            this.pageInfos.pushPath({ name: ClassifyConstants.PAGE_INFO_LIST[0] });
          }
        })
        .margin({
          top: 0,
          right: $r('app.float.page_col_padding_sm')
        })
        .borderWidth(1)
        .borderRadius(ResourceUtil.getCommonBorderRadius()[3])
        .borderColor($r('app.color.living_border_color'))
        .backgroundColor($r('app.color.living_background'))
        .justifyContent(FlexAlign.SpaceEvenly)
        .height($r('app.float.picture_live_col_height'))
        .width($r('app.float.picture_live_col_width'))
        .visibility(this.abilityName === 'SecondAbility' ? Visibility.None : Visibility.Visible)
      }
      .width(CommonConstants.FULL_PERCENT)
      //.layoutWeight(-1)
      .aspectRatio(DetailConstants.LIVE_STACK_ASPECT_RATIO[0])

      Row() {
        Column() {
          Text(JSON.stringify(this.currentSwiperIndex + 1) + DetailConstants.PICTURE_INDICATOR[0])
            .fontSize($r('app.float.picture_number_font'))
            .fontWeight(FontWeight.Normal)
            .fontColor(Color.White)
        }
        .width($r('app.float.picture_number_row_width'))
        .height($r('app.float.picture_number_row_height'))
        .backgroundColor($r('app.color.swiper_indicator_background'))
        .borderRadius(ResourceUtil.getCommonBorderRadius()[3])
        .justifyContent(FlexAlign.Center)
      }
      .width(CommonConstants.FULL_PERCENT)
      .justifyContent(FlexAlign.End)
      .padding({ right: $r('app.float.page_col_padding_sm') })

      Row() {
        this.PictureIndicator(DetailConstants.PICTURE_INDICATOR[1])
        Image(ResourceUtil.getArrowRight())
          .width($r('app.float.picture_arrow_width'))
          .height($r('app.float.picture_arrow_height'))
          .margin({ right: $r('app.float.picture_arrow_margin') })
        this.PictureIndicator(DetailConstants.PICTURE_INDICATOR[2])
        Image(ResourceUtil.getArrowRight())
          .width($r('app.float.picture_arrow_width'))
          .height($r('app.float.picture_arrow_height'))
      }
      .padding({
        left: $r('app.float.picture_indicator_row_padding_left'),
        right: $r('app.float.picture_indicator_row_padding_right')
      })
      .backgroundColor($r('app.color.products_compare'))
      .width($r('app.float.picture_indicator_row_width'))
      .height($r('app.float.picture_indicator_row_height'))
      .borderRadius(ResourceUtil.getCommonBorderRadius()[4])
      .margin({ top: $r('app.float.picture_indicator_row_margin') })

      Row() {
        List({
          space: DetailConstants.PICTURE_LIST_SPACES[0]
        }) {
          ForEach(DetailConstants.PRODUCT_SMALL_RESOURCES, (item: Resource, index: number) => {
            ListItem() {
              Image(item)
                .width(ResourceUtil.getCommonImgSize()[2])
                .height(ResourceUtil.getCommonImgSize()[2])
                .borderRadius(ResourceUtil.getCommonBorderRadius()[3])
                .borderWidth(index === this.currentSwiperIndex ? 1 : 0)
            }
          }, (item: Resource, index: number) => JSON.stringify(item) + index)
        }
        .scrollBar(BarState.Off)
        .listDirection(Axis.Horizontal)
        .margin({
          top: $r('app.float.small_picture_margin'),
          bottom: $r('app.float.small_picture_margin')
        })
      }
      .height($r('app.float.small_picture_height'))
      .width(CommonConstants.FULL_PERCENT)
      .padding({
        left: $r('app.float.page_col_padding_sm'),
        right: $r('app.float.page_col_padding_sm')
      })
    }
    .backgroundColor(Color.White)
    .alignItems(HorizontalAlign.Center)
    .padding({ bottom: 0 })
  }
}

@Component
export struct ProductInfo {
  build() {
    Column() {
      ProductPrice()
      ProductDiscount()
      ProductConfig()
      UserComments()
    }
    .backgroundColor($r('app.color.products_info'))
    .width(CommonConstants.FULL_PERCENT)
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: $r('app.float.page_col_padding_sm'),
      bottom: $r('app.float.product_info_padding_bottom')
    })
  }
}