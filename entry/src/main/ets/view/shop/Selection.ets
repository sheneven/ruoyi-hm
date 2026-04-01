import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants'
import { ResourceUtil } from '../../common/utils/ResourceUtil'
import { HomeConstants } from '../../common/constants/ShopCommonConstants';
import { Log as Logger } from '../../common/utils/log'
import { SectionProduct, SectionProductsViewModel } from '../../viewmodel/shop/SectionProductsViewModel';
import { ProductComments, ProductFeature, ProductInfo, ProductPrice, ProductTitle, TitleView } from './CommonView';

@Component
export struct Selection {
  @StorageLink('windowWidth') windowWidth: number = 0;
  private sectionProducts: SectionProduct[] = new SectionProductsViewModel().getSectionProductList();

  build() {
    Column() {
      TitleView({ titleText: HomeConstants.HOME_TITLES[1] })

      GridRow({
        columns: BreakpointConstants.GRID_ROW_COLUMNS[0],
        gutter: $r('app.float.section_gutter_sm')
      }) {
        ForEach(this.getCurrentSectionProducts(), (item: SectionProduct, index: number) => {
          GridCol({
            span: BreakpointConstants.GRID_COLUMN_SPANS[0]
          }) {
            Column() {
              Stack() {
                Image(item.getProductImg())
                  .objectFit(ImageFit.Contain)
                  .aspectRatio(HomeConstants.SELECTION_IMG_ASPECT_RATIO)
                  .width(CommonConstants.FULL_PERCENT)
                  .height(CommonConstants.FULL_PERCENT)

                if (index === 1) {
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
              .height(this.getStackHeight(this.windowWidth))
              .width(CommonConstants.FULL_PERCENT)
              .margin({
                bottom: $r('app.float.section_image_margin_sm')
              })

              ProductTitle({ title: item.getTitle() })
              ProductInfo({ info: item.getInfo() })
              ProductFeature({ feature: item.getFeature() })
              ProductPrice({ price: item.getPrice() })
              ProductComments({ comments: item.getComments() })
            }
            .width(CommonConstants.FULL_PERCENT)
          }
          .width(CommonConstants.FULL_PERCENT)
        }, (item: SectionProduct, index: number) => index + JSON.stringify(item))
      }
      .width(CommonConstants.FULL_PERCENT)
    }
    .width(CommonConstants.FULL_PERCENT)
    .borderRadius(ResourceUtil.getCommonBorderRadius()[6])
    .backgroundColor(Color.White)
    .margin({
      top: $r('app.float.section_margin')
    })
  }

  getCurrentSectionProducts(): SectionProduct[] {
    return this.sectionProducts.slice(0, 2);
  }

  getStackHeight(windowWidth: number): string {
    // Obtain the window width and subtract the blank parts on both sides.
    let result: number = px2vp(windowWidth) - HomeConstants.RECOMMENDED_PRODUCT_VIEW_SPACES[1] * 2;
    // Calculate the width of a single image based on the number of display counts.
    result = (result - HomeConstants.WELFARE_GRID_COL_GUTTERS[0] * 1) / CommonConstants.TWO;
    // Calculate the height of a single image.
    return result / HomeConstants.SELECTION_IMG_ASPECT_RATIO + CommonConstants.WIDTH_UNIT;
  }
}