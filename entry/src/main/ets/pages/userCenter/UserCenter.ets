/**
 * 文件名：UserCenter.ets
 * 功能说明：个人中心页面
 * 
 * 包含：
 * 1. 用户信息展示（显示当前登录用户）
 * 2. 用户头像选择（3x3网格，9张HTTP图片）
 * 3. 我的订单
 * 4. 我的服务
 * 5. 精选好物推荐
 * 6. 退出登录功能
 */

import GoodPick from '../../components/common/GoodPick'  // 精选好物组件
import { router } from '@kit.ArkUI'  // 路由
import { CURRENT_USER, ORDER_LIST, POINTS_DATA, USER_AVATAR } from '../../utils/constant'  // 常量
import { OrderInfo, OrderStatus } from '../order/OrderTypes'  // 订单类型
import { picker } from '@kit.CoreFileKit'  // 文件选择器

/**
 * 积分记录数据结构
 */
export interface PointRecord {
  id: string           // 记录ID
  userId: string       // 用户手机号
  points: number       // 积分数量
  source: string       // 来源（购买、签到、活动等）
  orderId?: string     // 关联订单ID（如果是购买获得）
  createTime: number   // 创建时间戳
  description: string  // 描述
}

@Component
struct UserCenter {
  @StorageLink(CURRENT_USER) currentUser: string = ''  // 当前登录用户
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []  // 订单列表
  @StorageLink(POINTS_DATA) pointsData: PointRecord[] = []  // 积分数据
  @StorageLink(USER_AVATAR) userAvatar: Record<string, string> = {}  // 用户头像（键为用户ID，值为头像 URL）
  @State showAvatarDialog: boolean = false  // 是否显示头像选择对话框
  @State currentAvatarPage: number = 0  // 当前显示的头像页码（每页9张）
  
  // 🎨 预设的头像 URL（HTTP 链接）- 您可以在这里添加更多头像
  private avatarOptions: string[] = [
    // 第1-9张（第1页）
    'http://gips3.baidu.com/it/u=2776647388,3101487920&fm=3074&app=3074&f=PNG?w=2048&h=2048',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103127823/428_428_7F3ABE0EB2CA88C3DE3A8B7C93C1A8F6mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103127854/428_428_AB79A3D73B40B5B3A84D2B9FF9C81B59mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103126949/428_428_CDADE5C4D2E88FB8ECD46063ECE68BB8mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103126932/428_428_4A48F89CBED98EB69A1E0F83DA8D0B80mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132865/428_428_F0CEBF2FA25AB9FEDAEA9F66C30CD2D6mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132827/428_428_02FE3464E2D79FCAB4BAB3E8CDA8E3C3mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132834/428_428_48BF60E7049F82A8D39D1D7EBB0A1F14mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132841/428_428_F29A22CEBE9EA3EDF5E5E31F11025CF1mp.png',
    // 第10-18张（第2页）- 您可以继续添加更多头像URL
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103127830/428_428_B5DD3B7F70DF79C3B7E11C90EEB12988mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103127823/428_428_7F3ABE0EB2CA88C3DE3A8B7C93C1A8F6mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103127854/428_428_AB79A3D73B40B5B3A84D2B9FF9C81B59mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103126949/428_428_CDADE5C4D2E88FB8ECD46063ECE68BB8mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/gbom/6942103126932/428_428_4A48F89CBED98EB69A1E0F83DA8D0B80mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132865/428_428_F0CEBF2FA25AB9FEDAEA9F66C30CD2D6mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132827/428_428_02FE3464E2D79FCAB4BAB3E8CDA8E3C3mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132834/428_428_48BF60E7049F82A8D39D1D7EBB0A1F14mp.png',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202409/gbom/6942103132841/428_428_F29A22CEBE9EA3EDF5E5E31F11025CF1mp.png'
  ]
  
  /**
   * 获取当前用户的头像 URL
   */
  getCurrentUserAvatar(): string {
    if (!this.currentUser) {
      return ''  // 未登录，返回空
    }
    return this.userAvatar[this.currentUser] || ''  // 返回用户头像，如果没有则返回空
  }
  
