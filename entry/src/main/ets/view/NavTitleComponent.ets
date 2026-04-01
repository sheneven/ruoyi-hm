import router from '@ohos.router';
import { CommonConstants } from '../common/constants/CommonConstants';
import { Log } from '../common/utils/log';

/**
 * 导航栏标题组件
 */
@Preview
@Component
export default struct NavTitleComponent {
  @Prop title: string = "伊旗大数据智能政务助手";
  @Prop back: boolean = true;
  @Prop backUrl: string ="pages/HomePage";

  aboutToAppear(): void {
    Log.info('显示标题栏', this.title, this.back, this.backUrl)
  }

  build() {
    Column() {
      Row() {
        if (this.back) {
          Image($r("app.media.ic_back_1"))
            .width($r('app.float.image_size'))
            .height($r('app.float.image_size'))
            .margin({
              //left: 10,
              right: $r('app.float.image_margin_right')
            })
            .onClick(() => {
              if (this.backUrl) {
                router.replaceUrl({
                  url: this.backUrl
                })
              } else {
                router.back()
              }
            })
        }
        Text(this.title)
          .fontSize($r('app.float.title_text_size'))
          .fontColor($r('app.color.title'))
          .fontWeight(CommonConstants.TITLE_FONT_WEIGHT)
      }
      .padding(15)
      .alignItems(VerticalAlign.Bottom)
    }
    .width('100%')
    .padding({ left: 15 })
    .alignItems(HorizontalAlign.Start)
    .justifyContent(FlexAlign.Center)
  }
}