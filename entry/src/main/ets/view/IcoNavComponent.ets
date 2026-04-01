import { popMsg } from '../common/utils/ruoyi';
import router from '@ohos.router';
import { IcoNav } from './type/Common'

/**
 * 图标导航组件
 */
@Component
export struct IcoNavComp {
  @Link list: Array<IcoNav>;

  build() {
    Grid() {
      ForEach(this.list, (item: IcoNav) => {
        GridItem() {
          Column() {
            if (item && item.ico) {
              Image(item.ico).height(32).objectFit(ImageFit.Contain).margin({ top: 10 })
            }
            if (item && item.text) {
              Text(item.text).fontSize(12).margin({ top: 5 })
            }
          }
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
        }
        .onClick(() => {
          if (item && item.url) {
            router.pushUrl({
              url: item.url,
              params: item.params
            })
          } else {
            popMsg('暂未实现')
          }
        })
      })
    }
    .columnsTemplate('1fr 1fr 1fr 1fr 1fr')
    .columnsGap(10)
    .rowsGap(10)
    .width('100%')
    .height(80)
  }
}

