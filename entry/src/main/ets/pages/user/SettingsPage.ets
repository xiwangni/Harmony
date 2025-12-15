/**
 * 文件名：SettingsPage.ets
 * 功能说明：设置页面
 * 包含：账号管理、隐私设置、通用设置、关于我们
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, USER_LIST } from '../../utils/constant'

/**
 * 用户信息类型
 */
interface UserInfo {
  phone: string      // 手机号
  password: string   // 密码
}

@Entry
@Component
struct SettingsPage {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(USER_LIST) userList: UserInfo[] = []
  @State newPhone: string = ''
  @State phoneError: string = ''
  
  /**
   * 修改密码
   */
  changePassword() {
    router.pushUrl({
      url: 'pages/login/ForgotPassword'
    })
  }
  
  /**
   * 修改手机号
   */
  changePhone() {
    AlertDialog.show({
      title: '修改手机号',
      message: '请输入新的手机号',
      confirm: {
        value: '取消',
        action: () => {}
      },
      cancel: () => {},
      alignment: DialogAlignment.Center,
      gridCount: 4,
      offset: { dx: 0, dy: -20 }
    })
    
    // 使用自定义对话框
    this.showChangePhoneDialog()
  }
  
  /**
   * 显示修改手机号对话框
   */
  showChangePhoneDialog() {
    // 注：这里简化实现，实际应该使用CustomDialog
    AlertDialog.show({
      title: '修改手机号',
      message: '该功能需要输入旧手机号验证码和新手机号验证码。\n\n为简化演示，当前版本暂未开放此功能。\n\n如需修改手机号，请联系客服：400-xxx-xxxx',
      confirm: {
        value: '确定',
        action: () => {}
      }
    })
  }
  
  /**
   * 退出登录
   */
  logout() {
    AlertDialog.show({
      title: '退出登录',
      message: '确定要退出登录吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确定',
        action: () => {
          this.currentUser = ''
          router.back()
        }
      }
    })
  }
  
  /**
   * 清除缓存
   */
  clearCache() {
    AlertDialog.show({
      title: '清除缓存',
      message: '确定要清除缓存吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确定',
        action: () => {
          AlertDialog.show({
            title: '提示',
            message: '缓存已清除',
            confirm: { value: '确定', action: () => {} }
          })
        }
      }
    })
  }
  
  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Image($r('app.media.ic_public_back'))
          .width(24)
          .fillColor('#333')
          .onClick(() => {
            router.back()
          })
        Text('设置')
          .fontSize(18)
          .fontWeight(600)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        // 占位，保持标题居中
        Text().width(24)
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { bottom: 1 }, color: '#f0f0f0' })
      
      // 设置列表
      List() {
        // 账号管理
        ListItemGroup({ header: this.groupHeader('账号管理') }) {
          ListItem() {
            this.settingItem('修改密码', () => {
              // 跳转到忘记密码页面，复用修改密码功能
              router.pushUrl({
                url: 'pages/login/ForgotPassword'
              })
            })
          }
          
          ListItem() {
            this.settingItem('修改手机号', () => {
              // 提示修改手机号需要验证，暂未开放
              AlertDialog.show({
                title: '修改手机号',
                message: '该功能需要输入旧手机号验证码和新手机号验证码。\n\n为简化演示,当前版本暂未开放此功能。\n\n如需修改手机号，请联系客服：400-xxx-xxxx',
                confirm: { value: '确定', action: () => {} }
              })
            })
          }
        }
        
        // 隐私设置
        ListItemGroup({ header: this.groupHeader('隐私设置') }) {
          ListItem() {
            this.settingItem('隐私政策', () => {
              AlertDialog.show({
                title: '隐私政策',
                message: '我们非常重视您的隐私保护...',
                confirm: { value: '确定', action: () => {} }
              })
            })
          }
          
          ListItem() {
            this.settingItem('用户协议', () => {
              AlertDialog.show({
                title: '用户协议',
                message: '欢迎使用华为商城...',
                confirm: { value: '确定', action: () => {} }
              })
            })
          }
        }
        
        // 通用设置
        ListItemGroup({ header: this.groupHeader('通用设置') }) {
          ListItem() {
            this.settingItem('消息推送', () => {
              AlertDialog.show({
                title: '提示',
                message: '功能开发中',
                confirm: { value: '确定', action: () => {} }
              })
            })
          }
          
          ListItem() {
            this.settingItem('清除缓存', () => {
              this.clearCache()
            })
          }
        }
        
        // 关于我们
        ListItemGroup({ header: this.groupHeader('关于我们') }) {
          ListItem() {
            this.settingItem('当前版本', () => {}, 'v1.0.0', false)
          }
          
          ListItem() {
            this.settingItem('检查更新', () => {
              AlertDialog.show({
                title: '检查更新',
                message: '当前已是最新版本',
                confirm: { value: '确定', action: () => {} }
              })
            })
          }
          
          ListItem() {
            this.settingItem('关于华为', () => {
              AlertDialog.show({
                title: '关于华为',
                message: '华为技术有限公司成立于1987年...',
                confirm: { value: '确定', action: () => {} }
              })
            })
          }
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
      
      // 退出登录按钮
      if (this.currentUser) {
        Button('退出登录')
          .fontSize(16)
          .fontColor('#cf0a2c')
          .backgroundColor('#fff')
          .width('90%')
          .height(50)
          .margin({ top: 20, bottom: 20 })
          .onClick(() => {
            this.logout()
          })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
  
  /**
   * 分组标题组件
   */
  @Builder
  groupHeader(title: string) {
    Row() {
      Text(title)
        .fontSize(14)
        .fontColor('#999')
        .padding({ left: 15, top: 15, bottom: 8 })
    }
    .width('100%')
    .backgroundColor('#f5f5f5')
  }
  
  /**
   * 设置项组件
   */
  @Builder
  settingItem(
    title: string, 
    onClick?: () => void, 
    value?: string, 
    showArrow: boolean = true
  ) {
    Row() {
      Text(title)
        .fontSize(15)
        .fontColor('#333')
      
      Blank()
      
      if (value) {
        Text(value)
          .fontSize(14)
          .fontColor('#999')
          .margin({ right: showArrow ? 5 : 0 })
      }
      
      if (showArrow) {
        Image($r('app.media.ic_public_arrow_right'))
          .width(18)
          .fillColor('#999')
      }
    }
    .width('100%')
    .height(50)
    .padding({ left: 15, right: 15 })
    .backgroundColor('#fff')
    .border({ width: { bottom: 1 }, color: '#f0f0f0' })
    .onClick(() => {
      if (onClick) {
        onClick()
      }
    })
  }
}
