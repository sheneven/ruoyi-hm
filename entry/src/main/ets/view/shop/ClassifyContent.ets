
import { deviceInfo } from '@kit.BasicServicesKit';
import { CommonConstants } from '../../common/constants/ShopCommonConstants';
import { ClassifyHeader } from './ClassifyHeader';
import { ClassifyConstants } from '../../common/constants/ShopCommonConstants';
import { ClassifyNavDestination } from './ClassifyNavdestinationPhone';

@Component
export struct ClassifyContent {
  @Provide('pageInfo') pageInfo: NavPathStack = new NavPathStack();
  @State currentClassifyIndex: number = 0;

  @Builder
  PageMap(name: string) {
    if (name === ClassifyConstants.NAV_ROUTER_LIST[0]) {
      ClassifyNavDestination({ name: name })
    } else {
      NavDestination()
        .hideTitleBar(true)
    }
  }

  aboutToAppear(): void {
    this.pageInfo.pushPath({ name: ClassifyConstants.NAV_ROUTER_LIST[0] }, false);
  }

  build() {
    Column() {
      ClassifyHeader()

      Navigation(this.pageInfo) {
        List() {
          ForEach(ClassifyConstants.NAV_ROUTER_LIST, (item: string, index: number) => {
            ListItem() {
              Stack({ alignContent: Alignment.Start }) {
                Row() {
                  Text(item)
                    .fontSize($r('app.float.classify_navigation_font_size'))
                    .lineHeight($r('app.float.classify_navigation_line_height'))
                    .fontWeight(FontWeight.Normal)
                    .fontColor(this.currentClassifyIndex === index ? $r('app.color.classify_indicator_selected_color') :
                    $r('app.color.classify_navigation_font_color'))
                }
                .width(CommonConstants.FULL_PERCENT)
                .height(CommonConstants.FULL_PERCENT)
                .justifyContent(FlexAlign.Start)
                .padding({ left: $r('app.float.page_col_padding_sm') })
                .onClick(() => {
                  this.currentClassifyIndex = index;
                  this.pageInfo.pushPath({ name: item }, false);
                })

                Divider()
                  .vertical(true)
                  .strokeWidth(ClassifyConstants.SWIPER_DIVIDER_WIDTH)
                  .height($r('app.float.classify_navigation_line_height'))
                  .color($r('app.color.classify_navigation_divider_color'))
                  .visibility(index === this.currentClassifyIndex ? Visibility.Visible : Visibility.None)
              }
              .width(CommonConstants.FULL_PERCENT)
              .height($r('app.float.classify_navigation_bar_height'))
              .margin({
                bottom: deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[1] && index ===
                  ClassifyConstants.NAV_ROUTER_LIST.length - 1 ? CommonConstants.BOTTOM_RECT_HEIGHT : 0
              })
            }
          }, (item: string, index: number) => item + index)
        }
        .scrollBar(BarState.Off)
      }
      .layoutWeight(1)
      // Setting the double column view of the navigation.
      .mode(NavigationMode.Split)
      // Initialize the width of the navigation bar.
      .navBarWidth($r('app.float.classify_navigation_bar_width_sm'))
      // Set the minimum width and maximum width of the navigation bar under different breakpoints to be the same.
      .navBarWidthRange([$r('app.float.classify_navigation_bar_width_sm'), $r('app.float.classify_navigation_bar_width_sm')])
      .hideToolBar(true)
      .hideTitleBar(true)
      .navDestination(this.PageMap)
    }
    .backgroundColor($r('app.color.classify_navigation_content_color_sm'))
    .height(CommonConstants.FULL_PERCENT)
  }
}