import { global } from '../../config/theme'
import NavTitleComponent from '../../view/NavTitleComponent'
import { getUserProfile } from '../../api/user'
import { Log } from '../../common/utils/log'
import { UserProfile, ProfileApiResult } from '../../api/model'
import { ListViewItem } from '../../view/type/Common'

/**
 * 个人信息页
 */

@Entry
@Component
struct ProfilePage {
  @State title: string = '个人信息'
  @State user: UserProfile = {}

  onPageShow() {
    getUserProfile<ProfileApiResult>().then((res: ProfileApiResult) => {
      this.user = res.data
      this.user.roleGroup = res.roleGroup
      this.user.postGroup = res.postGroup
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

  @Styles
  fullWidthPadding(){
    .width('100%')
    .padding({ left: 15, right: 15 })
  }

  @Builder
  renderItem($$: ListViewItem) {
    Row() {
      Row() {
        Image($$.ico).height(20).width(20).objectFit(ImageFit.Contain)
        Text($$.label).margin({ left: 5 }).fontSize($r('sys.float.ohos_id_text_size_body1'))
      }
      .height(50)
      .alignItems(VerticalAlign.Center)
      //.width('90%')
      .justifyContent(FlexAlign.Start)

      Text($$.val).fontSize($r('sys.float.ohos_id_text_size_body1'))
    }
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
  }

  //显示页面主体
  @Builder
  renderBody() {
    Column() {
      List() {
        //昵称
        ListItem() {
          this.renderItem({ ico: $r('app.media.ic_my'), label: '昵称', val: this.user.nickName })
        }
        .fullWidthPadding()

        //手机号码
        ListItem() {
          this.renderItem({
            ico: $r('app.media.ic_public_phone_filled'),
            label: '手机号码',
            val: this.user.phonenumber
          })
        }
        .fullWidthPadding()

        //邮箱
        ListItem() {
          this.renderItem({ ico: $r('app.media.ic_public_email_filled'), label: '邮箱', val: this.user.email })
        }
        .fullWidthPadding()

        //岗位
        ListItem() {
          this.renderItem({ ico: $r('app.media.ic_Edit_Nickname__filled'), label: '岗位', val: this.user.postGroup })
        }
        .fullWidthPadding()

        //角色
        ListItem() {
          this.renderItem({ ico: $r('app.media.ic_Edit_Group_filled'), label: '角色', val: this.user.roleGroup })
        }
        .fullWidthPadding()

        //创建日期
        ListItem() {
          this.renderItem({
            ico: $r('app.media.ic_public_calendar_filled'),
            label: '创建日期',
            val: this.user.createTime
          })
        }
        .fullWidthPadding()
      }
      .divider({
        strokeWidth: '0.5vp',
        color: $r('app.color.start_window_background')
      })
      .width('100%')
      .margin({ left: 0, right: 0 })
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
}