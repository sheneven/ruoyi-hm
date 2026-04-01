import { CommonConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { PipWindowUtil } from '../../../common/utils/PipWindowUtil'
import { ProductPicture, ProductInfo } from './ProductDetail';
import { ProductUtilView } from './ProductUtilView';
import { AllComments } from './ProductConfig';

@Component
export struct ProductHome {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @StorageLink('windowWidth') windowWidth: number = 0;
  @StorageLink('isShowingSidebar') isShowingSidebar: boolean = false;
  @StorageLink('isSplitMode') isSplitMode: boolean = false;
  @State isMoreDetail: boolean = false;
  @State isShoppingBag: boolean = false;
  @State isCustomerService: boolean = false;
  @State isDialogOpen: boolean = false;
  @State detailType: string = CommonConstants.BIND_SHEET_PAGE_TYPES[3];
  @State isLiveMoreDetail: boolean = false;
  @Consume('pageInfos') pageInfos: NavPathStack;
  private pipWindowUtil: PipWindowUtil | undefined = PipWindowUtil.getPipWindowUtil();

  aboutToDisappear(): void {
    if (this.pipWindowUtil === undefined) {
      return;
    }
    this.pipWindowUtil.stopPip();
  }

  build() {
    NavDestination() {
      SideBarContainer() {
        Column() {
          Image($r('app.media.icon_close_4'))
            .width(ResourceUtil.getCommonImgSize()[1])
            .height(ResourceUtil.getCommonImgSize()[1])
            .onClick(() => {

            })
            .margin({
              top: $r('app.float.detail_lg_top_row_margin'),
              bottom: $r('app.float.detail_lg_top_row_margin')
            })
          AllComments()
        }
        .alignItems(HorizontalAlign.End)
        .height(CommonConstants.FULL_PERCENT)
        .padding({
          top: this.topRectHeight,
          left: $r('app.float.three_column_page_padding'),
          right: $r('app.float.three_column_page_padding')
        })

        Row() {
          Column() {
            Scroll() {
              Column() {
                ProductPicture({ isMoreLiveDetail: $isLiveMoreDetail })
                ProductInfo()
              }
            }
            .scrollBar(BarState.Off)
            .layoutWeight(1)

            ProductUtilView({
              isMoreDetail: $isMoreDetail, isShoppingBag: $isShoppingBag, isCustomerService:
              $isCustomerService
            })
          }
          .padding({ top: this.topRectHeight })
          .height(CommonConstants.FULL_PERCENT)
          .layoutWeight(1)
        }
        .alignItems(VerticalAlign.Top)
        .height(CommonConstants.FULL_PERCENT)
        .width(CommonConstants.FULL_PERCENT)
        .layoutWeight(2)
      }
      .showSideBar(this.isShowingSidebar)
      .showControlButton(false)
      .sideBarPosition(SideBarPosition.End)
      .divider({
        strokeWidth: $r('app.float.sidebar_divider_width'),
        color: ResourceUtil.getCommonDividerColor()
      })
      .minSideBarWidth(px2vp(this.windowWidth) / CommonConstants.THREE)
      .maxSideBarWidth(px2vp(this.windowWidth) / CommonConstants.THREE)
      .autoHide(false)
    }
    .hideTitleBar(true)
  }
}