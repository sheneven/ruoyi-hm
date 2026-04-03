import router from '@ohos.router';
import { CommonConstants } from '../common/constants/CommonConstants';
import { getUserState } from '../common/store'
import { UserState } from '../common/store/UserState'
import { Log } from '../common/utils/log'
import { globalCfg } from '../config/setting'
import { global, my } from '../config/theme'
import { MenuItem } from '../config/type'
import NavTitleComponent from '../view/NavTitleComponent'
import { validLogin } from '../common/utils/auth'
import prompt from '@ohos.promptAction';
import { selectImage, readFile, getPixelMap } from '../common/utils/file'
import fs from '@ohos.file.fs';
import { uploadAvatar } from '../api/user'
import { AxiosProgressEvent } from '@ohos/axios'

/**
 * 个人信息页面
 */
@Entry
@Component
struct MinePage {
  @State user?: UserState = undefined;
  @State navList: Array<MenuItem> = my.navList
  @State menuList: Array<MenuItem> = my.menuList
  @State title: string = '我的'
  @State loading: boolean = false;
  @State total: number = 100;
  @State progress: number = 0;

  aboutToAppear() {
    this.getUserInfo()
  }

  getUserInfo() {
    let userState = getUserState();
    Log.info('获取当前登录人信息成功', JSON.stringify(userState))
    this.user = userState
  }

  onPageShow() {
    validLogin()
  }

  //标题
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

  //刷新登录用户信息
  refreshProfile() {
    let userState = getUserState()
    if (!userState) {
      return;
    }
    userState.refreshUserInfo().then((res: void) => {
      //this.getUserInfo()
      Log.info('刷新登录用户信息成功')
    }).catch((e: Error) => {
      Log.error('刷新登录用户信息异常', e)
    });
  }

