import { deviceInfo } from '@kit.BasicServicesKit';
import { ResourceUtil } from '../../common/utils/ResourceUtil';
import { HomeConstants, CommonConstants } from '../../common/constants/ShopCommonConstants';
import { BreakpointConstants } from '../../common/constants/BreakpointConstants';

@Component
export struct HomeHeader {
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    Column() {
      GridRow({
        columns: {
          sm: BreakpointConstants.GRID_ROW_COLUMNS[0],
          md: BreakpointConstants.GRID_ROW_COLUMNS[4],
          lg: BreakpointConstants.GRID_ROW_COLUMNS[2]
        }
      }) {
        GridCol({
          span: {
            sm: BreakpointConstants.GRID_COLUMN_SPANS[2],
            md: BreakpointConstants.GRID_COLUMN_SPANS[6],
            lg: BreakpointConstants.GRID_COLUMN_SPANS[3]
          }
        }) {
          this.TopTabBar()
        }
        .padding({
          top: deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[0] ? 0 : this.topRectHeight
        })
        .height(deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[0] ? CommonConstants.TAB_BAR_HEIGHT :
          CommonConstants.TAB_BAR_HEIGHT + this.topRectHeight)

        GridCol({
          span: {
            sm: BreakpointConstants.GRID_COLUMN_SPANS[2],
            md: BreakpointConstants.GRID_COLUMN_SPANS[2],
            lg: BreakpointConstants.GRID_COLUMN_SPANS[2]
          }
        }) {
          this.SearchBar()
        }
        .padding({
          top: 0
        })
        .height(CommonConstants.TAB_BAR_HEIGHT)
      }
      .padding({ right: $r('app.float.page_col_padding_sm') })
    }
  }

  @Builder
  TopTabBar() {
    List({
      space: HomeConstants.HOME_HEADER_LIST_SPACES[0]
    }) {
      ForEach(HomeConstants.TOP_BAR_TEXTS, (item: string, index: number) => {
        ListItem() {
          Text(item)
            .fontSize(index === 0 ? $r('app.float.top_bar_text_selected_font') : $r('app.float.top_bar_text_font'))
            .lineHeight(index === 0 ? $r('app.float.top_bar_text_selected_line') : $r('app.float.top_bar_text_line'))
            .fontWeight(index === 0 ? CommonConstants.FONT_WEIGHT_500 : FontWeight.Normal)
            .fontColor(index === 0 ? Color.Black : $r('app.color.home_header_text_color'))
        }
        .layoutWeight(1)
      }, (item: string, index: number) => item + index)
    }
    .scrollBar(BarState.Off)
    .alignListItem(ListItemAlign.Center)
    .listDirection(Axis.Horizontal)
    .padding({
      left: $r('app.float.top_text_padding_left_sm'),
      right: $r('app.float.top_text_padding_right_sm')
    })
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
  }

  @Builder
  SearchBar() {
    Row() {
      Stack({ alignContent: Alignment.Start }) {
        TextInput({ placeholder: HomeConstants.SEARCH_PLACEHOLDER })
          .placeholderFont({
            size: $r('app.float.search_input_font'),
            weight: FontWeight.Normal
          })
          .placeholderColor($r('app.color.normal_font_color'))
          .height($r('app.float.search_input_height'))
          .fontSize($r('app.float.search_input_font'))
          .padding({
            left: $r('app.float.search_input_left'),
            right: $r('app.float.search_input_right')
          })
          .width(CommonConstants.FULL_PERCENT)
          .enableKeyboardOnFocus(false)

        // Search image.
        Image($r('app.media.ic_public_search'))
          .width($r('app.float.search_img_size'))
          .height($r('app.float.search_img_size'))
          .margin({ left: $r('app.float.search_img_left') })
      }
      .alignSelf(ItemAlign.Center)
      .layoutWeight(1)

      // Scan image.
      Image($r('app.media.ic_public_scan'))
        .width(ResourceUtil.getCommonImgSize()[0])
        .height(ResourceUtil.getCommonImgSize()[0])
        .margin({
          left: $r('app.float.search_img_margin_sm')
        })

      // Message image.
      Image($r('app.media.ic_public_comments'))
        .width(ResourceUtil.getCommonImgSize()[0])
        .height(ResourceUtil.getCommonImgSize()[0])
        .margin({
          left: $r('app.float.search_img_margin_sm')
        })
    }
    .justifyContent(FlexAlign.Center)
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
  }
}