import { router } from '@kit.ArkUI';


export interface IcoNav {
  text: string
  ico: Resource
  url: string
  params?: object;
}

export interface Adv {
  img: Resource
}

export interface ExtRouterOpts extends router.RouterOptions {}

export interface DicItem {
  id?: number
  label: string | undefined
  value: string | undefined
}

export interface ListViewItem {
  ico?: Resource,
  label?: ResourceStr,
  val?: ResourceStr
}

