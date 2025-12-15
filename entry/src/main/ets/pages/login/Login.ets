/**
 * 文件名：Login.ets  
 * 功能说明：登录页面
 * 
 * 特点：
 * 1. 双登录模式切换（短信验证码/密码登录）
 * 2. 国家地区选择
 * 3. 接收路由参数回显国家
 * 4. 手机号合法性校验
 * 5. 密码强度校验（6-20位，包含数字、字母、特殊字符）
 * 6. 登录验证（手机号和密码匹配）
 * 7. 支持注册和忘记密码跳转
 */

import { router } from '@kit.ArkUI';
import { USER_LIST, CURRENT_USER } from '../../utils/constant';

// 路由参数类型
interface ParamsType {
  label: string  // 国家地区标签
}

// 用户信息类型
interface UserInfo {
  phone: string      // 手机号
  password: string   // 密码
}

@Entry
@Component
struct Login {
  @State message: string = '登录帐号以使用云空间、应用市场及更多服务';
  @State isCodeLoginShow: boolean = true  // true=短信登录，false=密码登录
  @State addressLabel: string = '中国 +86'  // 当前选中的国家地区
  @State phone: string = ''  // 手机号
  @State password: string = ''  // 密码
  @State phoneError: string = ''  // 手机号错误提示
  @State passwordError: string = ''  // 密码错误提示
  @StorageLink(USER_LIST) userList: UserInfo[] = []  // 用户列表
  @StorageLink(CURRENT_USER) currentUser: string = ''  // 当前登录用户
  title: string = '华为帐号'

  /**
   * 校验手机号格式
   * 规则：11位数字，以1开头
   */
  validatePhone(phone: string): boolean {
    const phoneReg = /^1[3-9]\d{9}$/
    if (!phone) {
      this.phoneError = '请输入手机号'
      return false
    }
    if (!phoneReg.test(phone)) {
      this.phoneError = '请输入正确的手机号'
      return false
    }
    this.phoneError = ''
    return true
  }

  /**
   * 校验密码强度
   * 规则：6-20位，必须包含数字、英文字母、特殊字符
   */
  validatePassword(password: string): boolean {
    if (!password) {
      this.passwordError = '请输入密码'
      return false
    }
    if (password.length < 6 || password.length > 20) {
      this.passwordError = '密码长度为6-20位'
      return false
    }
    
    // 检查是否包含数字
    const hasNumber = /\d/.test(password)
    // 检查是否包含字母
    const hasLetter = /[a-zA-Z]/.test(password)
    // 检查是否包含特殊字符
    const hasSpecial = /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)
    
    if (!hasNumber || !hasLetter || !hasSpecial) {
      this.passwordError = '密码必须包含数字、英文字母和特殊字符'
      return false
    }
    
