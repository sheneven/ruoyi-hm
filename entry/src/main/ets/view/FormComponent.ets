import { validateForm } from '../common/utils/validate'
import { Log } from '../common/utils/log'
import { parseTime } from '../common/utils/ruoyi'
import { DicItem } from './type/Common'
import { FormVals, Rules, CheckItem, FormValueType } from './type/Form'

const DEFAULT_FONT_COLOR = $r('sys.color.ohos_id_color_foreground')
const DEFAULT_FIELD_WIDTH = '95%'
const DEFAULT_OPT_FONT_SIZE = $r('sys.float.ohos_id_text_size_body3')
const DEFAULT_LABEL_FONT_SIZE = $r('sys.float.ohos_id_text_size_sub_title2')
const DEFAULT_FONT_WEIGHT = FontWeight.Regular
const DEFAULT_DATE_FORMAT = '{y}-{m}-{d}'
const DEFAULT_TIME_FORMAT = '{h}:{i}:{s}'

/**
 * 表单域控件类型枚举
 */
export enum FieldType {
  input,
  select,
  password,
  email,
  phoneNumber,
  number,
  checkbox,
  radio,
  textPicker,
  timePicker,
  datePicker,
  textArea
}

/**
 * 字典项
 */
@Observed
export class Dic {
  list?: Array<DicItem>;
  labelList?: Array<string>;
  valueList?: Array<string>;
  formatFunc?: Function;

  constructor(list: Array<DicItem>, formatFunc?: Function) {
    this.init(list)
    this.formatFunc = formatFunc
  }

  init(list: Array<DicItem>) {
    this.list = list
    this.labelList = []
    this.valueList = []
    list.forEach(item => {
      if (item.label && this.labelList) {
        this.labelList.push(item.label)
      }
    })
    list.forEach(item => {
      if (item.value && this.valueList) {
        this.valueList.push(item.value)
      }
    })
  }

