import { CommonConstants, LiveConstants } from '../../../common/constants/ShopCommonConstants';

import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { LiveViewModel, LiveProduct } from '../../../viewmodel/shop/LiveViewModel';

@Component
export struct LiveShopList {
  @State currentProductIndex: number = 0;
  @State liveProductList: LiveProduct[] = new LiveViewModel().getProductList().reverse();
  @Link detailType: string;
  @Link isMoreDetail: boolean;
  private scroller: Scroller = new Scroller();

  aboutToAppear(): void {
    this.getLiveProductList();
  }

  getLiveProductList(): void {
    this.liveProductList = new LiveViewModel().getProductList();
    this.currentProductIndex = 0;
    this.scroller.scrollToIndex(this.currentProductIndex);
  }

  build() {
    List({
      space: LiveConstants.SHOPPING_LIST_SPACE[1],
      initialIndex: this.currentProductIndex,
      scroller: this.scroller
    }) {
      ForEach(this.liveProductList, (item: LiveProduct, index: number) => {
        ListItem() {
          Row() {
            Image(item.getImage())
              .width($r('app.float.shop_list_image_size'))
              .aspectRatio(1)
              .borderRadius(ResourceUtil.getCommonBorderRadius()[3])
            Column() {
              Text(item.getName())
                .fontSize($r('app.float.shop_list_text_font_size'))
                .lineHeight($r('app.float.shop_list_text_line_height'))
                .fontWeight(CommonConstants.FONT_WEIGHT_500)
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .margin({
                  bottom: $r('app.float.shop_list_text_margin')
                })
              Text(item.getPrice())
                .fontSize($r('app.float.shop_list_text_font_size'))
                .lineHeight($r('app.float.shop_list_text_line_height'))
                .fontWeight(CommonConstants.FONT_WEIGHT_500)
                .fontColor($r('app.color.shop_price_color'))
            }
            .alignItems(HorizontalAlign.Start)
            .visibility(index === this.currentProductIndex ? Visibility.Visible : Visibility.None)
            .padding({
              top: $r('app.float.shop_text_padding_top'),
              bottom: $r('app.float.shop_text_padding_bottom'),
              left: 0
            })
            .layoutWeight(1)
            .height(CommonConstants.FULL_PERCENT)
          }
          .borderRadius(ResourceUtil.getCommonBorderRadius()[3])
          .backgroundColor(Color.White)
          .width(index === this.currentProductIndex ? $r('app.float.shop_width_index0') : $r('app.float.shop_width'))
          .height($r('app.float.shop_width'))
          .onClick(() => {

          })
        }
      }, (item: LiveProduct, index: number) => index + JSON.stringify(item))
    }
    .edgeEffect(EdgeEffect.Fade)
    .alignListItem(ListItemAlign.Start)
    .scrollBar(BarState.Off)
    .height($r('app.float.shop_width'))
    .width(CommonConstants.FULL_PERCENT)
    .listDirection(Axis.Horizontal)
  }
}