import { deviceInfo } from '@kit.BasicServicesKit';
import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants'
import { ClassifyShopList } from './ClassifyShopList';
import { BannerList } from '../../viewmodel/shop/ShopListViewModel';
import { ClassifyConstants } from '../../common/constants/ShopCommonConstants';

@Component
export struct ClassifyNavDestination {
  @State name: string = "";
  private scroller: Scroller = new Scroller();

  build() {
    NavDestination() {
      Column() {
        Scroll(this.scroller) {
          Column() {
            Row() {
              ClassifyBanner()
            }
            .width(CommonConstants.FULL_PERCENT)
            .padding({
              right: $r('app.float.classify_banner_padding_right_sm')
            })

            ClassifyShopList()
          }
          .padding({
            bottom: CommonConstants.BOTTOM_RECT_HEIGHT
          })
        }
        .scrollBarWidth(0)
        .padding({
          top: $r('app.float.classify_destination_padding_top'),
          left: $r('app.float.classify_destination_padding_left_sm')
        })
      }
    }
    .hideTitleBar(true)
    .backgroundColor($r('app.color.classify_navigation_content_color_sm'))
  }
}

@Component
export struct ClassifyBanner {
  private swiperController: SwiperController = new SwiperController();
  private bannerList: Array<Resource> = new BannerList().getBannerList();

  build() {
    Swiper(this.swiperController) {
      ForEach(this.bannerList, (item: Resource) => {
        Image(item)
          .width(CommonConstants.FULL_PERCENT)
          .height($r('app.float.classify_banner_height'))
          .aspectRatio(ClassifyConstants.BANNER_IMAGE_RATIO)
      }, (item: Resource, index: number) => JSON.stringify(item) + index)
    }
    .loop(true)
    .indicator(
      Indicator.dot()
        .itemWidth($r('app.float.classify_swiper_indicator_width'))
        .itemHeight($r('app.float.classify_swiper_indicator_height'))
        .selectedItemWidth($r('app.float.classify_swiper_indicator_selected_width'))
        .selectedItemHeight($r('app.float.classify_swiper_indicator_selected_height'))
        .color($r('app.color.classify_indicator_color'))
        .selectedColor($r('app.color.classify_indicator_selected_color'))
    )
    .displayCount(ClassifyConstants.SWIPER_DISPLAY_COUNT[0])
    .nextMargin(0)
    .itemSpace(ClassifyConstants.SWIPER_ITEM_SPACE[0])
  }
}