import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants'
import { ClassifyConstants } from '../../common/constants/ShopCommonConstants';
import { ShopListViewModel, ShopListItem, ShopItem } from '../../viewmodel/shop/ShopListViewModel';
import { ResourceUtil } from '../../common/utils/ResourceUtil'

@Component
export struct ClassifyShopList {
  @Consume('pageInfos') pageInfos: NavPathStack;
  private shopList: ShopListViewModel = new ShopListViewModel();

  build() {
    List() {
      ForEach(this.shopList.getShopList(), (item: ShopListItem) => {
        ListItem() {
          Column() {
            Row() {
              Text(item.getName())
                .font({
                  size: $r('app.float.shop_list_font'),
                  weight: CommonConstants.FONT_WEIGHT_500
                })
                .textAlign(TextAlign.Start)
            }
            .height($r('app.float.shop_list_row_height'))
            .width(CommonConstants.FULL_PERCENT)

            GridRow({
              columns: BreakpointConstants.GRID_ROW_COLUMNS[5],
              gutter: {
                x: ClassifyConstants.GRID_ROW_GUTTERS[0],
                y: ClassifyConstants.GRID_ROW_GUTTERS[1]
              }
            }) {
              ForEach(item.getItem(), (item: ShopItem) => {
                GridCol({ span: 1 }) {
                  Column() {
                    Image(item.getImage())
                      .width(CommonConstants.FULL_PERCENT)
                      .aspectRatio(1)
                    Text(item.getName())
                      .fontSize($r('app.float.list_name_font'))
                      .fontWeight(FontWeight.Normal)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                  }
                  .onClick(() => {
                    this.pageInfos.pushPath({ name: ClassifyConstants.PAGE_INFO_LIST[2] });
                  })
                }
              }, (item: ShopItem, index: number) => JSON.stringify(item) + index)
            }
            .padding({
              left: $r('app.float.shop_grid_padding'),
              right: $r('app.float.shop_grid_padding'),
            })
          }
          .backgroundColor(Color.White)
          .border({ radius: ResourceUtil.getCommonBorderRadius()[6] })
          .width(CommonConstants.FULL_PERCENT)
          .padding({
            left: $r('app.float.shop_col_padding_lg'),
            right: $r('app.float.shop_col_padding_lg'),
            bottom: $r('app.float.shop_col_padding')
          })
          .margin({
            top: $r('app.float.shop_col_margin_lg')
          })
        }
      }, (item: ShopListItem, index: number) => JSON.stringify(item) + index)
    }
    .padding({ right: $r('app.float.page_col_padding_sm') })
    .margin({ bottom: $r('app.float.shop_list_margin') })
  }
}