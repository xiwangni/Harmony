/**
 * 文件名：PendingDelivery.ets
 * 功能说明：待收货页面
 * 包含：订单号、物流信息、商品信息展示
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ORDER_LIST } from '../../utils/constant'
import { OrderInfo, OrderStatus } from './OrderTypes'
import { CartItem } from '../product/ProductDetail'

@Entry
@Component
struct PendingDelivery {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  
  /**
   * 获取待收货订单列表
   */
  getPendingDeliveryOrders(): OrderInfo[] {
    return this.orderList.filter(order => 
      order.userId === this.currentUser && 
      order.status === OrderStatus.PENDING_DELIVERY
    ).sort((a, b) => b.createTime - a.createTime)
  }
  
  /**
   * 格式化时间
   */
  formatTime(timestamp: number): string {
    const date = new Date(timestamp)
    const year = date.getFullYear()
    const month = String(date.getMonth() + 1).padStart(2, '0')
    const day = String(date.getDate()).padStart(2, '0')
    const hours = String(date.getHours()).padStart(2, '0')
    const minutes = String(date.getMinutes()).padStart(2, '0')
    return `${year}-${month}-${day} ${hours}:${minutes}`
  }
  
  /**
   * 获取支付方式显示
   */
  getPaymentMethodDisplay(order: OrderInfo): string {
    // 如果有记录支付方式，则显示，否则默认显示支付宝
    return order.paymentMethod || '支付宝'
  }
  
  /**
   * 获取物流信息
   */
  getLogisticsInfo(order: OrderInfo): string {
    if (order.logisticsInfo) {
      return order.logisticsInfo
    }
    // 模拟物流信息
    return '您的订单已发货，正在配送中...'
  }
  
  /**
   * 确认收货
   */
  confirmReceipt(orderId: string) {
    AlertDialog.show({
      title: '确认收货',
      message: '确认已收到商品吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确认',
        action: () => {
          // 更新订单状态为待评价
          const orderIndex = this.orderList.findIndex(o => o.orderId === orderId)
          if (orderIndex !== -1) {
            const oldOrder = this.orderList[orderIndex]
            const updatedOrder: OrderInfo = {
              orderId: oldOrder.orderId,
              userId: oldOrder.userId,
              items: oldOrder.items,
              address: oldOrder.address,
              totalPrice: oldOrder.totalPrice,
              status: OrderStatus.PENDING_REVIEW,  // 更新为待评价
              createTime: oldOrder.createTime,
              payTime: oldOrder.payTime,
              deliveryTime: oldOrder.deliveryTime,
              receiveTime: Date.now()  // 设置收货时间
            }
            this.orderList[orderIndex] = updatedOrder
            
            AlertDialog.show({
              title: '收货成功',
              message: '感谢您的购买，期待您的评价',
              confirm: {
                value: '确定',
                action: () => {}
              }
            })
          }
        }
      }
    })
  }
  
  /**
   * 查看物流详情
   */
  viewLogistics(orderId: string) {
    AlertDialog.show({
      title: '物流信息',
      message: `订单号：${orderId}

物流跟踪：
2024-01-15 10:30 [深圳市] 快递已签收
2024-01-14 18:20 [深圳市] 派送中，快递员联系方式：138****8888
2024-01-14 08:00 [深圳市] 到达目的地网点
2024-01-13 22:00 [广州市] 运输中
2024-01-13 15:00 [广州市] 已发货`,
      confirm: {
        value: '确定',
        action: () => {}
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
        Text('待收货')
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
      
      if (this.getPendingDeliveryOrders().length > 0) {
        // 订单列表
        List() {
          ForEach(this.getPendingDeliveryOrders(), (order: OrderInfo) => {
            ListItem() {
              Column() {
                // 订单头部
                Row() {
                  Column() {
                    Text(`订单号：${order.orderId}`)
                      .fontSize(12)
                      .fontColor('#999')
                    Text(`下单时间：${this.formatTime(order.createTime)}`)
                      .fontSize(12)
                      .fontColor('#999')
                      .margin({ top: 4 })
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                  
                  Text(order.status)
                    .fontSize(14)
                    .fontColor('#52C41A')
                    .fontWeight(500)
                }
                .width('100%')
                .margin({ bottom: 15 })
                
                // 支付方式
                Row() {
                  Text('支付方式：')
                    .fontSize(13)
                    .fontColor('#666')
                  Text(this.getPaymentMethodDisplay(order))
                    .fontSize(13)
                    .fontColor('#333')
                    .fontWeight(500)
                }
                .width('100%')
                .margin({ bottom: 10 })
                
                // 物流信息
                Row() {
                  Image($r('app.media.ic_order_pending_delivery'))
                    .width(20)
                    .height(20)
                    .margin({ right: 8 })
                  
                  Text(this.getLogisticsInfo(order))
                    .fontSize(14)
                    .fontColor('#333')
                    .layoutWeight(1)
                  
                  Text('查看物流')
                    .fontSize(12)
                    .fontColor('#1890FF')
                    .onClick(() => {
                      this.viewLogistics(order.orderId)
                    })
                }
                .width('100%')
                .padding(10)
                .backgroundColor('#f0f9ff')
                .borderRadius(8)
                .margin({ bottom: 15 })
                
                Divider().color('#f0f0f0').margin({ bottom: 15 })
                
                // 商品列表 - 使用卡片布局
                Column() {
                  // 循环遍历订单中的每个商品
                  ForEach(order.items, (item: CartItem) => {
                    Row() {
                      // 商品图片：智能判断是网络图片还是本地资源
                      Image(item.imageUrl.startsWith('http') ? item.imageUrl : $r(`app.media.${item.imageUrl}`))
                        .width(70)              // 图片宽度70vp
                        .height(70)             // 图片高度70vp
                        .objectFit(ImageFit.Cover)  // 填充方式：覆盖（裁剪以填满）
                        .borderRadius(8)        // 圆角边框
                        .margin({ right: 10 })  // 右边距10vp
                      
                      Column() {
                        Text(item.title)
                          .fontSize(14)
                          .fontWeight(500)
                          .maxLines(2)
                          .textOverflow({ overflow: TextOverflow.Ellipsis })
                        
                        Blank()
                        
                        Row() {
                          Text() {
                            Span('¥').fontSize(12).fontColor('#cf0a2c')
                            Span(item.price.toString()).fontSize(16).fontColor('#cf0a2c').fontWeight(600)
                          }
                          
                          Blank()
                          
                          Text(`x${item.quantity}`)
                            .fontSize(14)
                            .fontColor('#666')
                        }
                        .width('100%')
                      }
                      .layoutWeight(1)
                      .alignItems(HorizontalAlign.Start)
                    }
                    .width('100%')
                    .padding(12)
                    .backgroundColor('#fafafa')
                    .borderRadius(8)
                    .margin({ bottom: 8, right: 8 })
                  })
                }
                .width('100%')
                .margin({ bottom: 15 })
                
                Divider().color('#f0f0f0').margin({ top: 5, bottom: 10 })
                
                // 收货地址
                Row() {
                  Text('收货地址：')
                    .fontSize(12)
                    .fontColor('#666')
                  Text(`${order.address.receiverName} ${order.address.receiverPhone}`)
                    .fontSize(12)
                    .fontColor('#333')
                    .layoutWeight(1)
                }
                .width('100%')
                .margin({ bottom: 5 })
                
                Text(`${order.address.province} ${order.address.city} ${order.address.district} ${order.address.detailAddress}`)
                  .fontSize(12)
                  .fontColor('#666')
                  .width('100%')
                  .margin({ bottom: 15 })
                
                // 订单金额和操作按钮
                Row() {
                  Column() {
                    Text('订单金额')
                      .fontSize(12)
                      .fontColor('#666')
                    Text() {
                      Span('¥').fontSize(14).fontColor('#cf0a2c')
                      Span(order.totalPrice.toFixed(2)).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
                    }
                  }
                  .alignItems(HorizontalAlign.Start)
                  
                  Blank()
                  
                  Button('确认收货')
                    .fontSize(14)
                    .backgroundColor('#52C41A')
                    .height(36)
                    .onClick(() => {
                      this.confirmReceipt(order.orderId)
                    })
                }
                .width('100%')
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#fff')
              .borderRadius(8)
              .margin({ left: 15, right: 15, bottom: 10 })
            }
          })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
        .backgroundColor('#f5f5f5')
      } else {
        // 空状态
        Column() {
          Image($r('app.media.convemptyCart'))
            .width(150)
            .height(150)
            .margin({ bottom: 20 })
          Text('暂无待收货订单')
            .fontSize(16)
            .fontColor('#999')
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#f5f5f5')
      }
    }
    .width('100%')
    .height('100%')
  }
}
