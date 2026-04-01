import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../common/utils/ResourceUtil'
import { HomeConstants } from '../../common/constants/ShopCommonConstants';
import { Log as Logger } from '../../common/utils/log'
import { RecommendedProductViewModel, RecommendedProduct } from '../../viewmodel/shop/RecommendedProductViewModel';

@Component
export struct RecommendedProductView {
  @StorageLink('windowWidth') windowWidth: number = 0;
  @State recommendedProducts: RecommendedProduct[] = new RecommendedProductViewModel().getRecommendedProductList();

  build() {
    Swiper() {
      ForEach(this.getRecommendedProducts(this.recommendedProducts), (item: RecommendedProduct) => {
        Stack() {
          Image(item.getImage())
            .width(CommonConstants.FULL_PERCENT)
            .height(CommonConstants.FULL_PERCENT)

          if (item.getIsLive()) {
            Image($r('app.media.icon_is_living'))
              .width(ResourceUtil.getCommonImgSize()[0])
              .height(ResourceUtil.getCommonImgSize()[0])
              .margin({
                top: $r('app.float.section_live_margin'),
                right: $r('app.float.section_live_margin')
              })
          }
        }
        .alignContent(Alignment.TopEnd)
        .aspectRatio(1)
        .width(this.getSwiperWidth(this.windowWidth))
        .height(this.getSwiperWidth(this.windowWidth))
      }, (item: Resource, index: number) => JSON.stringify(item) + index)
    }
    .displayCount(CommonConstants.TWO)
    .itemSpace(HomeConstants.RECOMMENDED_PRODUCT_ITEM_SPACES[0])
    .margin({
      top: $r('app.float.recommend_swiper_top_sm'),
      bottom: $r('app.float.recommend_swiper_bottom')
    })
    .indicator(false)
  }

  getRecommendedProducts(recommendedProducts: RecommendedProduct[]): RecommendedProduct[] {
    return recommendedProducts.slice(0, 2);
  }

  getSwiperWidth(windowWidth: number): string {
    // Obtain the window width and subtract the blank parts on both sides.
    let result: number = px2vp(windowWidth) - HomeConstants.RECOMMENDED_PRODUCT_VIEW_SPACES[1];
    // Calculate the width of a single image based on the number of display counts.
    result = (result - HomeConstants.RECOMMENDED_PRODUCT_VIEW_SPACES[1] * 1) / CommonConstants.TWO;
    // Calculate the height of a single image, title, and content, and calculate the total height of the grid layout.
    return result / 1 * CommonConstants.TWO + CommonConstants.WIDTH_UNIT;
  }
}