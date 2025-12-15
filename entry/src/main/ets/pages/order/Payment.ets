/**
 * 文件名：Payment.ets
 * 功能说明：支付页面
 * 包含：支付方式选择（支付宝、微信）、订单信息展示、支付确认
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ORDER_LIST, POINTS_DATA } from '../../utils/constant'
import { OrderInfo, OrderStatus, PaymentMethod } from './OrderTypes'
import { PointRecord } from '../userCenter/UserCenter'

/**
 * 路由参数类型
 */
interface RouteParams {
  orderId: string  // 订单ID
}

@Entry
@Component
struct Payment {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @StorageLink(POINTS_DATA) pointsData: PointRecord[] = []  // 积分数据
  @State currentOrder: OrderInfo | null = null  // 当前订单
  @State selectedPayment: PaymentMethod = PaymentMethod.ALIPAY  // 选中的支付方式
  
  /**
   * 页面显示时触发
   */
  aboutToAppear() {
    // 获取路由参数
    const params = router.getParams() as RouteParams
    if (params && params.orderId) {
      // 查找订单
      const order = this.orderList.find(o => o.orderId === params.orderId)
      this.currentOrder = order || null
    }
  }
  
  /**
   * 生成随机ID
   */
  generateId(): string {
    return Date.now().toString() + Math.random().toString(36).substring(2, 9)
  }
  
  /**
   * 添加积分记录
   */
  addPointsRecord(orderId: string, orderAmount: number) {
    // 积分 = 订单金额（取整）
    const points = Math.floor(orderAmount)
    
    const newPointRecord: PointRecord = {
      id: this.generateId(),
      userId: this.currentUser,
      points: points,
      source: '购买',
      orderId: orderId,
      createTime: Date.now(),
      description: `购买商品获得${points}积分`
    }
    
    this.pointsData.push(newPointRecord)
  }
  
