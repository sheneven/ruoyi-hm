import { CommonConstants, DetailConstants, ClassifyConstants } from '../../common/constants/ShopCommonConstants';
import { Home } from '../../view/shop/Home';
import { LiveHome } from '../../view/shop/live/LiveHome'
import { ProductMoreDetail } from '../../view/shop/product/ProductMoreDetail'
import { ProductHome } from '../../view/shop/product/ProductHome'

@Entry
@Component
struct Index {
  @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack();

  aboutToAppear(): void {

  }

  aboutToDisappear(): void {

  }

  @Builder
  PageMap(name: string) {
    if (name === ClassifyConstants.PAGE_INFO_LIST[0]) {
      LiveHome()
    } else if (name === ClassifyConstants.PAGE_INFO_LIST[1]) {
      ProductMoreDetail()
    } else {
      ProductHome()
    }
  }

  build() {
    Navigation(this.pageInfos) {
      Home()
    }
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
    .navDestination(this.PageMap)
    .mode(NavigationMode.Stack)
    .id(DetailConstants.NAVIGATION_ID)
    .hideTitleBar(true)
  }
}