import { display } from '@kit.ArkUI';
import { Callback, deviceInfo } from '@kit.BasicServicesKit';
import { CommonConstants } from '../../../common/constants/ShopCommonConstants';
import { Log as Logger } from '../../../common/utils/log'
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { Live } from './Live';
import { ShopBag } from '../shopping/ShopBag';
import { LiveConstants } from '../../../common/constants/ShopCommonConstants';
import { PayCard } from '../shopping/PayCard';
import { ProductUtilView } from '../product/ProductUtilView';
import { ProductInfo, ProductPicture } from '../product/ProductDetail';

@Component
export struct LiveHome {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @State isMoreDetail: boolean = false;
  @State detailType: string = CommonConstants.BIND_SHEET_PAGE_TYPES[0];
  @State isBindSheetOpen: boolean = false;
  @State utilMoreDetail: boolean = true;
  @State utilShoppingBag: boolean = false;
  @State utilCustomerService: boolean = false;
  @Consume('pageInfos') pageInfos: NavPathStack;
  private onFoldStatusChange: Callback<display.FoldStatus> = (data: display.FoldStatus) => {
    if (data === display.FoldStatus.FOLD_STATUS_FOLDED &&
      this.detailType === CommonConstants.BIND_SHEET_PAGE_TYPES[2]) {
      this.isMoreDetail = false;
    }
  };

  aboutToAppear(): void {
    try {
      display.on('foldStatusChange', this.onFoldStatusChange);
    } catch (exception) {
      Logger.error('Failed to register the fold status callback. Code: ' + JSON.stringify(exception));
    }
  }

  aboutToDisappear(): void {
    try {
      display.off('foldStatusChange');
    } catch (exception) {
      Logger.error('Failed to unregister the fold status callback. Code: ' + JSON.stringify(exception));
    }
  }

  @Builder
  ShopBagBuilder() {
    Column() {
      ShopBag({
        isMoreDetail: $isMoreDetail,
        PayCardButton: (): void => {
          this.PayCardButton()
        }
      })
        .visibility(this.detailType === CommonConstants.BIND_SHEET_PAGE_TYPES[0] ? Visibility.Visible : Visibility.None)

      PayCard({
        isOpen: $isBindSheetOpen,
        detailType: $detailType
      })
        .visibility(this.detailType === CommonConstants.BIND_SHEET_PAGE_TYPES[1] ? Visibility.Visible : Visibility.None)
    }
    .padding({
      top: this.detailType === CommonConstants.BIND_SHEET_PAGE_TYPES[0] ? $r('app.float.index_col_padding_top_1') :
      $r('app.float.index_col_padding_top_2')
    })
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
  }

  @Builder
  shopCarButton() {
    Image($r('app.media.icon_cart'))
      .width(ResourceUtil.getCommonImgSize()[10])
      .height(ResourceUtil.getCommonImgSize()[10])
      .onClick(() => {
        this.isMoreDetail = true;
        this.detailType = CommonConstants.BIND_SHEET_PAGE_TYPES[0];
      })
      .bindSheet(this.isMoreDetail,
        this.ShopBagBuilder(), {
          detents: [$r('app.float.index_bind_detents'), LiveConstants.NINETY_PERCENT],
          onDisappear: () => {
            this.isMoreDetail = false
          },
          showClose: false,
          backgroundColor: ResourceUtil.getCommonBackgroundColor()[0],
          dragBar: false
        })
  }

  @Builder
  PayCardButton() {
    Text(LiveConstants.PAY_BUTTON_TEXT)
      .width($r('app.float.pay_button_width'))
      .height($r('app.float.live_pay_button_height'))
      .fontColor(Color.White)
      .border({ radius: ResourceUtil.getCommonBorderRadius()[5] })
      .fontSize($r('app.float.pay_button_font'))
      .backgroundColor($r('app.color.pay_button_color'))
      .textAlign(TextAlign.Center)
      .displayPriority(3)
      .onClick(() => {
        this.detailType = CommonConstants.BIND_SHEET_PAGE_TYPES[1];
      })
  }

  build() {
    NavDestination() {
      Row() {
        Column() {
          Live({
            shopCarButton: (): void => {
              this.shopCarButton()
            },
            detailType: $detailType,
            isMoreDetail: $isMoreDetail
          })
        }
        .layoutWeight(5)

        Column() {
          ShopBag({
            isMoreDetail: $isMoreDetail,
            PayCardButton: (): void => {
              this.PayCardButton()
            }
          })
            .visibility(this.detailType === CommonConstants.BIND_SHEET_PAGE_TYPES[0] ? Visibility.Visible :
            Visibility.None)

          PayCard({
            isOpen: $isBindSheetOpen,
            detailType: $detailType
          })
            .visibility(this.detailType === CommonConstants.BIND_SHEET_PAGE_TYPES[1] ? Visibility.Visible :
            Visibility.None)

          Column() {
            Scroll() {
              Column() {
                ProductPicture({ isMoreLiveDetail: $isMoreDetail })
                ProductInfo()
              }
              .padding({
                bottom: CommonConstants.BOTTOM_RECT_HEIGHT
              })
            }
            .scrollBar(BarState.Off)
            .layoutWeight(1)
            .width(CommonConstants.FULL_PERCENT)
            .visibility(Visibility.None)

            ProductUtilView({
              isMoreDetail: $utilMoreDetail,
              isShoppingBag: $utilShoppingBag,
              isCustomerService:
              $utilCustomerService,
              isLivePage: true
            })
          }
          .height(CommonConstants.FULL_PERCENT)
          .width(CommonConstants.FULL_PERCENT)
        }
        .visibility(Visibility.None)
        .backgroundColor(ResourceUtil.getCommonBackgroundColor()[0])
        .height(CommonConstants.FULL_PERCENT)
        .layoutWeight(5)
        .padding({ top: this.topRectHeight })
      }
      .height(CommonConstants.FULL_PERCENT)
      .width(CommonConstants.FULL_PERCENT)
    }
    .hideTitleBar(true)
    .expandSafeArea([SafeAreaType.KEYBOARD])
  }
}