import NavTitleComponent from '../../view/NavTitleComponent'
import { popMsg } from '../../common/utils/ruoyi';
import { FormComp, FormField, Dic, FieldType, Form } from '../../view/FormComponent'
import { CommonConstants } from '../../common/constants/CommonConstants';
import { Log } from '../../common/utils/log';

/**
 * 表单验证demo
 */
@Entry
@Component
struct FormValidatePage {
  @State message: string = 'Hello World'

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize(50)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
    }
    .height('100%')
  }
}