import { CommonConstants, LiveConstants } from '../../../common/constants/ShopCommonConstants';
import { ShopBagHeader } from './ShopBagHeader';
import { ShopList } from './ShopList';

@Component
export struct ShopBag {
  @Link isMoreDetail: boolean;
  @State currentIndex: number = 0;

  @Builder
  payCardBuilder() {
  };

  @BuilderParam PayCardButton: () => void = this.payCardBuilder;
  private scroller: Scroller = new Scroller();

  @Builder
  tabBuilder(title: string, targetIndex: number) {
    Column() {
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? $r('app.color.shop_tab_text_color_current') :
        $r('app.color.shop_tab_text_color'))
        .fontSize($r('app.float.shop_tab_text_size'))
        .lineHeight($r('app.float.shop_tab_line_height'))
        .fontWeight(CommonConstants.FONT_WEIGHT_500)
    }
    .margin({
      right: $r('app.float.shop_tab_margin_right')
    })
  }

  build() {
    Column() {
      ShopBagHeader({ isMoreDetail: this.isMoreDetail })
      Tabs({ barPosition: BarPosition.Start }) {
        ForEach(LiveConstants.SHOP_CAR_TABS, (item: string, index: number) => {
          TabContent() {
            Scroll(this.scroller) {
              ShopList({ PayCardButton: this.PayCardButton })
            }
            .align(Alignment.Top)
            .scrollBar(BarState.Off)
            .height(CommonConstants.FULL_PERCENT)
            .width(CommonConstants.FULL_PERCENT)
          }
          .tabBar(this.tabBuilder(item, index))
        }, (item: string, index: number) => index + JSON.stringify(item))
      }
      .onChange((index) => {
        this.currentIndex = index;
      })
      .layoutWeight(1)
      .barWidth(CommonConstants.FULL_PERCENT)
      .barHeight($r('app.float.shop_tab_height'))
      .barMode(BarMode.Scrollable, { margin: 0, nonScrollableLayoutStyle: LayoutStyle.ALWAYS_AVERAGE_SPLIT })
      .fadingEdge(false)
      .margin({
        bottom: CommonConstants.BOTTOM_RECT_HEIGHT
      })
    }
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: $r('app.float.page_col_padding_sm')
    })
  }
}