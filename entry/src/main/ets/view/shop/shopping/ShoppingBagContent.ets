import { BreakpointConstants } from '../../../common/constants/BreakpointConstants';
import { CommonConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { deviceInfo } from '@kit.BasicServicesKit';
import { ShoppingCardFoot } from './ShoppingCardFoot';
import { ShoppingBagDiscounts } from './ShoppingBagDiscounts';
import { ShoppingBagListViewModel, ShoppingBagProduct } from '../../../viewmodel/shop/ShoppingBagListViewModel';
import { ShoppingCardItem } from './ShoppingCardItem';
import { ShoppingBagConstants } from '../../../common/constants/ShopCommonConstants';

@Component
export struct ShoppingBagContent {
  build() {
    Row() {
      ShoppingBagView()
      ShoppingBagDiscounts()
    }
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
    .backgroundColor(ResourceUtil.getCommonBackgroundColor()[0])
  }
}

@Component
struct ShoppingBagView {
  @StorageLink('topRectHeight') topRectHeight: number = 0;

  build() {
    Column() {
      Column() {
        Row() {
          Text(ShoppingBagConstants.SHOPPING_BAG_TITLES[0])
            .font({
              size: $r('app.float.bag_title_font'),
              weight: CommonConstants.FONT_WEIGHT_500
            })
          Blank()
          Text(ShoppingBagConstants.SHOPPING_BAG_TITLES[1])
            .font({
              size: $r('app.float.bag_name_font')
            })
            .opacity(CommonConstants.TEXT_OPACITY[2])
        }
        .height($r('app.float.bag_title_row_height'))
        .width(CommonConstants.FULL_PERCENT)

        ShoppingBagCard()
      }
      .width(CommonConstants.FULL_PERCENT)
      .layoutWeight(1)
      .margin({
        top: this.topRectHeight
      })

      ShoppingCardFoot()
        .visibility(Visibility.Visible)
    }
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: $r('app.float.page_col_padding_sm')
    })
    .layoutWeight(ShoppingBagConstants.SHOPPING_BAG_LAYOUT_WEIGHTS[0])
    .height(CommonConstants.FULL_PERCENT)
    .border({
      width: { right: 0 },
      color: ResourceUtil.getCommonBorderColor()[1]
    })
  }
}

@Component
export struct DetailShoppingBagView {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @Consume('pageInfos') pageInfos: NavPathStack;
  isMoreDetail: boolean = false;

  build() {
    Column() {
      Column() {
        Row() {
          Image($r('app.media.ic_public_back'))
            .width(ResourceUtil.getCommonImgSize()[0])
            .height(ResourceUtil.getCommonImgSize()[0])
            .margin({ right: $r('app.float.bag_back_margin') })
            .visibility(this.isMoreDetail ? Visibility.Visible : Visibility.None)
            .onClick(() => {
              if (this.pageInfos !== undefined) {
                this.pageInfos.pop();
              }
            })
          Text(ShoppingBagConstants.SHOPPING_BAG_TITLES[0])
            .font({
              size: $r('app.float.bag_title_font'),
              weight: CommonConstants.FONT_WEIGHT_500
            })
          Blank()
          Text(ShoppingBagConstants.SHOPPING_BAG_TITLES[1])
            .font({ size: $r('app.float.bag_name_font') })
            .opacity(CommonConstants.TEXT_OPACITY[2])
          Image($r('app.media.icon_close'))
            .width(ResourceUtil.getCommonImgSize()[0])
            .height(ResourceUtil.getCommonImgSize()[0])
            .margin({ left: $r('app.float.bag_close_margin') })
            .visibility(Visibility.Visible)
            .onClick(() => {
              if (this.pageInfos !== undefined) {
                this.pageInfos.pop();
              }
            })
        }
        .height($r('app.float.bag_title_row_height'))
        .width(CommonConstants.FULL_PERCENT)

        ShoppingBagCard()
      }
      .width(CommonConstants.FULL_PERCENT)
      .layoutWeight(1)
      .margin({
        top: deviceInfo.deviceType === CommonConstants.DEVICE_TYPES[0] ? $r('app.float.bag_col_margin') :
        this.topRectHeight
      })

      ShoppingCardFoot()
        .margin({
          bottom: deviceInfo.deviceType !== CommonConstants.DEVICE_TYPES[0] ?
          CommonConstants.BOTTOM_RECT_HEIGHT : 0
        })
        .visibility(Visibility.Visible)
    }
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: $r('app.float.page_col_padding_sm')
    })
    .layoutWeight(ShoppingBagConstants.SHOPPING_BAG_LAYOUT_WEIGHTS[0])
    .height(CommonConstants.FULL_PERCENT)
    .border({
      width: { right: 0 },
      color: ResourceUtil.getCommonBorderColor()[1]
    })
  }
}