    this.passwordError = ''
    return true
  }

  /**
   * 查找用户
   */
  findUser(phone: string): UserInfo | undefined {
    return this.userList.find(user => user.phone === phone)
  }

  /**
   * 密码登录处理
   */
  handlePasswordLogin() {
    // 校验手机号和密码
    const isPhoneValid = this.validatePhone(this.phone)
    const isPasswordValid = this.validatePassword(this.password)

    if (!isPhoneValid || !isPasswordValid) {
      return
    }

    // 查找用户
    const user = this.findUser(this.phone)
    
    if (!user) {
      this.phoneError = '该手机号未注册，请先注册'
      return
    }

    // 验证密码
    if (user.password !== this.password) {
      this.passwordError = '密码错误，请重新输入'
      return
    }

    // 登录成功，保存当前用户
    this.currentUser = this.phone
    
    // 显示成功提示
    AlertDialog.show({
      title: '登录成功',
      message: `欢迎回来，${this.phone}`,
      confirm: {
        value: '确定',
        action: () => {
          // 跳转到首页的"我的"Tab（第5个Tab，索引为4）
          router.replaceUrl({
            url: 'pages/Index',
            params: { index: 4 }
          })
        }
      }
    })
  }

  // 页面显示时触发
  onPageShow(): void {
    if (router.getParams() !== undefined) {
      // 接收从CountryRegion页面返回的国家地区数据
      this.addressLabel = (router.getParams() as ParamsType).label
    }
  }

  build() {
    Column() {
      // Logo
      Image($r('app.media.ic_header_logo'))
        .width(50)
        .margin({ top: 30 })
      // 标题
      Text(this.title)
        .fontSize(25)
        .fontWeight(900)
        .margin({ top: 20, bottom: 5 })
      // 副标题
      Text(this.message)
        .fontSize(14)
        .fontColor('#666')
        .margin({ bottom: 50 })

      // 短信验证码登录
      if (this.isCodeLoginShow) Column() {
        // 国家地区选择
        Row() {
          Text('国家/地区')
            .fontColor('#666')
          Row() {
            Text(this.addressLabel)  // 显示当前选中的国家
              .fontColor('#666')
            Image($r('app.media.ic_public_arrow_right'))
              .width(20)
              .fillColor('#666')
          }
          .onClick(() => {
            // 跳转到国家地区选择页面
            router.pushUrl({
              url: 'pages/login/CountryRegion',
            })
          })
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
        .padding({ left: 10, right: 10 })
        .margin({ bottom: 20 })

        // 手机号输入
        Column() {
          TextInput({
            placeholder: '手机号'
          })
            .maxLength(20)
            .type(InputType.Number)
            .onChange((value: string) => {
              this.phone = value
              if (this.phoneError) {
                this.validatePhone(value)
              }
            })
            .onBlur(() => {
              this.validatePhone(this.phone)
            })
          
          if (this.phoneError) {
            Text(this.phoneError)
              .fontSize(12)
              .fontColor('#ff0000')
              .width('100%')
              .margin({ top: 5 })
          }
        }
        .alignItems(HorizontalAlign.Start)
        
        // 验证码输入
        Row({ space: 10 }) {
          TextInput({
            placeholder: '短信验证码'
          })
            .width('60%')
            .type(InputType.Number)
          Button('获取验证码')
            .buttonStyle(ButtonStyleMode.NORMAL)
            .onClick(() => {
              // 发送验证码逻辑（未实现）
            })
        }
        .margin({ top: 20, bottom: 30 })
        .width('100%')

        // 登录按钮（短信登录）
        Button('登录')
          .width('100%')
          .onClick(() => {
            // 短信验证码登录逻辑（未实现）
          })
          .margin({ bottom: 15 })
        
        // 切换到密码登录
        Text('密码登录')
          .fontColor('#007dff')
          .onClick(() => {
            this.isCodeLoginShow = false
          })
      }
      
      // 密码登录
      if (!this.isCodeLoginShow) Column() {
        // 手机号输入
        Column() {
          TextInput({
            placeholder: '手机号'
          })
            .maxLength(20)
            .type(InputType.Number)
            .onChange((value: string) => {
              this.phone = value
              if (this.phoneError) {
                this.validatePhone(value)
              }
            })
            .onBlur(() => {
              this.validatePhone(this.phone)
            })
          
          if (this.phoneError) {
            Text(this.phoneError)
              .fontSize(12)
              .fontColor('#ff0000')
              .width('100%')
              .margin({ top: 5 })
          }
        }
        .alignItems(HorizontalAlign.Start)
        
        // 密码输入
        Column() {
          TextInput({
            placeholder: '密码'
          })
            .type(InputType.Password)
            .margin({ top: 20, bottom: 30 })
            .onChange((value: string) => {
              this.password = value
              if (this.passwordError) {
                this.validatePassword(value)
              }
            })
            .onBlur(() => {
              this.validatePassword(this.password)
            })
          
          if (this.passwordError) {
            Text(this.passwordError)
              .fontSize(12)
              .fontColor('#ff0000')
              .width('100%')
              .margin({ top: 5 })
          }
        }
        .alignItems(HorizontalAlign.Start)
        
        // 切换链接和忘记密码
        Row() {
          Text('短信验证码登录')
            .fontColor('#007dff')
            .onClick(() => {
              this.isCodeLoginShow = true
            })
          Row() {
            Text('忘记密码')
              .fontColor('#007dff')
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/login/ForgotPassword'
                })
              })
          }
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
        .padding({ left: 10, right: 10 })
        .margin({ bottom: 25 })

        // 登录按钮（密码登录）
        Button('登录')
          .width('100%')
          .onClick(() => {
            this.handlePasswordLogin()
          })
          .margin({ bottom: 15 })
        
        // 注册按钮
        Button('注册账号')
          .width('100%')
          .buttonStyle(ButtonStyleMode.NORMAL)
          .onClick(() => {
            router.pushUrl({
              url: 'pages/login/Register'
            })
          })
          .margin({ bottom: 15 })
      }

      Blank()  // 占位，将底部内容推到最下方

      // 其他登录方式
      Text('其他方式登录')
        .fontColor('#666')
        .fontSize(14)
      Image($r('app.media.ic_public_comments'))
        .width(40)
        .border({
          width: 1,
          color: '#ccc'
        })
        .padding(10)
        .borderRadius(20)
        .margin({ top: 20, bottom: 20 })
      
      // 底部链接
      Row() {
        Text('遇到问题').fontColor('#007dff').fontSize(14)
        Divider()  // 竖线分隔
          .vertical(true)
          .height(20)
          .width(2)
          .color('#666')
          .margin({ left: 20, right: 20 })
        Text('用户协议').fontColor('#007dff').fontSize(14)
        Divider()
          .vertical(true)
          .height(20)
          .width(2)
          .color('#666')
          .margin({ left: 20, right: 20 })
        Text('隐私声明').fontColor('#007dff').fontSize(14)
      }
    }
    .width("100%")
    .height('100%')
    .padding(20)
  }
}