  /**
   * 获取当前页显示的头像列表（每页9张）
   */
  getCurrentPageAvatars(): string[] {
    const startIndex = this.currentAvatarPage * 9  // 每页9张，计算起始索引
    const endIndex = startIndex + 9  // 计算结束索引
    return this.avatarOptions.slice(startIndex, endIndex)  // 返回当前页的9张头像
  }
  
  /**
   * 获取总页数
   */
  getTotalPages(): number {
    return Math.ceil(this.avatarOptions.length / 9)  // 向上取整，计算总页数
  }
  
  /**
   * 刷新头像（切换到下一页）
   */
  refreshAvatars() {
    const totalPages = this.getTotalPages()  // 获取总页数
    this.currentAvatarPage = (this.currentAvatarPage + 1) % totalPages  // 循环切换页码
  }
  
  /**
   * 选择本地图片
   */
  async selectLocalImage() {
    try {
      // 创建图片选择器
      const photoSelectOptions = new picker.PhotoSelectOptions()
      photoSelectOptions.MIMEType = picker.PhotoViewMIMETypes.IMAGE_TYPE  // 只选择图片
      photoSelectOptions.maxSelectNumber = 1  // 最多选择1张
      
      const photoPicker = new picker.PhotoViewPicker()
      
      // 打开图片选择器
      const selectResult = await photoPicker.select(photoSelectOptions)
      
      if (selectResult && selectResult.photoUris && selectResult.photoUris.length > 0) {
        const imageUri = selectResult.photoUris[0]  // 获取选中的图片URI
        
        // 更新用户头像
        if (this.currentUser) {
          let newAvatarData: Record<string, string> = {}
          // 复制现有数据
          let keys = Object.keys(this.userAvatar)
          for (let i = 0; i < keys.length; i++) {
            let key = keys[i]
            newAvatarData[key] = this.userAvatar[key]
          }
          // 保存本地图片URI
          newAvatarData[this.currentUser] = imageUri
          this.userAvatar = newAvatarData
          this.showAvatarDialog = false  // 关闭对话框
          this.currentAvatarPage = 0  // 重置页码
          
          AlertDialog.show({
            title: '成功',
            message: '头像上传成功！',
            confirm: { value: '确定', action: () => {} }
          })
        }
      }
    } catch (err) {
      console.error('选择图片失败:', JSON.stringify(err))
      AlertDialog.show({
        title: '错误',
        message: `图片选择失败：${err.message || '未知错误'}`,
        confirm: { value: '确定', action: () => {} }
      })
    }
  }
  
  /**
   * 选择头像
   */
  selectAvatar(avatarUrl: string) {
    if (this.currentUser) {
      // 更新用户头像（使用数组操作代替对象扩展）
      let newAvatarData: Record<string, string> = {}
      // 复制现有数据
      let keys = Object.keys(this.userAvatar)
      for (let i = 0; i < keys.length; i++) {
        let key = keys[i]
        newAvatarData[key] = this.userAvatar[key]
      }
      // 更新当前用户的头像
      newAvatarData[this.currentUser] = avatarUrl
      this.userAvatar = newAvatarData
      this.showAvatarDialog = false  // 关闭对话框
      this.currentAvatarPage = 0  // 重置页码
    }
  }
  
  /**
   * 获取用户总积分
   */
  getTotalPoints(): number {
    return this.pointsData
      .filter(record => record.userId === this.currentUser)
      .reduce((total, record) => total + record.points, 0)
  }
  
