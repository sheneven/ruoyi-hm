import { LiveConstants,CommonConstants } from '../../../common/constants/ShopCommonConstants';

@Component
export struct Comment {
  build() {
    Column() {
      ForEach(LiveConstants.LIVE_COMMENTS_LIST, (item: string, index: number) => {
        Row() {
          Text($r('app.string.official_review'))
            .fontColor(Color.White)
            .fontSize($r('app.float.live_comment_font_size'))
            .linearGradient({
              angle: 0,
              direction: GradientDirection.Left,
              colors: [['#CF0A2C', 0], ['#FF6354', 1]]
            })
            .border({ radius: $r('app.float.official_review_border_radius') })
            .padding($r('app.float.official_review_padding'))
            .margin({ right: $r('app.float.official_review_margin') })
            .visibility(index === 0 ? Visibility.Visible : Visibility.None)
          Text(item)
            .layoutWeight(LiveConstants.COMMENTS_WIDTH[0])
            .fontColor(Color.White)
            .lineHeight($r('app.float.comments_line_height'))
            .fontSize($r('app.float.live_comment_font_size'))
        }
        .flexGrow(0)
        .justifyContent(FlexAlign.Start)
        .alignItems(VerticalAlign.Top)
        .margin({ bottom: $r('app.float.live_comment_margin_bottom') })
        .border({ radius: $r('app.float.live_comment_border_radius') })
        .backgroundColor($r('app.color.comment_background_color'))
        .padding({
          left: $r('app.float.live_comment_padding_left'),
          top: $r('app.float.live_comment_padding'),
          bottom: $r('app.float.live_comment_padding'),
          right: $r('app.float.live_comment_padding')
        })
      }, (item: string, index: number) => item + index)
    }
    .flexGrow(0)
    .width(LiveConstants.COMMENTS_WIDTH[0])
    .alignItems(HorizontalAlign.Start)
    .alignSelf(ItemAlign.Start)
  }
}