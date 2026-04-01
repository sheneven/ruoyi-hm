import { Comment } from '../product/Comment';
import { LiveShopList } from './LiveShopList';
import { LiveViewModel, LiveProduct } from '../../../viewmodel/shop/LiveViewModel';
import { CommonConstants } from '../../../common/constants/ShopCommonConstants';

@Component
export struct LiveMaskLayer {
  @StorageLink('topRectHeight') topRectHeight: number = 0;
  @State currentProductIndex: number = 0;
  @State liveProductList: LiveProduct[] = new LiveViewModel().getProductList().reverse();
  @Link detailType: string;
  @Link isMoreDetail: boolean;

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.End
    }) {
      Comment()
      LiveShopList({
        detailType: this.detailType,
        isMoreDetail: this.isMoreDetail
      })
    }
    .layoutWeight(1)
    .width(CommonConstants.FULL_PERCENT)
    .padding({
      left: $r('app.float.page_col_padding_sm'),
      right: 0,
      top: this.topRectHeight
    })
  }
}