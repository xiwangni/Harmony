/**
 * 文件名：Register.ets
 * 功能说明：用户注册页面
 * 
 * 功能：
 * 1. 手机号合法性校验（11位数字）
 * 2. 密码强度校验（6-20位，包含数字、英文、特殊字符）
 * 3. 确认密码校验
 * 4. 注册成功后返回登录页面
 */

import { router } from '@kit.ArkUI'
import Navigate from '../../components/common/Navigate'
import { USER_LIST } from '../../utils/constant'

// 用户信息类型
interface UserInfo {
  phone: string      // 手机号
  password: string   // 密码
}

@Entry
@Component
struct Register {
  @State phone: string = ''              // 手机号
  @State password: string = ''           // 密码
  @State confirmPassword: string = ''    // 确认密码
  @State phoneError: string = ''         // 手机号错误提示
  @State passwordError: string = ''      // 密码错误提示
  @State confirmError: string = ''       // 确认密码错误提示
  @StorageLink(USER_LIST) userList: UserInfo[] = []  // 用户列表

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
   * 校验确认密码
   */
  validateConfirmPassword(): boolean {
    if (!this.confirmPassword) {
      this.confirmError = '请再次输入密码'
      return false
    }
    if (this.confirmPassword !== this.password) {
      this.confirmError = '两次输入的密码不一致'
      return false
    }
    this.confirmError = ''
    return true
  }

  /**
   * 检查手机号是否已注册
   */
  isPhoneExists(phone: string): boolean {
    return this.userList.some(user => user.phone === phone)
  }

  /**
   * 注册处理
   */
  handleRegister() {
    // 校验所有输入
    const isPhoneValid = this.validatePhone(this.phone)
    const isPasswordValid = this.validatePassword(this.password)
    const isConfirmValid = this.validateConfirmPassword()

    if (!isPhoneValid || !isPasswordValid || !isConfirmValid) {
      return
    }

    // 检查手机号是否已注册
    if (this.isPhoneExists(this.phone)) {
      this.phoneError = '该手机号已注册，请直接登录'
      return
    }

    // 添加新用户
    this.userList.push({
      phone: this.phone,
      password: this.password
    })

    // 提示注册成功
    AlertDialog.show({
      title: '注册成功',
      message: '恭喜您注册成功，即将返回登录页面',
      confirm: {
        value: '确定',
        action: () => {
          router.back()
        }
      }
    })
  }

  build() {
    Column() {
      // 顶部导航
      Navigate() {
        Text('注册账号')
          .fontSize(22)
          .width('100%')
          .margin(20)
      }

      Column() {
        // Logo
        Image($r('app.media.ic_header_logo'))
          .width(50)
          .margin({ top: 30 })
        
        // 标题
        Text('注册华为帐号')
          .fontSize(25)
          .fontWeight(900)
          .margin({ top: 20, bottom: 5 })
        
        // 副标题
        Text('填写信息即可完成注册')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 50 })

        // 手机号输入
        Column() {
          TextInput({
            placeholder: '请输入手机号'
          })
            .maxLength(11)
            .type(InputType.PhoneNumber)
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
        .margin({ bottom: 20 })

        // 密码输入
        Column() {
          TextInput({
            placeholder: '请输入密码（6-20位，含数字、字母、特殊字符）'
          })
            .type(InputType.Password)
            .maxLength(20)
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
        .margin({ bottom: 20 })

        // 确认密码输入
        Column() {
          TextInput({
            placeholder: '请再次输入密码'
          })
            .type(InputType.Password)
            .maxLength(20)
            .onChange((value: string) => {
              this.confirmPassword = value
              if (this.confirmError) {
                this.validateConfirmPassword()
              }
            })
            .onBlur(() => {
              this.validateConfirmPassword()
            })
          
          if (this.confirmError) {
            Text(this.confirmError)
              .fontSize(12)
              .fontColor('#ff0000')
              .width('100%')
              .margin({ top: 5 })
          }
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ bottom: 30 })

        // 注册按钮
        Button('注册')
          .width('100%')
          .onClick(() => {
            this.handleRegister()
          })
          .margin({ bottom: 15 })
        
        // 返回登录
        Text('已有账号？返回登录')
          .fontColor('#007dff')
          .onClick(() => {
            router.back()
          })
      }
      .width('100%')
      .padding(20)
    }
    .width('100%')
    .height('100%')
  }
}
