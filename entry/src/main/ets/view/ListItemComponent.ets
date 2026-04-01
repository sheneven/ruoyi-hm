import { popMsg } from '../common/utils/ruoyi';
import router from '@ohos.router';

@Observed
export class ExtListItem {
  cover: string | PixelMap | Resource;
  title: string | Resource;
  subTitle: string | Resource;
  routerOpts : router.RouterOptions;

  constructor(
    cover: string | PixelMap | Resource,
    title: string,
    subTitle: string,
    routerOpts : router.RouterOptions
  ) {
    this.cover = cover
    this.title = title
    this.subTitle = subTitle
    this.routerOpts = routerOpts
  }
}

@Component
export struct MenuListItemComp{
  build(){

  }
}

/**
 * 列表行组件（水平布局）
 */
@Component
export struct HorizontalListItemComp {
  @ObjectLink item: ExtListItem;

  build() {
    Row() {
      if (this.item && this.item.cover) {
        Image(this.item.cover).height(64).objectFit(ImageFit.Contain)
      }
      Column() {
        if (this.item && this.item.title) {
          Text(this.item.title).margin({ top: 5 }).fontWeight(FontWeight.Bold).fontSize(14)
        }
        if (this.item && this.item.subTitle) {
          Text(this.item.subTitle).margin({ top: 5 }).fontSize(14)
        }
      }
      .height(64)
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 5 })
    }
    .width('100%')
    .margin({ top: 5, left: 10, right: 10, bottom: 5 })
    .onClick(() => {
      if (this.item && this.item.routerOpts.url) {
        router.pushUrl(this.item.routerOpts)
      } else {
        popMsg('暂未实现')
      }
    })
  }
}

/**
 * 列表行组件（竖直布局）
 */
@Component
export struct VerticalListItemComp {
  @ObjectLink item: ExtListItem;

  build() {
    Column() {
      Column() {
        if (this.item && this.item.cover) {
          Image(this.item.cover).width('100%').objectFit(ImageFit.Contain)
        }
        if (this.item && this.item.title) {
          Text(this.item.title).margin({ top: 5 }).fontWeight(FontWeight.Bold).fontSize(14)
        }
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .margin(10)
      .width('90%')
      //.height('100%')
    }
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .width('47%')
    .margin(2)
    .borderRadius(10)
    .backgroundColor(0xFFFFFF)
    .onClick(() => {
      if (this.item && this.item.routerOpts.url) {
        router.pushUrl(this.item.routerOpts)
      } else {
        popMsg('暂未实现')
      }
    })
  }
}