  //个人信息
  @Builder
  renderProfile() {
    Row() {
      Column() {
        Row() {
          if (this.loading) {
            Progress({ value: this.progress, total: this.total, type: ProgressType.Ring }).color(Color.Grey)
              .width($r('app.float.user_profile_image_width'))
          } else {
            Image(this.user && this.user.avatar ? this.user.avatar : $r('app.media.ic_user_profile'))
              .width($r('app.float.user_profile_image_width'))
              .height($r('app.float.user_profile_image_height'))
              .objectFit(ImageFit.Contain)
              .onClick(() => {
                selectImage().then(uriList => {
                  if (uriList && uriList.length > 0) {
                    try {
                      let uri = uriList[0];
                      Log.info('选择头像', uri)
                      let buf = readFile(uri);
                      let context = getContext();
                      uploadAvatar('avatarfile', 'avartar.jpg', buf, context, ((event: AxiosProgressEvent) => {
                        this.loading = true
                        this.progress = event.total ? Math.ceil(event.loaded / event.total * 100) : 0
                        if (this.progress == 100) {
                          Log.info('上传头像完成刷新用户信息')
                          setTimeout(this.refreshProfile, 2000)
                          this.loading = false
                        }
                      })).then(res => {
                        Log.info('上传头像成功')
                      }).catch((e: Error) => {
                        Log.error('上传头像失败', e)
                        this.loading = false
                      })
                    } catch (e) {
                      Log.error('上传头像发生错误', e)
                      this.loading = false
                    }
                  }
                })
              })
          }

          Text(this.user ? this.user.name : '点击登录')
            .textAlign(TextAlign.Center)
            .fontWeight(CommonConstants.NICKNAME_FONT_WEIGHT)
            .fontSize($r('app.float.nickname_font_size'))
            .fontColor(Color.White)
            .margin({ left: 5 })
        }
        .justifyContent(FlexAlign.Start)
        .alignItems(VerticalAlign.Center)
      }
      .width('70%')
      .height('100%')
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.Center)
      .margin({ left: 10 })

      //.backgroundColor(Color.Red)

      Column() {
        Row() {
          Text('个人信息').fontColor(Color.White)
          Image($r('app.media.ic_public_arrow_right'))
            .width(20)
            .height(20)
            .objectFit(ImageFit.Contain)
            .fillColor(Color.White)
        }
        .justifyContent(FlexAlign.End)
        .alignItems(VerticalAlign.Center)
      }
      .width('20%')
      .height('100%')
      .alignItems(HorizontalAlign.Center)
      //.backgroundColor(Color.Green)
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.Center)
      .margin({ right: 10 })
      .onClick(() => {
        router.pushUrl({
          url: 'pages/my/ProfilePage'
        })
      })
    }
    .width('100%')
    .height('25%')
    .justifyContent(FlexAlign.SpaceBetween)
    .backgroundColor($r('app.color.mine_page_green_start'))
    .margin({ left: 0, right: 0 })
  }

  @Builder
  renderNav() {
    Row() {
      ForEach(this.navList, (item: MenuItem) => {
        Column() {
          Image(item.ico).width(30).height(30).objectFit(ImageFit.Contain).fillColor(item.color)
          Text(item.text).fontColor(item.color).fontSize($r('sys.float.ohos_id_text_size_body3'))
        }
        .width('25%')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          if (!item.url) {
            prompt.showDialog({
              title: '系统提示',
              message: '模块建设中···',
              buttons: [
                {
                  text: '关闭',
                  color: '#000000',
                }
              ],
            }).then((data) => {
              Log.info('关闭')
            })
            return;
          }
          router.pushUrl({
            url: item.url
          })
        })
      })
    }
    .width('90%')
    .height(100)
    .offset({ y: '-100px' })
    .backgroundColor(Color.White)
    .border({
      radius: 16
    })
    .padding({
      left: 24,
      top: 16,
      right: 24,
      bottom: 16
    })
    .alignItems(VerticalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }

  //显示菜单
  @Builder
  renderMenu() {
    Column() {
      List() {
        ForEach(this.menuList, (item: MenuItem) => {
          ListItem() {
            Row() {
              Row() {
                Image(item.ico)
                  .height(20)
                  .width(20)
                  .objectFit(ImageFit.Contain)
                  .fillColor($r('sys.color.ohos_id_color_text_hyperlink_contrary'))
                Text(item.text)
                  .height($r('app.float.item_text_height'))
                  .fontSize($r('sys.float.ohos_id_text_size_body2'))
                  .fontWeight(CommonConstants.TEXT_FONT_WEIGHT)//.fontColor($r('sys.color.ohos_id_color_text_hyperlink_contrary'))
                  .margin({ left: 5 })
              }
              .width('95%')
              .justifyContent(FlexAlign.Start)
              .alignItems(VerticalAlign.Center)

              Image($r('app.media.ic_public_arrow_right'))
                .width(20)
                .height(20)
                .objectFit(ImageFit.Contain)
                .fillColor($r('sys.color.ohos_id_color_text_hyperlink_contrary'))
            }
            .justifyContent(FlexAlign.SpaceBetween)
            .alignItems(VerticalAlign.Center)
          }
          .onClick(() => {
            if (!item.url) {
              prompt.showDialog({
                title: '系统提示',
                message: '模块建设中···',
                buttons: [
                  {
                    text: '关闭',
                    color: '#000000',
                  }
                ],
              }).then((data) => {
                Log.info('关闭')
              })
              return;
            }
            router.pushUrl({
              url: item.url
            })
          })
        })
      }
      .divider({
        strokeWidth: '0.5vp',
        color: $r('app.color.item_divider')
      })
    }
    .width('90%')
    .backgroundColor(Color.White)
    .border({
      radius: $r('app.float.mine_content_column_border')
    })
    .padding({
      left: 24,
      top: 16,
      right: 24,
      bottom: 16
    })
    .margin({ top: 10 })
  }

  @Builder
  renderBody() {
    Column() {
      Scroll() {
        GridRow({
          columns: {
            sm: CommonConstants.GRID_ROW_SM,
            md: CommonConstants.GRID_ROW_MD,
            lg: CommonConstants.GRID_ROW_LG
          },
          //gutter: { x: CommonConstants.GUTTER_X },
          breakpoints: { value: CommonConstants.BREAK_POINT }
        }) {
          GridCol({
            span: {
              sm: CommonConstants.MINE_SPAN_SM,
              md: CommonConstants.MINE_SPAN_MD,
              lg: CommonConstants.MINE_SPAN_LG
            },
            offset: {
              lg: CommonConstants.OFFSET_LG
            }
          }) {
            //显示个人信息
            this.renderProfile()
            //显示导航（只在有导航项时显示）
            if (this.navList && this.navList.length > 0) {
              this.renderNav();
            }
            //显示菜单
            this.renderMenu();
          }
        }
      }
    }
    .height('100%')
    .alignItems(HorizontalAlign.Center)
    .linearGradient({
      angle: 135,
      colors: [
        [$r('app.color.mine_page_green_start'), 0.0],
        [$r('app.color.mine_page_green_end'), 1.0]
      ]
    })
  }

  // 定义场景切换动画
  pageTransition() {

  }

  build() {
    Navigation() {
      this.renderBody()
    }
    .title(this.renderTitle())
  }
}