  /**
   * 退出登录方法
   */
  handleLogout() {
    AlertDialog.show({
      title: '提示',
      message: '确定要退出登录吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确定',
        action: () => {
          this.currentUser = ''  // 清空当前用户
        }
      }
    })
  }
  
  /**
   * 获取指定状态的订单数量
   */
  getOrderCount(status: OrderStatus): number {
    return this.orderList.filter(order => 
      order.userId === this.currentUser && order.status === status
    ).length
  }
  
  /**
   * 跳转到订单列表
   */
  goToOrderList(status?: OrderStatus) {
    // 待付款跳转到专门的待付款页面
    if (status === OrderStatus.PENDING_PAYMENT) {
      router.pushUrl({
        url: 'pages/order/PendingPayment'
      })
      return
    }
    
    // 待收货跳转到专门的待收货页面
    if (status === OrderStatus.PENDING_DELIVERY) {
      router.pushUrl({
        url: 'pages/order/PendingDelivery'
      })
      return
    }
    
    // 待评价跳转到专门的待评价页面
    if (status === OrderStatus.PENDING_REVIEW) {
      router.pushUrl({
        url: 'pages/order/PendingReview'
      })
      return
    }
    
    // 其他状态跳转到通用订单列表
    router.pushUrl({
      url: 'pages/order/OrderList',
      params: { status: status }
    })
  }
  
  build() {
    // 根容器，包含所有内容
    Column() {
      // 添加 Scroll 组件使页面可滚动
      Scroll() {
        Column() {
      // 顶部设置和消息图标
      Row({ space: 12 }) {
        Image($r('app.media.ic_public_settings'))  // 设置
          .width(25)
          .onClick(() => {
            router.pushUrl({ url: 'pages/user/SettingsPage' })
          })
        Image($r('app.media.ic_public_comments'))  // 消息
          .width(25)
          .onClick(() => {
            router.pushUrl({ url: 'pages/user/CustomerServicePage' })
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.End)
      .margin({ right: 20, top: 15 })

      // 用户基础信息
      Row() {
        // 用户头像（可点击更换）
        Stack() {
          if (this.getCurrentUserAvatar()) {
            // 显示用户选择的头像（HTTP 图片）
            Image(this.getCurrentUserAvatar())
              .width(60)
              .height(60)
              .borderRadius(30)
              .objectFit(ImageFit.Cover)
          } else {
            // 默认头像
            Image($r('app.media.ic_header_logo'))
              .width(60)
              .height(60)
              .borderRadius(30)
          }
          
          // 只有登录后才显示编辑图标
          if (this.currentUser) {
            // 使用文字图标代替相机图标
            Text('📷')
              .fontSize(16)
              .padding(4)
              .backgroundColor('rgba(0, 0, 0, 0.5)')
              .borderRadius(10)
              .position({ x: 40, y: 40 })
          }
        }
        .width(60)
        .height(60)
        .margin({ left: 20, right: 10 })
        .onClick(() => {
          // 只有登录后才能选择头像
          if (this.currentUser) {
            this.showAvatarDialog = true
          }
        })
                
        // 根据登录状态显示不同内容
        if (this.currentUser) {
          // 已登录：显示手机号
          Column() {
            Text(this.currentUser)
              .fontWeight(600)
              .fontSize(16)
            Text('点击头像更换')
              .fontSize(12)
              .fontColor('#666')
              .margin({ top: 5 })
          }
          .alignItems(HorizontalAlign.Start)
        } else {
          // 未登录：显示登录按钮
          Text('登录/注册')
            .fontWeight(600)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/login/Login'
              })
            })
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.Start)
      .alignItems(VerticalAlign.Top)

      // 积分/优惠券/优购码等信息（3列）
      Row() {
        // 积分
        Column() {
          Text(this.currentUser ? this.getTotalPoints().toString() : '--')
            .fontColor('#666')
            .fontSize(16)
            .fontWeight(600)
          Row() {
            Image($r('app.media.ic_points'))
              .width(14)
              .height(14)
              .margin({ right: 3 })
            Text('积分').fontSize(12).fontColor('#666')
            Image($r('app.media.ic_public_arrow_right')).width(10).fillColor('#666')
          }
        }
        .layoutWeight(1)
        .onClick(() => {
          if (this.currentUser) {
            router.pushUrl({ url: 'pages/user/PointsPage' })
          }
        })

        // 优惠券
        Column() {
          Text('--').fontColor('#666')
          Row() {
            Image($r('app.media.ic_coupon'))
              .width(14)
              .height(14)
              .margin({ right: 3 })
            Text('优惠券').fontSize(12).fontColor('#666')
            Image($r('app.media.ic_public_arrow_right')).width(10).fillColor('#666')
          }
        }
        .layoutWeight(1)
        .onClick(() => {
          if (this.currentUser) {
            router.pushUrl({ url: 'pages/user/CouponPage' })
          }
        })

        // 优购码
        Column() {
          Text('--').fontColor('#666')
          Row() {
            Image($r('app.media.ic_shopping_code'))
              .width(14)
              .height(14)
              .margin({ right: 3 })
            Text('优购码').fontSize(12).fontColor('#666')
            Image($r('app.media.ic_public_arrow_right')).width(10).fillColor('#666')
          }
        }
        .layoutWeight(1)
        .onClick(() => {
          if (this.currentUser) {
            router.pushUrl({ url: 'pages/user/ShoppingCodePage' })
          }
        })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 20, bottom: 20 })
      .backgroundColor('#fff')
      .borderRadius(10)
      .margin({ top: 20, left: 15, right: 15 })

      // 我的订单
      Column() {
        // 标题行
        Row() {
          Text('我的订单')
            .fontSize(16)
            .fontWeight(600)
          Blank()
          Row() {
            Text('全部订单')
              .fontSize(12)
              .fontColor('#666')
            Image($r('app.media.ic_public_arrow_right'))
              .width(12)
              .fillColor('#666')
          }
          .onClick(() => {
            this.goToOrderList()
          })
        }
        .width('100%')
        .padding({ left: 15, right: 15, top: 15, bottom: 10 })

        // 订单状态图标
        Row() {
          // 待付款
          Column({ space: 5 }) {
            Badge({
              count: this.getOrderCount(OrderStatus.PENDING_PAYMENT),
              position: BadgePosition.RightTop,
              style: { badgeSize: 16, badgeColor: '#cf0a2c' }
            }) {
              Image($r('app.media.ic_order_pending_payment'))
                .width(35)
                .height(35)
            }
            Text('待付款').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            this.goToOrderList(OrderStatus.PENDING_PAYMENT)
          })

          // 待发货
          Column({ space: 5 }) {
            Badge({
              count: this.getOrderCount(OrderStatus.PENDING_DELIVERY),
              position: BadgePosition.RightTop,
              style: { badgeSize: 16, badgeColor: '#cf0a2c' }
            }) {
              Image($r('app.media.ic_order_pending_delivery'))
                .width(35)
                .height(35)
            }
            Text('待发货').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            this.goToOrderList(OrderStatus.PENDING_DELIVERY)
          })

          // 待收货
          Column({ space: 5 }) {
            Badge({
              count: this.getOrderCount(OrderStatus.PENDING_DELIVERY),
              position: BadgePosition.RightTop,
              style: { badgeSize: 16, badgeColor: '#cf0a2c' }
            }) {
              Image($r('app.media.ic_order_recycling'))
                .width(35)
                .height(35)
            }
            Text('待收货').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            this.goToOrderList(OrderStatus.PENDING_DELIVERY)
          })

          // 待评价
          Column({ space: 5 }) {
            Badge({
              count: this.getOrderCount(OrderStatus.PENDING_REVIEW),
              position: BadgePosition.RightTop,
              style: { badgeSize: 16, badgeColor: '#cf0a2c' }
            }) {
              Image($r('app.media.ic_order_pending_review'))
                .width(35)
                .height(35)
            }
            Text('待评价').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            this.goToOrderList(OrderStatus.PENDING_REVIEW)
          })

          // 退换/售后
          Column({ space: 5 }) {
            Image($r('app.media.ic_order_refunding'))
              .width(35)
              .height(35)
            Text('退换/售后').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            router.pushUrl({ url: 'pages/service/ServicePage', params: { serviceType: 'refund' } })
          })
        }
        .width('100%')
        .padding({ left: 15, right: 15, top: 10, bottom: 15 })
      }
      .width('100%')
      .backgroundColor('#fff')
      .borderRadius(10)
      .margin({ top: 15, left: 15, right: 15 })

      // 我的服务
      Column() {
        Row() {
          Column({ space: 5 }) {
            Image($r('app.media.ic_service_official'))
              .width(35)
              .height(35)
            Text('官方售后').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            router.pushUrl({ 
              url: 'pages/service/ServicePage', 
              params: { serviceType: 'official', title: '官方售后' } 
            })
          })

          Column({ space: 5 }) {
            Image($r('app.media.ic_service_store'))
              .width(35)
              .height(35)
            Text('服务商店').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            router.pushUrl({ 
              url: 'pages/service/ServicePage', 
              params: { serviceType: 'store', title: '服务商店' } 
            })
          })

          Column({ space: 5 }) {
            Image($r('app.media.ic_service_trade'))
              .width(35)
              .height(35)
            Text('保值换新').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            router.pushUrl({ url: 'pages/service/ServicePage', params: { serviceType: 'trade', title: '保值换新' } })
          })

          Column({ space: 5 }) {
            Image($r('app.media.ic_service_repair'))
              .width(35)
              .height(35)
            Text('我要维修').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
          .onClick(() => {
            router.pushUrl({ url: 'pages/user/CustomerServicePage' })
          })

          Column({ space: 5 }) {
            Image($r('app.media.ic_shopping_code'))
              .width(35)
              .height(35)
            Text('价保申请').fontSize(12).fontColor('#333')
          }
          .layoutWeight(1)
        }
        .width('100%')
        .padding(15)
      }
      .width('100%')
      .backgroundColor('#fff')
      .borderRadius(10)
      .margin({ top: 15, left: 15, right: 15 })

      // 精选好物
      GoodPick()
        .margin({ left: 15, right: 15 })
    }
    .backgroundColor($r('app.color.main_bg'))
  }
  .scrollBar(BarState.Off)  // 隐藏滚动条
  .width('100%')
  .height('100%')
  
  // 头像选择对话框
  if (this.showAvatarDialog) {
    Column() {
      // 遮罩层
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0, 0, 0, 0.5)')
        .onClick(() => {
          this.showAvatarDialog = false
        })
      
      // 对话框内容
      Column() {
        // 标题行（包含标题和刷新按钮）
        Row() {
          Text('选择头像')
            .fontSize(18)
            .fontWeight(700)
          
          Blank()  // 占位，将刷新按钮推到右侧
          
          // 刷新按钮
          Row({ space: 5 }) {
            Image($r('app.media.refresh'))
              .width(20)
              .height(20)
              .fillColor('#666')
            Text(`${this.currentAvatarPage + 1}/${this.getTotalPages()}`)
              .fontSize(12)
              .fontColor('#666')
          }
          .padding({ left: 10, right: 10, top: 5, bottom: 5 })
          .backgroundColor('#f5f5f5')
          .borderRadius(15)
          .onClick(() => {
            this.refreshAvatars()  // 刷新头像
          })
        }
        .width('90%')
        .margin({ top: 20, bottom: 15 })
        
        // 3x3 网格布局显示当前页的头像选项
        Grid() {
          ForEach(this.getCurrentPageAvatars(), (avatarUrl: string, index: number) => {
            GridItem() {
              Image(avatarUrl)
                .width(80)
                .height(80)
                .borderRadius(40)
                .objectFit(ImageFit.Cover)
                .border({
                  width: this.getCurrentUserAvatar() === avatarUrl ? 3 : 0,
                  color: '#cf0a2c'
                })
                .onClick(() => {
                  this.selectAvatar(avatarUrl)  // 选择头像
                })
                .alt($r('app.media.ic_header_logo'))  // 图片加载失败时显示默认头像
            }
          })
        }
        .columnsTemplate('1fr 1fr 1fr')  // 3x3九宫格布局
        .rowsGap(15)  // 行间距
        .columnsGap(15)  // 列间距
        .width('90%')
        .height(300)
        .margin({ bottom: 20 })
        
        // 页码指示器和提示文字
        Text(`共 ${this.avatarOptions.length} 个头像，点击刷新按钮查看更多`)
          .fontSize(12)
          .fontColor('#999')
          .margin({ bottom: 15 })
        
        // 上传图片按钮（实现本地图片选择）
        Button('上传本地图片')
          .width('90%')
          .height(44)
          .fontSize(16)
          .backgroundColor('#cf0a2c')
          .margin({ bottom: 15 })
          .onClick(() => {
            this.selectLocalImage()  // 调用本地图片选择方法
          })
        
        // 取消按钮
        Button('取消')
          .width('90%')
          .height(44)
          .fontSize(16)
          .fontColor('#666')
          .backgroundColor('#f5f5f5')
          .margin({ bottom: 20 })
          .onClick(() => {
            this.showAvatarDialog = false  // 关闭对话框
            this.currentAvatarPage = 0  // 重置页码
          })
      }
      .width('90%')
      .backgroundColor('#fff')
      .borderRadius(15)
      .position({ x: '5%', y: '15%' })
    }                        // Column(对话框外层)结束
    .width('100%')
    .height('100%')
    .position({ x: 0, y: 0 })
    .zIndex(999)
  }                          // if (this.showAvatarDialog) 结束
  }                          // Column(根容器)结束
}                            // build 方法结束
}                            // struct UserCenter 结束

export default UserCenter
