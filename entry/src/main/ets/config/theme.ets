import { ToolbarList, Global, LoginCfg, HomeCfg, PersonCfg } from './type'

//首页底部导航配置
export const footerMenu: ToolbarList = {
  toolbar: [
    {
      text: 'AI问答助理',
      ico: $r('app.media.ic_home'),
      url: 'pages/HomePage',
      num: 0
    },
/*    {
      text: '工作台',
      ico: $r('app.media.ic_app'),
      num: 1,
      url: 'pages/work/indexPage',
    },*/
    {
      text: '我的',
      ico: $r('app.media.ic_my'),
      url: 'pages/MinePage',
      num: 2
    }
  ]
}

//全局页面配置
export const global: Global = {
  logo: $r('app.media.logo'),
  //bodyBackgroundColor: $r('app.color.background_main')
  bodyBackgroundColor: $r('sys.color.ohos_id_color_sub_background')

  //bodyBackgroundColor: $r('dddddddd')
}

//登录页配置
export const login: LoginCfg = {
  title: {
    text: '登录',
    size: $r('app.float.title_text_size'),
    color: $r('app.color.title')
  },
  subtitle: {
    text: '伊旗大数据智能政务助手登录',
    size: 21
  }
}

//首页配置
export const home: HomeCfg = {
  title: 'AI问答助理'
}

//我的配置
export const my: PersonCfg = {
  navList: [
   /* {
      text: '交流群',
      ico: $r('app.media.ic_public_contacts_group_filled'),
      url: undefined,
      color: $r('sys.color.ohos_id_color_palette7'),
      num: 0
    },
    {
      text: '在线客服',
      ico: $r('app.media.ic_public_phone_filled'),
      url: undefined,
      color: $r('sys.color.ohos_id_color_palette_aux1'),
      num: 1
    },
    {
      text: '意见反馈',
      ico: $r('app.media.ic_public_community_messages_filled'),
      color: $r('sys.color.ohos_id_color_palette9'),
      url: undefined,
      num: 2
    },
    {
      text: '点赞我们',
      ico: $r('app.media.ic_public_thumbsup_filled'),
      color: $r('sys.color.ohos_id_color_palette2'),
      url: undefined,
      num: 3
    }*/
  ],
  menuList: [
    {
      text: '个人信息',
      ico: $r('app.media.ic_public_contacts'),
      //url: 'pages/my/EditProfilePage',
      url: 'pages/my/ProfilePage',
      color: undefined,
      num: 0
    },
    {
      text: '修改密码',
      ico: $r('app.media.ic_public_settings'),
      color: undefined,
      //url: 'pages/my/SettingPage',
      url: 'pages/my/UpdatePwdPage',
      num: 3
    },
/*    {
      text: '帮助与反馈',
      ico: $r('app.media.ic_public_help'),
      color: undefined,
      url: undefined,
      num: 2
    },*/
    {
      text: '退出登录',
      ico: $r('app.media.ic_public_favor'),
      color: undefined,
      url: undefined,
      num: 3
    }

  ]
}