import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { HomeConstants } from '../../common/constants/ShopCommonConstants';
import { IconInfo, IconInfoViewModel } from '../../viewmodel/IconInfoViewModel';

@Component
export struct Categories {
  @State isNextCategory: boolean = false;
  private categoryIcons: IconInfo[] = new IconInfoViewModel().getCategoryList();

  build() {
    Column() {
      List({ space: HomeConstants.CATEGORY_LIST_SPACES[0] }) {
        ForEach(this.categoryIcons, (item: IconInfo) => {
          ListItem() {
            Row() {
              Column() {
                Image(item.getIcon())
                  .height($r('app.float.category_img_size_sm'))
                Text(item.getInfo())
                  .fontSize($r('app.float.category_text_font'))
                  .fontWeight(FontWeight.Normal)
                  .lineHeight($r('app.float.category_text_line'))
              }
            }
            .width(CommonConstants.FULL_PERCENT)
            .height(CommonConstants.FULL_PERCENT)
            .justifyContent(FlexAlign.Center)
          }
          .width(HomeConstants.CATEGORY_LIST_ITEM_WIDTHS[0])
          .height($r('app.float.category_item_height_sm'))
        }, (item: IconInfo, index: number) => JSON.stringify(item) + index)
      }
      .lanes(2, $r('app.float.category_lanes_gutter'))
      .listDirection(Axis.Horizontal)
      .scrollBar(BarState.Off)
      .width(CommonConstants.FULL_PERCENT)
      .height($r('app.float.category_list_height_sm'))
      .onScrollIndex((start: number, end: number) => {
        if (end === HomeConstants.NINE) {
          this.isNextCategory = true;
        }
        if (start === 0) {
          this.isNextCategory = false;
        }
      })
    }
    .height($r('app.float.category_col_height_sm'))
    .width(CommonConstants.FULL_PERCENT)
    .margin({
      top: 0,
      right: $r("app.float.category_col_margin_sm")
    })
  }
}