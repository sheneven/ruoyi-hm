import NavTitleComponent from '../../view/NavTitleComponent'

/**
 * 工作台页面
 */
@Entry
@Component
struct Index {
  pageStack: NavPathStack = new NavPathStack()
  @State title: string = '工作台'

  //显示标题
  @Builder
  renderTitle() {
    Column() {
      NavTitleComponent({
        title: this.title,
        back: true,
        backUrl: 'pages/HomePage',
      })
    }
    .width('100%')
    .height('100%')
  }

  build() {
    Navigation(this.pageStack) {
      Column() {
        Image($r('app.media.adv_3')).width('100%').objectFit(ImageFit.Contain)
      }
      .height('100%')
      .width('100%')
    }
    .title(this.renderTitle())
  }
}