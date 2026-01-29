import { CommonConstants } from '../common/constants/CommonConstants';

@Component
export struct SubmitBtComp {
  @Link loading: boolean;
  @Link onSubmit: boolean;
  @Prop activeLabel: string;
  @Prop deactiveLabel: string;
  @Prop _width: string;

  build() {
    Button() {
      Row() {
        if (this.loading) {
          Image($r('app.media.loading'))
            .width(40)
            .height(40)
            .margin({ right: 5 })
          Text(this.deactiveLabel ? this.deactiveLabel : '保存中...').fontSize($r('app.float.text_input_font_size'))
            .fontWeight(CommonConstants.LOGIN_TEXT_FONT_WEIGHT)
            .fontColor(this.isButtonClickable() ? Color.White : $r('app.color.login_font_normal'))
        } else {
          Text(this.activeLabel ? this.activeLabel : '保存')
            .fontSize($r('app.float.text_input_font_size'))
            .fontWeight(CommonConstants.LOGIN_TEXT_FONT_WEIGHT)
            .fontColor(this.isButtonClickable() ? Color.White : $r('app.color.login_font_normal'))
        }
      }.alignItems(VerticalAlign.Center)
    }
    .width(this._width ? this._width : '95%')
    .height($r('app.float.login_btn_height'))
    .borderRadius($r('app.float.login_btn_border_radius'))
    .margin({ top: $r('app.float.register_btn_margin_top') })
    .enabled(this.isButtonClickable())
    .backgroundColor(this.isButtonClickable() ? $r('app.color.login_btn_enabled') : $r('app.color.login_btn_normal'))
    .onClick(() => {
      this.onSubmit = true;
    })
  }

  isButtonClickable(): boolean {
    if (this.loading) {
      return false;
    }
    return true;
  }
}