  /**
   * 确认支付
   */
  confirmPayment() {
    if (!this.currentOrder) {
      return
    }
    
    // 模拟支付成功，更新订单状态
    const orderIndex = this.orderList.findIndex(o => o.orderId === this.currentOrder!.orderId)
    if (orderIndex !== -1) {
      const oldOrder = this.orderList[orderIndex]
      const updatedOrder: OrderInfo = {
        orderId: oldOrder.orderId,
        userId: oldOrder.userId,
        items: oldOrder.items,
        address: oldOrder.address,
        totalPrice: oldOrder.totalPrice,
        status: OrderStatus.PENDING_DELIVERY,  // 更新为待收货
        createTime: oldOrder.createTime,
        payTime: Date.now(),  // 设置付款时间
        paymentMethod: this.selectedPayment  // 保存支付方式
      }
      this.orderList[orderIndex] = updatedOrder
      
      // 添加积分记录
      this.addPointsRecord(this.currentOrder.orderId, this.currentOrder.totalPrice)
    }
    
    AlertDialog.show({
      title: '支付成功',
      message: `已使用${this.selectedPayment}支付 ¥${this.currentOrder.totalPrice.toFixed(2)}`,
      confirm: {
        value: '查看订单',
        action: () => {
          // 跳转到待收货页面
          router.replaceUrl({
            url: 'pages/order/PendingDelivery'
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
        Text('收银台')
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
      
      if (this.currentOrder) {
        Scroll() {
          Column() {
            // 订单金额
            Column() {
              Text('订单金额')
                .fontSize(14)
                .fontColor('#666')
                .margin({ bottom: 10 })
              Text() {
                Span('¥').fontSize(20).fontColor('#333')
                Span(this.currentOrder.totalPrice.toFixed(2)).fontSize(32).fontColor('#333').fontWeight(600)
              }
            }
            .width('100%')
            .padding(20)
            .backgroundColor('#fff')
            .margin({ bottom: 10 })
            
            // 支付方式选择
            Column() {
              Text('支付方式')
                .fontSize(16)
                .fontWeight(600)
                .width('100%')
                .margin({ bottom: 15 })
              
              // 支付宝
              Row() {
                Image($r('app.media.ic_alipay'))
                  .width(40)
                  .height(40)
                  .margin({ right: 12 })
                
                Column() {
                  Text('支付宝')
                    .fontSize(16)
                    .fontWeight(500)
                  Text('推荐使用支付宝支付')
                    .fontSize(12)
                    .fontColor('#999')
                    .margin({ top: 4 })
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
                
                Radio({ value: PaymentMethod.ALIPAY, group: 'paymentGroup' })
                  .checked(this.selectedPayment === PaymentMethod.ALIPAY)
                  .onChange((isChecked: boolean) => {
                    if (isChecked) {
                      this.selectedPayment = PaymentMethod.ALIPAY
                    }
                  })
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#fafafa')
              .borderRadius(8)
              .margin({ bottom: 10 })
              .onClick(() => {
                this.selectedPayment = PaymentMethod.ALIPAY
              })
              
              // 微信支付
              Row() {
                Image($r('app.media.ic_wechat'))
                  .width(40)
                  .height(40)
                  .margin({ right: 12 })
                
                Column() {
                  Text('微信支付')
                    .fontSize(16)
                    .fontWeight(500)
                  Text('安全便捷的支付方式')
                    .fontSize(12)
                    .fontColor('#999')
                    .margin({ top: 4 })
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
                
                Radio({ value: PaymentMethod.WECHAT, group: 'paymentGroup' })
                  .checked(this.selectedPayment === PaymentMethod.WECHAT)
                  .onChange((isChecked: boolean) => {
                    if (isChecked) {
                      this.selectedPayment = PaymentMethod.WECHAT
                    }
                  })
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#fafafa')
              .borderRadius(8)
              .onClick(() => {
                this.selectedPayment = PaymentMethod.WECHAT
              })
            }
            .width('100%')
            .padding(15)
            .backgroundColor('#fff')
            .margin({ bottom: 10 })
            
            // 订单信息
            Column() {
              Text('订单信息')
                .fontSize(16)
                .fontWeight(600)
                .width('100%')
                .margin({ bottom: 15 })
              
              Row() {
                Text('订单号：')
                  .fontSize(14)
                  .fontColor('#666')
                Blank()
                Text(this.currentOrder.orderId)
                  .fontSize(14)
                  .fontColor('#333')
              }
              .width('100%')
              .margin({ bottom: 10 })
              
              Row() {
                Text('商品数量：')
                  .fontSize(14)
                  .fontColor('#666')
                Blank()
                Text(`${this.currentOrder.items.reduce((sum, item) => sum + item.quantity, 0)} 件`)
                  .fontSize(14)
                  .fontColor('#333')
              }
              .width('100%')
            }
            .width('100%')
            .padding(15)
            .backgroundColor('#fff')
            .margin({ bottom: 80 })
          }
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
        .backgroundColor('#f5f5f5')
        
        // 底部支付按钮
        Row() {
          Column() {
            Row() {
              Text('合计：').fontSize(14).fontColor('#333')
              Text() {
                Span('¥').fontSize(14).fontColor('#cf0a2c')
                Span(this.currentOrder.totalPrice.toFixed(2)).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
              }
            }
          }
          .alignItems(HorizontalAlign.End)
          .layoutWeight(1)
          
          Button('确认支付')
            .fontSize(16)
            .backgroundColor('#cf0a2c')
            .padding({ left: 30, right: 30 })
            .margin({ left: 15 })
            .onClick(() => {
              this.confirmPayment()
            })
        }
        .width('100%')
        .height(60)
        .padding({ left: 15, right: 15 })
        .backgroundColor('#fff')
        .border({ width: { top: 1 }, color: '#f0f0f0' })
      } else {
        // 订单不存在
        Column() {
          Text('订单不存在')
            .fontSize(16)
            .fontColor('#999')
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
  }
}