@Component
export struct ShoppingBagCard {
  private ShoppingBagList: ShoppingBagProduct[] = new ShoppingBagListViewModel().getShoppingBagItemData();

  build() {
    Scroll() {
      Column() {
        Row() {
          CheckboxGroup({ group: 'shoppingCardHuaWei' })
            .selectedColor($r('app.color.classify_indicator_selected_color'))
            .width($r('app.float.check_box_size'))
            .height($r('app.float.check_box_size'))
            .margin({ right: $r('app.float.check_box_group_margin') })
            .border({ color: ResourceUtil.getCommonBorderColor()[2] })

          Image($r('app.media.shopping_card_logo'))
            .width(ResourceUtil.getCommonImgSize()[0])
            .height(ResourceUtil.getCommonImgSize()[0])
            .margin({ right: $r('app.float.bag_seller_logo_margin') })
            .border({
              radius: ResourceUtil.getCommonBorderRadius()[4],
              width: $r('app.float.bag_seller_logo_border_width'),
              color: ResourceUtil.getCommonBorderColor()[3]
            })

          Text(ShoppingBagConstants.SHOPPING_BAG_TITLES[2])
            .font({
              size: $r('app.float.bag_name_font'),
              weight: CommonConstants.FONT_WEIGHT_500
            })
            .layoutWeight(1)
        }
        .height($r('app.float.bag_card_title_row_height'))
        .width(CommonConstants.FULL_PERCENT)

        List() {
          ForEach(this.ShoppingBagList, (item: ShoppingBagProduct, index: number) => {
            ListItem() {
              Row() {
                Column() {
                  Checkbox({ group: 'shoppingCardHuaWei' })
                    .selectedColor($r('app.color.classify_indicator_selected_color'))
                    .width($r('app.float.check_box_size'))
                    .height($r('app.float.check_box_size'))
                    .margin({
                      right: $r('app.float.bag_card_check_box_margin'),
                      left: 0
                    })
                    .border({
                      color: ResourceUtil.getCommonBorderColor()[2]
                    })
                    .shape(CheckBoxShape.ROUNDED_SQUARE)
                }
                .width($r('app.float.bag_card_check_col_width'))
                .padding({ top: $r('app.float.bag_card_check_col_padding') })
                .justifyContent(FlexAlign.Start)

                ShoppingCardItem({
                  shoppingBagProductItem: item,
                  titleEllipsis: false
                })
                  .layoutWeight(1)
              }
              .width(CommonConstants.FULL_PERCENT)
              .padding({
                top: $r('app.float.bag_card_row_padding'),
                bottom: $r('app.float.bag_card_row_padding')
              })
            }
          })
        }
        .scrollBar(BarState.Off)
      }
      .width(CommonConstants.FULL_PERCENT)
      .backgroundColor(Color.White)
      .borderRadius(ResourceUtil.getCommonBorderRadius()[7])
      .padding($r('app.float.bag_card_col_padding'))
      .margin({ bottom: CommonConstants.BOTTOM_RECT_HEIGHT })
    }
    .scrollBar(BarState.Off)
    .layoutWeight(1)
    .width(CommonConstants.FULL_PERCENT)
  }
}