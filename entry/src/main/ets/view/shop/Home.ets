import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../common/utils/ResourceUtil';
import { FooterTab, FooterTabViewModel } from '../../viewmodel/FooterTabViewModel';

import { HomeContent } from './HomeContent';
import { ClassifyContent } from './ClassifyContent';
import { ShoppingBagContent } from './shopping/ShoppingBagContent';


@Component
export struct Home {
  @State currentBottomIndex: number = 0;
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  private tabList: FooterTab[] = new FooterTabViewModel().getTabList();

  @Builder
  BottomTabBuilder(item: FooterTab, index: number) {
    Column() {
      Image(index !== this.currentBottomIndex ? item.getIcon() : item.getIconSelected())
        .width(ResourceUtil.getCommonImgSize()[0])
        .height(ResourceUtil.getCommonImgSize()[0])
      Text(item.getName())
        .fontSize($r('app.float.tab_font_size'))
        .fontWeight(CommonConstants.FONT_WEIGHT_500)
        .fontColor(index === this.currentBottomIndex ? $r('app.color.tab_sel_color') : Color.Black)
        .margin({ top: $r('app.float.tab_top_margin') })
        .opacity(index === this.currentBottomIndex ? CommonConstants.TEXT_OPACITY[0] : CommonConstants.TEXT_OPACITY[1])
    }
    .padding({ bottom: CommonConstants.BOTTOM_RECT_HEIGHT })
    .height(CommonConstants.FULL_PERCENT)
    .width(CommonConstants.FULL_PERCENT)
    .justifyContent(FlexAlign.Center)
  }

  build() {
    Column() {
      Tabs({
        barPosition: BarPosition.End
      }) {
        TabContent() {
          HomeContent()
        }
        .tabBar(this.BottomTabBuilder(this.tabList[0], 0))

        TabContent() {
          ClassifyContent()
        }
        .tabBar(this.BottomTabBuilder(this.tabList[1], 1))

        TabContent() {
        }
        .tabBar(this.BottomTabBuilder(this.tabList[2], 2))

        TabContent() {
          ShoppingBagContent()
        }
        .tabBar(this.BottomTabBuilder(this.tabList[3], 3))

        TabContent() {
        }
        .tabBar(this.BottomTabBuilder(this.tabList[4], 4))
      }
      // Change the position and size of the tab at the bottom.
      .barWidth(CommonConstants.FULL_PERCENT)
      .barHeight(CommonConstants.TAB_BAR_HEIGHT + CommonConstants.BOTTOM_RECT_HEIGHT)
      .barBackgroundColor($r('app.color.tab_background_color'))
      .barMode(BarMode.Fixed,
        { nonScrollableLayoutStyle: LayoutStyle.ALWAYS_CENTER })
      //.vertical(false)
      .onChange((index: number) => {
        this.currentBottomIndex = index;
      })
      .scrollable(false)
    }
  }
}