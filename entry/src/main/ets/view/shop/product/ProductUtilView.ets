import { BreakpointConstants } from '../../../common/constants/BreakpointConstants';
import { CommonConstants, DetailConstants, ClassifyConstants } from '../../../common/constants/ShopCommonConstants';
import { ResourceUtil } from '../../../common/utils/ResourceUtil'
import { PayCard } from '../shopping/PayCard';
import { UtilIcon } from '../CommonView';
import { router } from '@kit.ArkUI';

@Component
export struct ProductUtilView {
  @StorageLink('isShowingSidebar') isShowingSidebar: boolean = false;
  @StorageLink('isSplitMode') isSplitMode: boolean = false;
  @Link isMoreDetail: boolean;
  @Link isShoppingBag: boolean;
  @Link isCustomerService: boolean;
  @State isDialogOpen: boolean = false;
  @State detailType: string = CommonConstants.BIND_SHEET_PAGE_TYPES[3];
  @Consume('pageInfos') pageInfos: NavPathStack;
  isLivePage: boolean = false;
  private dialogController: CustomDialogController | null = new CustomDialogController({
    builder: PayCardDialog(),
    customStyle: true
  });

  aboutToDisappear(): void {
    this.dialogController = null;
  }

  @Builder
  PayCardBuilder() {
    Column() {
      PayCard({
        isOpen: $isDialogOpen,
        detailType: $detailType
      })
    }
    .padding({ top: $r('app.float.util_pay_padding') })
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
  }

  build() {
    GridRow({
      columns: BreakpointConstants.GRID_ROW_COLUMNS[0]
    }) {
      GridCol({
        span: BreakpointConstants.GRID_COLUMN_SPANS[2]
      }) {
        Row() {
          UtilIcon({ isMoreDetail: $isMoreDetail, iconImg: $r('app.media.tab_home') })
            .displayPriority(3)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/demo/ShopDemoPage'
              })
            })
          UtilIcon({ isMoreDetail: $isMoreDetail, iconImg: $r('app.media.ic_public_comments') })
            .displayPriority(3)
            .onClick(() => {
              this.isShowingSidebar = false;
              if (this.isMoreDetail) {
                this.isCustomerService = true;
                this.isShoppingBag = false;
              } else {
                this.pageInfos.pushPathByName(ClassifyConstants.PAGE_INFO_LIST[1],
                  new NavParams(DetailConstants.PARAM_STRING_LIST[1]));
              }
            })
          UtilIcon({ isMoreDetail: $isMoreDetail, iconImg: $r('app.media.tab_shopping_bag') })
            .displayPriority(3)
            .onClick(() => {
              this.isShowingSidebar = false;
              if (this.isMoreDetail) {
                this.isShoppingBag = true;
                this.isCustomerService = false;
              } else {
                this.pageInfos.pushPathByName(ClassifyConstants.PAGE_INFO_LIST[1],
                  new NavParams(DetailConstants.PARAM_STRING_LIST[0]));
              }
            })
          Blank()
            .displayPriority(1)
          Button(DetailConstants.BUTTON_NAMES[0])
            .fontSize($r('app.float.util_button_font'))
            .fontColor($r('app.color.util_button_2'))
            .fontWeight(CommonConstants.FONT_WEIGHT_500)
            .layoutWeight(2)
            .height($r('app.float.util_button_height'))
            .borderRadius(ResourceUtil.getCommonBorderRadius()[7])
            .backgroundColor($r('app.color.util_button_1'))
            .margin({ right: $r('app.float.util_button_margin') })
            .displayPriority(2)
          Button(DetailConstants.BUTTON_NAMES[1])
            .fontSize($r('app.float.util_button_font'))
            .fontColor(Color.White)
            .fontWeight(CommonConstants.FONT_WEIGHT_500)
            .layoutWeight(1)
            .height($r('app.float.util_button_height'))
            .borderRadius(ResourceUtil.getCommonBorderRadius()[7])
            .backgroundColor($r('app.color.util_button_2'))
            .displayPriority(4)
            .bindSheet($$this.isDialogOpen,
              this.PayCardBuilder(), {
                height: $r('app.float.pay_bind_sheet_height'),
                preferType: SheetType.CENTER,
                dragBar: false,
                enableOutsideInteractive: true,
                onDisappear: () => {
                  this.isDialogOpen = false
                },
                showClose: false,
                backgroundColor: $r('app.color.pay_bind_sheet_background')
              })
            .onClick(() => {
              if (this.isLivePage || this.isSplitMode) {
                return;
              }
              this.isDialogOpen = true;
            })
        }
        .backgroundColor($r('app.color.products_info'))
        .height(CommonConstants.TAB_BAR_HEIGHT + CommonConstants.BOTTOM_RECT_HEIGHT)
        .width(CommonConstants.FULL_PERCENT)
        .padding({
          left: $r('app.float.page_col_padding_sm'),
          right: $r('app.float.page_col_padding_sm'),
          bottom: CommonConstants.BOTTOM_RECT_HEIGHT
        })
      }
    }
    .onBreakpointChange((breakPoints) => {
      this.isShowingSidebar = false;
      if (this.dialogController === null) {
        return;
      }
      this.dialogController.close();
      this.isDialogOpen = false;
    })
  }
}

@CustomDialog
struct PayCardDialog {
  @State isDialogOpen: boolean = false;
  @State detailType: string = CommonConstants.BIND_SHEET_PAGE_TYPES[3];
  private dialogController?: CustomDialogController;

  build() {
    Column() {
      PayCard({
        isOpen: $isDialogOpen,
        detailType: $detailType,
        dialogController: this.dialogController
      })
    }
    .backgroundColor(ResourceUtil.getCommonBackgroundColor()[0])
    .padding({ top: $r('app.float.pay_dialog_padding') })
    .width($r('app.float.pay_dialog_width'))
    .height(DetailConstants.EIGHTY_PERCENT)
    .borderRadius(ResourceUtil.getCommonBorderRadius()[8])
  }
}

export class NavParams {
  viewName: string = '';

  constructor(viewName: string) {
    this.viewName = viewName;
  }
}