  getDicLabel4Select(index: number) {
    if (!this.list || !Array.isArray(this.list)) {
      return ''
    }
    let dic = this.list.find((item: DicItem) => {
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

  getDicLabel4TextPicker(value: string) {
    if (!this.list || !Array.isArray(this.list)) {
      return value
    }
    let dic = this.list.find(item => {
      if (item.value == value) {
        return true
      } else {
        return false
      }
    })
    if (!dic) {
      return value
    } else {
      return dic.label
    }
  }
}

/**
 * 选项样式
 */
interface OptionStyle {
  fontSize?: string | number | Resource
  fontColor?: ResourceColor
}

interface LabelStyle {
  fontSize?: string | number | Resource
  fontColor?: ResourceColor
  fontWeight?: string | number | FontWeight
}

/**
 * 表单域
 */
@Observed
export class FormField {
  label: string | Resource;
  name: string;
  value: FormValueType;
  required: boolean;
  type: FieldType;
  dic?: Dic;
  width?: Length;
  height?: Length;
  placeholder?: ResourceStr;
  checked?: boolean;
  selected?: number;
  defaultDate?: Date;
  defaultTime?: Date;
  optionStyle?: OptionStyle;
  labelStyle?: LabelStyle;
  show?: boolean;
  startDate?: Date;
  endDate?: Date;

  constructor(label: string | Resource, name: string, value: FormValueType, required: boolean, type: FieldType,
    dic?: Dic) {
    this.label = label
    this.name = name
    this.value = value
    this.required = required
    this.type = type
    this.dic = dic
  }

  getDefaultDate() {
    if (this.value instanceof Date) {
      return this.value
    }
    if (this.defaultDate && !this.value) {
      return this.defaultDate
    }
    if (!this.defaultDate && !this.value) {
      return undefined
    }
    try {
      return new Date(this.value + '')
    } catch (e) {
      Log.error('转换日期错误', e)
      return undefined
    }
  }

  getDefaultDateString(): string | null {
    let date = this.getDefaultDate()
    return parseTime(date, DEFAULT_DATE_FORMAT)
  }

  getDefaultTimeString(): string | null {
    let date = this.getDefaultDate()
    return parseTime(date, DEFAULT_TIME_FORMAT)
  }

  setOptionStyle(optStyle: OptionStyle) {
    this.optionStyle = optStyle
    return this
  }

  setLabelStyle(labelStyle: LabelStyle) {
    this.labelStyle = labelStyle
    return this
  }

  setWidth(width: Length): FormField {
    this.width = width
    return this
  }

  setHeight(height: Length): FormField {
    this.height = height
    return this
  }

  setPlaceholder(placeholder: ResourceStr): FormField {
    this.placeholder = placeholder
    return this
  }

  setChecked(checked: boolean) {
    this.checked = checked
    return this
  }

  setSelected(selected: number) {
    this.selected = selected
    return this
  }

  setDefaultTime(defaultTime: Date) {
    this.defaultTime = defaultTime
    return this
  }

  setDefaultDate(defaultDate: Date) {
    this.defaultDate = defaultDate
    return this
  }
}

/**
 * 表单
 */
@Observed
export class Form {
  rules?: Rules;
  fieldList: Array<FormField> = []

  constructor() {
  }

  setRules(rules: Rules) {
    this.rules = rules
    return this;
  }

  add(field: FormField): Form {
    this.fieldList.push(field)
    return this
  }

  setFieldVal(name: string, val: FormValueType) {
    this.fieldList.forEach(field => {
      if (field.name == name) {
        field.value = val
      }
    })
  }

  getFieldVal(name: string): FormValueType | null {
    for (let field of this.fieldList) {
      if (field.name == name) {
        return field.value
      }
    }
    return null
  }

  getFormVals(): FormVals {
    let formVal: FormVals = {}
    this.fieldList.forEach((item: FormField) => {
      formVal[item.name] = item.value
    })
    return formVal
  }

  async validate(): Promise<boolean> {
    let formVal = this.getFormVals()
    return validateForm(formVal, this.rules)
  }
}

@Component
export struct FormFieldComp {
  @ObjectLink field: FormField

  /**
   * 显示input输入框
   * @param item
   */
  @Builder
  renderInput() {
    TextInput({
      text: typeof this.field.value === 'string' ? this.field.value :
        typeof this.field.value === 'number' ? this.field.value + '' : '',
      placeholder: this.field.placeholder ? this.field.placeholder : ''
    })
      .borderRadius(0)
      .margin({ left: 10, top: 10, bottom: 10 })
      .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
      .maxLength(20)
      .onChange((val) => {
        this.field.value = val
        Log.info('输入框输入的值', this.field.value, typeof this.field.value)
      })
  }

  @Builder
  renderNumber() {
    TextInput({
      text: typeof this.field.value === 'string' ? this.field.value : '',
      placeholder: this.field.placeholder ? this.field.placeholder : ''
    })
      .type(InputType.Number)
      .borderRadius(0)
      .margin({ left: 10, top: 10, bottom: 10 })
      .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
      .maxLength(20)
      .onChange((val) => {
        this.field.value = val
      })
  }

  /**
   * 显示密码输入框
   * @param field
   */
  @Builder
  renderPwd() {
    TextInput({
      text: typeof this.field.value === 'string' ? this.field.value : '',
      placeholder: this.field.placeholder ? this.field.placeholder : ''
    })
      .borderRadius(0)
      .type(InputType.Password)
      .margin({ left: 10, top: 10, bottom: 10 })
      .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
      .maxLength(20)
      .onChange((val) => {
        this.field.value = val
      })
  }

  /**
   * 显示邮件输入框
   * @param field
   */
  @Builder
  renderEmail() {
    TextInput({
      text: typeof this.field.value === 'string' ? this.field.value : '',
      placeholder: this.field.placeholder ? this.field.placeholder : ''
    })
      .borderRadius(0)
      .type(InputType.Email)
      .margin({ left: 10, top: 10, bottom: 10 })
      .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
      .maxLength(20)
      .onChange((val) => {
        this.field.value = val
      })
  }

  /**
   * 显示电话号输入框
   * @param field
   */
  @Builder
  renderPhoneNumber() {
    TextInput({
      text: typeof this.field.value === 'string' ? this.field.value : '',
      placeholder: this.field.placeholder ? this.field.placeholder : ''
    })
      .borderRadius(0)
      .type(InputType.PhoneNumber)
      .margin({ left: 10, top: 10, bottom: 10 })
      .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
      .maxLength(20)
      .onChange((val) => {
        this.field.value = val
      })
  }

  /**
   * 显示下拉选择框
   * @param item
   */
  @Builder
  renderSelect() {
    Column() {
      Select(this.field.dic ? this.field.dic.list : [])
        .selected(this.field.value && (typeof this.field.value === 'string') ? parseInt(this.field.value) :
        this.field.selected)
        .value(this.field.dic && this.field.dic.formatFunc ? this.field.dic.formatFunc(this.field.value) :
          this.field.dic && (typeof this.field.value === 'string') ?
          this.field.dic.getDicLabel4Select(parseInt(this.field.value)) :
            '')
        .margin({ left: 10, top: 10, bottom: 10 })
        .onSelect((index: number) => {
          this.field.value = index + ''
        })
    }
    .width(DEFAULT_FIELD_WIDTH)
    .alignItems(HorizontalAlign.Start)
  }

  /**
   * 显示多行文本框
   * @param field
   */
  @Builder
  renderTextArea() {
    TextArea({
      text: typeof this.field.value === 'string' ? this.field.value : '',
      placeholder: this.field.placeholder ? this.field.placeholder : ''
    })
      .borderRadius(0)
      .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
      .height(this.field.height ? this.field.height : 64)
      .margin({ left: 10, top: 10, bottom: 10 })
      .onChange((val) => {
        this.field.value = val
      })
  }

  /**
   * 显示多选框
   * @param field
   */
  @Builder
  renderCheckBox() {
    if (this.field.dic) {
      Column() {
        ForEach(this.field.dic.list, (item: DicItem, index) => {
          Row() {
            Checkbox({ name: this.field.name })
              .select(this.field && this.field.value instanceof Array &&
                (this.field.value as string[]).indexOf(item.value) !== -1 ? true : false)
              .onChange((value: boolean) => {
                if (this.field.value instanceof Array) {
                  if (value) {
                    if (item.value) {
                      this.field.value.push(item.value)
                    }
                  } else {
                    if (item.value) {
                      let index = this.field.value.indexOf(item.value)
                      this.field.value.splice(index, 1)
                    }
                  }
                }
              })
            Text(item.label)
              .fontColor(this.field.optionStyle && this.field.optionStyle.fontColor ? this.field.optionStyle.fontColor :
                DEFAULT_FONT_COLOR)
              .fontSize(this.field.optionStyle && this.field.optionStyle.fontSize ? this.field.optionStyle.fontSize :
                DEFAULT_OPT_FONT_SIZE)
          }
        })
      }
      .width(DEFAULT_FIELD_WIDTH)
      .margin({ left: 10, top: 10, bottom: 10 })
      .alignItems(HorizontalAlign.Start)
    }
  }

  /**
   * 显示单选框
   * @param field
   * @param dic
   */
  @Builder
  renderRadio() {
    if (this.field.dic) {
      Column() {
        ForEach(this.field.dic.list, (item: DicItem, index) => {
          Row() {
            Radio({ value: item.value, group: this.field.name })
              .checked(setRadioCheckedOpt(item.value, typeof this.field.value === 'string' ? this.field.value : '',
                this.field.dic ? this.field.dic : undefined))
              .onChange((checked: boolean) => {
                if (checked) {
                  this.field.value = item.value
                }
              })
            Text(item.label)
              .fontColor(this.field.optionStyle && this.field.optionStyle.fontColor ? this.field.optionStyle.fontColor :
                DEFAULT_FONT_COLOR)
              .fontSize(this.field.optionStyle && this.field.optionStyle.fontSize ? this.field.optionStyle.fontSize :
                DEFAULT_OPT_FONT_SIZE)
          }
        })
      }
      .width(DEFAULT_FIELD_WIDTH)
      .margin({ left: 10, top: 10, bottom: 10 })
      .alignItems(HorizontalAlign.Start)
    }
  }

  /**
   * 文本选择
   */
  @Builder
  renderTextPicker() {
    Row() {
      Column() {
        TextInput({
          text: this.field.dic && this.field.dic.formatFunc ? this.field.dic.formatFunc(this.field.value) :
            this.field.dic ?
            this.field.dic.getDicLabel4TextPicker(typeof this.field.value === 'string' ? this.field.value : '') : '',
          placeholder: this.field.placeholder ? this.field.placeholder : ''
        })
          .borderRadius(0)
          .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
          .enabled(false)
      }
      .width('70%')

      Column() {
        Button('选择')
          .height(30)
          .onClick(e => {
            let opts = this.field.dic ? this.field.dic.labelList : undefined
            let dics = this.field.dic ? this.field.dic.list : undefined
            let val = this.field.value
            let dic = !dics ? undefined : dics.find(opt => {
              if (opt.value && opt.value == val) {
                return true
              } else {
                return false
              }
            })
            let selected = !opts ? undefined : opts.findIndex(opt => {
              Log.info('查找选项', opt, dic ? dic.label : undefined)
              if (dic && opt == dic.label) {
                return true
              } else {
                return false
              }
            })
            let field = this.field
            TextPickerDialog.show({
              range: opts,
              selected: selected == -1 ? 0 : selected,
              onAccept: (result: TextPickerResult) => {
                let dic = !dics ? undefined : dics.find(opt => {
                  if (opt.label && opt.label == result.value) {
                    return true
                  } else {
                    return false
                  }
                })
                field.value = dic ? dic.value : ''
              },
              onCancel: () => {

              },
              onChange: (value: TextPickerResult) => {

              }
            })
          })
      }
    }
    .margin({ left: 10, top: 10, bottom: 10 })
  }

  @Builder
  renderDatePicker() {
    Row() {
      Column() {
        TextInput({
          text: this.field.getDefaultDateString(),
          placeholder: this.field.placeholder ? this.field.placeholder : ''
        })
          .borderRadius(0)
          .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
          .enabled(false)
      }
      .width('70%')

      Column() {
        Button('选择')
          .height(30)
          .onClick(e => {
            let field = this.field
            DatePickerDialog.show({
              start: field.startDate ? field.startDate : new Date("1970-1-1"),
              end: field.endDate ? field.endDate : new Date("2100-12-31"),
              selected: field.getDefaultDate(),
              onAccept: (result: DatePickerResult) => {
                let date: Date = new Date();
                date.setFullYear(result.year, result.month, result.day)
                field.value = date
              },
              onCancel: () => {

              },
              onChange: (value: DatePickerResult) => {

              }
            })
          })
      }
    }
    .margin({ left: 10, top: 10, bottom: 10 })
  }

  @Builder
  renderTimePicker() {
    Row() {
      Column() {
        TextInput({
          text: this.field.getDefaultTimeString(),
          placeholder: this.field.placeholder ? this.field.placeholder : ''
        })
          .borderRadius(0)
          .width(this.field.width ? this.field.width : DEFAULT_FIELD_WIDTH)
          .enabled(false)
      }
      .width('70%')

      Column() {
        Button('选择')
          .height(30)
          .onClick(e => {
            let field = this.field
            TimePickerDialog.show({
              onAccept: (result: TimePickerResult) => {
                let date: Date = new Date();
                date.setHours(result.hour, result.minute)
                field.value = date
              },
              onCancel: () => {

              },
              onChange: (value: TimePickerResult) => {

              }
            })
          })
      }
    }
    .margin({ left: 10, top: 10, bottom: 10 })
  }

  /**
   * 显示表单录入项，支持的类型：
   * input：输入文本框
   * select：下拉选择框
   * @param item
   */
  @Builder
  renderField() {
    if (this.field.type == FieldType.input) {
      this.renderInput()
    }
    if (this.field.type == FieldType.number) {
      this.renderNumber()
    }
    if (this.field.type == FieldType.select) {
      this.renderSelect()
    }
    if (this.field.type == FieldType.password) {
      this.renderPwd()
    }
    if (this.field.type == FieldType.email) {
      this.renderEmail()
    }
    if (this.field.type == FieldType.phoneNumber) {
      this.renderPhoneNumber()
    }
    if (this.field.type == FieldType.textArea) {
      this.renderTextArea()
    }
    if (this.field.type == FieldType.checkbox) {
      this.renderCheckBox()
    }
    if (this.field.type == FieldType.radio) {
      this.renderRadio()
    }
    if (this.field.type == FieldType.textPicker) {
      this.renderTextPicker()
    }
    if (this.field.type == FieldType.datePicker) {
      this.renderDatePicker()
    }
    if (this.field.type == FieldType.timePicker) {
      this.renderTimePicker()
    }
  }

  build() {
    this.renderField()
  }
}

/**
 * Form组件
 */
@Component
export struct FormComp {
  @ObjectLink form: Form;

  aboutToAppear() {

  }

  build() {
    Column() {
      if (this.form && this.form.fieldList) {
        //生成表单项
        List() {
          ForEach(this.form.fieldList, (item: FormField, index: number) => {
            ListItem() {
              Row() {
                Column() {
                  Row() {
                    if (item.required) {
                      Text('*').fontColor($r('sys.color.ohos_id_color_warning')).margin({ left: 5 })
                    } else {
                      Text(' ').margin({ left: 5 })
                    }
                    Text(item.label)
                      .margin({ left: 5 })
                      .fontSize(item.labelStyle && item.labelStyle.fontSize ? item.labelStyle.fontSize :
                        DEFAULT_LABEL_FONT_SIZE)
                      .fontColor(item.labelStyle && item.labelStyle.fontColor ? item.labelStyle.fontColor :
                        DEFAULT_FONT_COLOR)
                      .fontWeight(item.labelStyle && item.labelStyle.fontWeight ? item.labelStyle.fontWeight :
                        DEFAULT_FONT_WEIGHT)
                  }
                }

                Column() {
                  FormFieldComp({ field: item })
                }
                .alignItems(HorizontalAlign.Start)
                .width('70%')
              }
              .width('100%')
              .backgroundColor('#FFFFFF')
              .justifyContent(FlexAlign.SpaceBetween)
              .alignItems(VerticalAlign.Center)
            }
          })
        }
        .divider({
          strokeWidth: '0.5vp',
          color: $r('app.color.item_divider')
        })
        .width('100%')
        .height('90%')
        .margin({ left: 0, right: 0 })
      }
    }
    .width('100%')
  }
}

/**
 * 获取单选选中项
 * @param val
 * @param dic
 * @returns
 */
function setRadioCheckedOpt(optVal: string | undefined, fieldVal: string, dic?: Dic) {
  let opt = !dic || !dic.list ? undefined : dic.list.find(item => {
    if (item.value == fieldVal) {
      return true
    } else {
      return false
    }
  })
  if (!opt) {
    return false
  } else {
    if (optVal == opt.value) {
      return true
    } else {
      return false
    }
  }
}