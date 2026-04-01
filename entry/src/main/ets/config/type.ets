export interface ToolbarList {
  toolbar: Array<ToolBar>
}

export interface ToolBar {
  text: string
  ico: Resource
  url: string
  num: number
}

export interface Global {
  logo: Resource
  bodyBackgroundColor: Resource
}

interface Title {
  text: string
  size: Resource
  color: Resource
}

interface Subtitle {
  text: string
  size: number
}

export interface LoginCfg {
  title: Title
  subtitle: Subtitle
}

export interface HomeCfg {
  title: string
}


export interface MenuItem {
  text: string
  ico: Resource
  url: string | undefined
  color: Resource | undefined
  num: number
}

export interface PersonCfg {
  navList: Array<MenuItem>
  menuList: Array<MenuItem>
}