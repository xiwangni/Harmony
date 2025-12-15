/**
 * 文件名：ForgotPassword.ets
 * 功能说明：忘记密码页面
 * 
 * 功能：
 * 1. 验证手机号是否已注册
 * 2. 如果未注册，提示是否注册
 * 3. 如果已注册，允许修改密码
 * 4. 密码强度校验（6-20位，包含数字、英文、特殊字符）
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
struct ForgotPassword {
  @State phone: string = ''              // 手机号
  @State newPassword: string = ''        // 新密码
  @State confirmPassword: string = ''    // 确认密码
  @State phoneError: string = ''         // 手机号错误提示
  @State passwordError: string = ''      // 密码错误提示
  @State confirmError: string = ''       // 确认密码错误提示
  @State step: number = 1                // 当前步骤：1-输入手机号，2-输入新密码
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
    if (this.confirmPassword !== this.newPassword) {
      this.confirmError = '两次输入的密码不一致'
      return false
    }
    this.confirmError = ''
    return true
  }

  /**
   * 检查手机号是否已注册
   */
  findUserByPhone(phone: string): number {
    return this.userList.findIndex(user => user.phone === phone)
  }

  /**
   * 验证手机号
   */
  handleVerifyPhone() {
    if (!this.validatePhone(this.phone)) {
      return
    }

    const userIndex = this.findUserByPhone(this.phone)
    
    if (userIndex === -1) {
      // 用户不存在，提示是否注册
      AlertDialog.show({
        title: '用户不存在',
        message: '该手机号未注册，是否前往注册？',
        primaryButton: {
          value: '取消',
          action: () => {}
        },
        secondaryButton: {
          value: '去注册',
          action: () => {
            router.pushUrl({
              url: 'pages/login/Register'
            })
          }
        }
      })
    } else {
      // 用户存在，进入下一步
      this.step = 2
    }
  }

  /**
   * 重置密码
   */
  handleResetPassword() {
    // 校验密码
    const isPasswordValid = this.validatePassword(this.newPassword)
    const isConfirmValid = this.validateConfirmPassword()

    if (!isPasswordValid || !isConfirmValid) {
      return
    }

    // 查找用户并更新密码
    const userIndex = this.findUserByPhone(this.phone)
    if (userIndex !== -1) {
      this.userList[userIndex].password = this.newPassword
      
      // 提示修改成功
      AlertDialog.show({
        title: '密码修改成功',
        message: '您的密码已成功修改，请使用新密码登录',
        confirm: {
          value: '确定',
          action: () => {
            router.back()
          }
        }
      })
    }
  }

  build() {
    Column() {
      // 顶部导航
      Navigate() {
        Text('忘记密码')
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
        Text(this.step === 1 ? '找回密码' : '设置新密码')
          .fontSize(25)
          .fontWeight(900)
          .margin({ top: 20, bottom: 5 })
        
        // 副标题
        Text(this.step === 1 ? '请输入您注册时使用的手机号' : '请设置您的新密码')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 50 })

        if (this.step === 1) {
          // 步骤1：输入手机号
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
          .margin({ bottom: 30 })

          // 下一步按钮
          Button('下一步')
            .width('100%')
            .onClick(() => {
              this.handleVerifyPhone()
            })
            .margin({ bottom: 15 })
        } else {
          // 步骤2：输入新密码
          Column() {
            // 新密码输入
            Column() {
              TextInput({
                placeholder: '请输入新密码（6-20位，含数字、字母、特殊字符）'
              })
                .type(InputType.Password)
                .maxLength(20)
                .onChange((value: string) => {
                  this.newPassword = value
                  if (this.passwordError) {
                    this.validatePassword(value)
                  }
                })
                .onBlur(() => {
                  this.validatePassword(this.newPassword)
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
                placeholder: '请再次输入新密码'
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

            // 确认按钮
            Button('确认修改')
              .width('100%')
              .onClick(() => {
                this.handleResetPassword()
              })
              .margin({ bottom: 15 })
          }
        }
        
        // 返回登录
        Text('返回登录')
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
