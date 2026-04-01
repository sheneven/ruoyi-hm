import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../common/utils/ResourceUtil'
import { Categories } from './Categories';
import { FlashSale } from './FlashSale';
import { HomeHeader } from './HomeHeader';
import { RecommendedProductView } from './RecommendedProductView';
import { Selection } from './Selection';
import { WelfareView } from './WelfareView';

@Component
export struct HomeContent {
  private scroller: Scroller = new Scroller();

  build() {
    Column() {
      HomeHeader()

      Scroll(this.scroller) {
        Column() {
          Categories()

          Column() {
            RecommendedProductView()
            WelfareView()
            Selection()
            FlashSale()
          }
          .width(CommonConstants.FULL_PERCENT)
          .justifyContent(FlexAlign.Start)
          .padding({ right: $r('app.float.page_col_padding_sm') })
        }
        .width(CommonConstants.FULL_PERCENT)
        .justifyContent(FlexAlign.Start)
      }
      .width(CommonConstants.FULL_PERCENT)
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .backgroundColor(ResourceUtil.getCommonBackgroundColor()[0])
    .padding({
      left: $r('app.float.page_col_padding_sm')
    })
    .height(CommonConstants.FULL_PERCENT)
    .width(CommonConstants.FULL_PERCENT)
  }
}