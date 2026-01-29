import NavTitleComponent from '../../view/NavTitleComponent'
import { global } from '../../config/theme'
import { CommonConstants } from '../../common/constants/CommonConstants';
import router from '@ohos.router';
import { logout } from '../../api/login';
import { getUserState } from '../../common/store'
import { ListNav, ListNavItem, ListNavComp } from '../../view/ListMenuComponent'
import { SubmitBtComp } from '../../view/ButtonComponent'

/**
 * 应用设置页
 */
@Entry
@Component
struct SettingPage {
  @State @Watch('handleOnSubmit') onSubmit: boolean = false;
  @State title: string = '应用设置'
  @State loading: boolean = false;
  @State listNav: ListNav = new ListNav();

  onPageShow() {
    this.initListNav()
  }

  initListNav() {
    //避免子组价观察不到数据的变化必须重新赋值
    this.listNav = new ListNav();
    this.listNav
      .add(new ListNavItem($r('app.media.ic_public_lock'), '修改密码', { url: 'pages/my/UpdatePwdPage' }))
      .add(new ListNavItem($r('app.media.ic_public_refresh'), '检查更新', { url: '' }))
      .add(new ListNavItem($r('app.media.ic_public_clean'), '清理缓存', { url: '' }))
  }

  handleOnSubmit() {
    logout().then(() => {
      this.loading = false;
      this.onSubmit = false;
      //服务端注销
      router.replaceUrl({
        url: 'pages/LoginPage'
      })
      //客户端注销
      let user = getUserState()
      if (user) {
        user.logout()
      }
    }).catch(() => {
      this.loading = false;
      this.onSubmit = false;
    })
  }

  //显示标题
  @Builder
  renderTitle() {
    Column() {
      NavTitleComponent({
        title: this.title,
        back: true,
        backUrl: '',
      })
    }
    .width('100%')
    .height('100%')
  }

  //显示菜单
  @Builder
  renderMenu() {
    Column() {
      ListNavComp({ listNav: this.listNav })
    }
    .width('90%')
    //.height('50%')
    .backgroundColor(Color.White)
    .border({ radius: $r('app.float.mine_content_column_border') })
    .padding({
      left: 24,
      top: 16,
      right: 24,
      bottom: 16
    })
    .margin({ top: 20 })
  }

  @Builder
  renderBt() {
    SubmitBtComp({
      loading: $loading,
      onSubmit: $onSubmit,
      activeLabel: '注销',
      deactiveLabel: '注销中...',
      _width: '95%'
    })
  }

  @Builder
  renderBody() {
    Column() {
      this.renderMenu()
      this.renderBt()
    }
    .height('100%')
    .width('100%')
    .backgroundColor(global.bodyBackgroundColor)
  }

  build() {
    Navigation() {
      this.renderBody()
    }
    .title(this.renderTitle())
  }

  isButtonClickable(): boolean {
    if (this.loading) {
      return false;
    }
    return true;
  }
}