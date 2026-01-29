import { CommonConstants, DetailConstants, ClassifyConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { DetailShoppingBagView } from '../shopping/ShoppingBagContent';
import { CustomerServiceView } from '../CustomerServiceView';
import { ProductInfo, ProductPicture } from './ProductDetail';
import { ProductUtilView } from './ProductUtilView';

@Component
export struct ProductMoreDetail {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @State isMoreDetail: boolean = true;
  @State isShoppingBag: boolean = false;
  @State isCustomerService: boolean = false;
  @State isLiveMoreDetail: boolean = false;
  @Consume('pageInfos') pageInfos: NavPathStack;

  aboutToAppear(): void {
    let navParams: string = JSON.stringify(this.pageInfos.getParamByName(ClassifyConstants.PAGE_INFO_LIST[1]));
    if (navParams.includes(DetailConstants.PARAM_STRING_LIST[0])) {
      this.isShoppingBag = true;
    }
    if (navParams.includes(DetailConstants.PARAM_STRING_LIST[1])) {
      this.isCustomerService = true;
    }
  }

  aboutToDisappear(): void {
    this.isShoppingBag = false;
    this.isCustomerService = false;
  }

  build() {
    NavDestination() {
      Row() {
        Column() {
          Scroll() {
            Column() {
              ProductPicture({ isMoreLiveDetail: $isLiveMoreDetail })
              ProductInfo()
            }
            .margin({ top: this.topRectHeight })
          }
          .scrollBar(BarState.Off)
          .layoutWeight(1)

          ProductUtilView({
            isMoreDetail: $isMoreDetail, isShoppingBag: $isShoppingBag, isCustomerService:
            $isCustomerService
          })
        }
        .height(CommonConstants.FULL_PERCENT)
        // Setting the width ratio of offering details to side panel.
        .layoutWeight(0)
        .borderWidth({ right: $r('app.float.more_detail_col_border_width') })
        .borderColor(ResourceUtil.getCommonBorderColor()[0])
        // Hide the product details page under the SM breakpoint.
        .visibility(Visibility.None)

        Column() {
          // Check the auxiliary information page of the side panel.
          if (this.isShoppingBag) {
            DetailShoppingBagView({ isMoreDetail: this.isMoreDetail })
          }
          if (this.isCustomerService) {
            CustomerServiceView()
          }
        }
        .backgroundColor(ResourceUtil.getCommonBackgroundColor()[0])
        .height(CommonConstants.FULL_PERCENT)
        // Setting the width ratio of offering details to side panel.
        .layoutWeight(CommonConstants.THREE)
      }
      .height(CommonConstants.FULL_PERCENT)
      .width(CommonConstants.FULL_PERCENT)
    }
    .hideTitleBar(true)
    .expandSafeArea([SafeAreaType.KEYBOARD])
  }
}