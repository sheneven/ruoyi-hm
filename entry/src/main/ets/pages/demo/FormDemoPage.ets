import NavTitleComponent from '../../view/NavTitleComponent'
import { popMsg } from '../../common/utils/ruoyi';
import { FormComp, FormField, Dic, FieldType, Form } from '../../view/FormComponent'
import { CommonConstants } from '../../common/constants/CommonConstants';
import { Log } from '../../common/utils/log';
import { DicItem } from '../../view/type/Common';
import { CheckItem, FormVals, RuleItem, Rules } from '../../view/type/Form';
import { UserProfile } from '../../api/model';


interface UserDemo extends UserProfile {
  favorite?: string[]
  remark?: string
  password?: string
  time?: string
}

//定义select选项
const sexDic: DicItem[] = [
  { id: 0, value: '男', label: '男' },
  { id: 1, value: '女', label: '女' },
]

//字典数据格式化函数
function formatSexOpts(index: number) {
  let dic = sexDic.find(item => {
    if (item.id == index) {
      return true
    } else {
      return false
    }
  })
  if (!dic) {
    return '请选择'
  } else {
    return dic.value
  }
}

//定义checkbox选项
const options: DicItem[] = [
  { id: 0, value: '科技', label: '科技' },
  { id: 1, value: '时尚', label: '时尚' },
  { id: 3, value: '电影', label: '电影' },
  { id: 4, value: '音乐', label: '音乐' },
]

//定义radio选项
const yesOrNo: DicItem[] = [
  { id: 0, value: 'Y', label: '是' },
  { id: 1, value: 'N', label: '否' },
]

//定义文本选择选项
const country: DicItem[] = [
  { value: 'ch', label: '中国' },
  { value: 'en', label: '英国' },
  { value: 'us', label: '美国' },
  { value: 'ge', label: '德国' },
]

//字典数据格式化函数
function formatCountryOpts(value: string) {
  let dic = country.find(item => {
    if (item.value == value) {
      return true
    } else {
      return false
    }
  })
  if (!dic) {
    return ''
  } else {
    return dic.label
  }
}

/**
 * 自定义验证函数
 * @param val
 * @param form
 * @returns
 */
function validateEmail(val: string, rule: RuleItem, form: FormVals): boolean {
  return true;
}

/**
 * 远端验证
 * @param val
 * @param rule
 * @param form
 * @returns
 */
async function remoteValid(val: string, rule: RuleItem, form: FormVals): Promise<boolean> {
  return false
}

/**
 * 表单实例
 */
@Entry
@Component
struct FormDemoPage {
  @State show: boolean = false
  @State title: string = '表单实例'
  @State form: Form = new Form();
  //表单验证规则
  @State rules: Rules = {

    nickName: [
      {
        required: true,
        errorMessage: '用户昵称不能为空'
      }
    ],
    phonenumber: [
      {
        required: true,
        errorMessage: '手机号不能为空'
      },
      {
        pattern: /^1[3|4|5|6|7|8|9][0-9]\d{8}$/,
        errorMessage: '请输入正确的手机号码'
      }
    ],

    email: [
      {
        required: true,
        errorMessage: '邮箱地址不能为空'
      },
      {
        format: 'email',
        errorMessage: '请输入正确的邮箱地址'
      },
      {
        validator: validateEmail,
        errorMessage: '自定义校验未通过'
      }
    ],

    age: [
      {
        required: true,
        errorMessage: '年龄不能为空'
      },
      {
        type: 'number',
        min: 1,
        max: 10,
        errorMessage: '年龄最小值1最大值10'
      }
    ],
    favorite: [
      {
        required: true,
        errorMessage: '兴趣爱好不能为空'
      }
    ],
    password: [
      {
        required: true,
        errorMessage: '密码不能为空'
      }
    ],
    birthday: [
      {
        required: true,
        errorMessage: '生日不能为空'
      },
      {
        asyncValidator: remoteValid,
        errorMessage: '生日不合法'
      }
    ]
  };
  @State panelShow: boolean = false;
  @State user: UserDemo = {
    favorite: ['科技', '电影'],
    status: 'Y',
    country: 'us',
    birthday: '',
  };

  onPageShow() {
    this.initForm(this.user)
  }

  //初始化form
  initForm(user: UserDemo) {
    const remark = new FormField('说明', 'remark', user.remark, false, FieldType.textArea).setHeight(64)
    const textPicker = new FormField('国家', 'country', user.country, false, FieldType.textPicker, new Dic(country))
    //初始化form
    this.form = new Form()
      .setRules(this.rules)
      .add(new FormField('用户昵称', 'nickName', user.nickName, true, FieldType.input))
      .add(new FormField('密码', 'password', user.password, true, FieldType.password))
      .add(new FormField('年龄', 'age', user.age, true, FieldType.number))
      .add(new FormField('手机号', 'phonenumber', user.phonenumber, true, FieldType.input))
      .add(new FormField('邮箱', 'email', user.email, true, FieldType.input))
      .add(new FormField('性别', 'sex', user.sex ? parseInt(user.sex) : '', false, FieldType.select, new Dic(sexDic)))
      .add(remark)
      .add(new FormField('兴趣爱好', 'favorite', user.favorite, true, FieldType.checkbox, new Dic(options)))
      .add(new FormField('状态', 'status', user.status, false, FieldType.radio, new Dic(yesOrNo)))
      .add(textPicker)
      .add(new FormField('生日', 'birthday', user.birthday, true, FieldType.datePicker))
      .add(new FormField('时间', 'time', user.time, false, FieldType.timePicker))
  }

  //显示标题
  @Builder
  renderTitle() {
    Column() {
      NavTitleComponent({
        title: this.title,
        back: false,
        backUrl: '',
      })
    }
    .width('100%')
    .height('100%')
  }

  //显示页面主体
  @Builder
  renderBody() {
    Column() {
      FormComp({ form: this.form })
      this.renderBt()
    }
    .width('100%')
    .height('100%')
  }

  //显示保存按钮
  @Builder
  renderBt() {
    Column() {
      Button() {
        Row() {
          Text('保存')
            .fontSize($r('app.float.text_input_font_size'))
            .fontWeight(FontWeight.Bold)
            .fontColor($r('sys.color.ohos_id_color_foreground_contrary'))
        }.alignItems(VerticalAlign.Center)
      }
      .width('95%')
      .height($r('app.float.login_btn_height'))
      .borderRadius($r('app.float.login_btn_border_radius'))
      .margin({ top: $r('app.float.register_btn_margin_top') })
      .onClick(() => {
        this.form.validate().then((valid: boolean) => {
          if (valid) {
            Log.info('form校验通过')
            let formVal = this.form.getFormVals()
          }
        })
      })
    }
    .width('100%')
  }

  build() {
    Navigation() {
      this.renderBody()
    }
    .titleMode(NavigationTitleMode.Mini)
    .title(this.renderTitle())
  }
}