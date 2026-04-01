import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants'
import { HomeConstants } from '../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../common/utils/ResourceUtil'
import { Log as Logger } from '../../common/utils/log'

import { SectionProduct, SectionProductsViewModel } from '../../viewmodel/shop/SectionProductsViewModel';
import { HomeButton, ProductFeature, ProductInfo, ProductPrice, ProductTitle, TitleView } from './CommonView';

@Component
export struct FlashSale {
  @StorageLink('windowWidth') windowWidth: number = 0;
  private flashSaleProductList: SectionProduct[] = new SectionProductsViewModel().getFlashSaleProductList();

  build() {
    Column() {
      TitleView({ titleText: HomeConstants.HOME_TITLES[2] })

      GridRow({
        columns: {
          sm: BreakpointConstants.GRID_ROW_COLUMNS[0],
          md: BreakpointConstants.GRID_ROW_COLUMNS[1],
          lg: BreakpointConstants.GRID_ROW_COLUMNS[2]
        },
        gutter: {
          x: $r('app.float.flash_grid_gutter_x_sm'),
          y: $r('app.float.flash_grid_gutter_y')
        }
      }) {
        ForEach(this.getCurrentSectionProducts(), (item: SectionProduct) => {
          GridCol({
            span: {
              sm: BreakpointConstants.GRID_COLUMN_SPANS[2],
              md: BreakpointConstants.GRID_COLUMN_SPANS[2],
              lg: BreakpointConstants.GRID_COLUMN_SPANS[2]
            }
          }) {
            Row() {
              Image(item.getProductImg())
                .height(this.getImageHeight(this.windowWidth) + CommonConstants.WIDTH_UNIT)
                .aspectRatio(1)

              Column() {
                ProductTitle({ title: item.getTitle(), isCenter: false })
                ProductInfo({ info: item.getInfo() })
                ProductFeature({ feature: item.getFeature() })
                Blank()
                ProductPrice({ price: item.getPrice(), originalPrice: item.getOriginalPrice() })
                HomeButton({ buttonText: HomeConstants.BUTTON_TEXTS[1] })
                  .margin({
                    top: $r('app.float.flash_button_top'),
                    bottom: $r('app.float.flash_button_bottom'),
                    right: $r('app.float.flash_button_right')
                  })
                  .alignSelf(ItemAlign.End)
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: $r('app.float.flash_row_margin') })
              .layoutWeight(1)
              .height(CommonConstants.FULL_PERCENT)
            }
            .width(CommonConstants.FULL_PERCENT)
            .height(CommonConstants.FULL_PERCENT)
          }
          .height(this.getGridColHeight())
        }, (item: SectionProduct, index: number) => index + JSON.stringify(item))
      }
    }
    .width(CommonConstants.FULL_PERCENT)
    .borderRadius(ResourceUtil.getCommonBorderRadius()[6])
    .backgroundColor(Color.White)
    .margin({
      top: $r('app.float.flash_sale_margin'),
      bottom: $r('app.float.flash_sale_margin')
    })
  }

  getCurrentSectionProducts(): SectionProduct[] {
    return this.flashSaleProductList.slice(0, 2);
  }

  getImageHeight(windowWidth: number): number {
    // Obtain the window width and subtract the blank parts on both sides.
    let result: number = px2vp(windowWidth) - HomeConstants.RECOMMENDED_PRODUCT_VIEW_SPACES[1] * 2;

    // Calculate the width of a single image based on the number of display counts.
    result = result * HomeConstants.FLASH_SALE_IMAGE_PERCENT[0];
    return result;
  }

  getGridColHeight(): string {
    if (this.getImageHeight(this.windowWidth) <= HomeConstants.FLASH_SALE_INTRO_COL_HEIGHT) {
      return HomeConstants.FLASH_SALE_INTRO_COL_HEIGHT + CommonConstants.WIDTH_UNIT;
    }
    return this.getImageHeight(this.windowWidth) + CommonConstants.WIDTH_UNIT;
  }
}