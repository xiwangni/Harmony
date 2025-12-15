/**
 * 文件名：OrderList.ets
 * 功能说明：订单列表页面
 * 包含：订单筛选、订单展示、订单详情跳转
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ORDER_LIST } from '../../utils/constant'
import { OrderInfo, OrderStatus } from './OrderTypes'
import { CartItem } from '../product/ProductDetail'

/**
 * 路由参数类型
 */
interface RouteParams {
  status?: OrderStatus  // 订单状态筛选
}

@Entry
@Component
struct OrderList {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @State filterStatus: OrderStatus | null = null  // 筛选状态
  
  /**
   * 页面显示时触发
   */
  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (params && params.status) {
      this.filterStatus = params.status
    }
  }
  
  /**
   * 获取筛选后的订单列表
   */
  getFilteredOrders(): OrderInfo[] {
    let orders = this.orderList.filter(o => o.userId === this.currentUser)
    
    if (this.filterStatus) {
      orders = orders.filter(o => o.status === this.filterStatus)
    }
    
    // 按创建时间倒序排列
    return orders.sort((a, b) => b.createTime - a.createTime)
  }
  
  /**
   * 获取订单状态颜色
   */
  getStatusColor(status: OrderStatus): string {
    switch (status) {
      case OrderStatus.PENDING_PAYMENT:
        return '#FFB930'  // 黄色
      case OrderStatus.PENDING_DELIVERY:
        return '#52C41A'  // 绿色
      case OrderStatus.PENDING_REVIEW:
        return '#FF6B6B'  // 红色
      case OrderStatus.REFUNDING:
        return '#FA8C16'  // 橙色
      case OrderStatus.RECYCLING:
        return '#13C2C2'  // 青色
      default:
        return '#cf0a2c'
    }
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
   * 去支付
   */
  goToPay(orderId: string) {
    router.pushUrl({
      url: 'pages/order/Payment',
      params: { orderId: orderId }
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
        Text(this.filterStatus ? `${this.filterStatus}订单` : '我的订单')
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
      
      // 订单列表
      if (this.getFilteredOrders().length > 0) {
        List() {
          ForEach(this.getFilteredOrders(), (order: OrderInfo) => {
            ListItem() {
              Column() {
                // 订单头部
                Row() {
                  Column() {
                    Text(`订单号：${order.orderId}`)
                      .fontSize(12)
                      .fontColor('#999')
                    Text(`创建时间：${this.formatTime(order.createTime)}`)
                      .fontSize(12)
                      .fontColor('#999')
                      .margin({ top: 4 })
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                  
                  // 状态徽章
                  Text(order.status)
                    .fontSize(13)
                    .fontColor('#fff')
                    .fontWeight(500)
                    .padding({ left: 12, right: 12, top: 4, bottom: 4 })
                    .backgroundColor(this.getStatusColor(order.status))
                    .borderRadius(12)
                }
                .width('100%')
                .margin({ bottom: 10 })
                
                // 商品列表：显示订单中的所有商品
                ForEach(order.items, (item: CartItem) => {
                  Row() {
                    // 商品图片：智能判断是网络图片还是本地资源
                    Image(item.imageUrl.startsWith('http') ? item.imageUrl : $r(`app.media.${item.imageUrl}`))
                      .width(70)              // 图片宽度70vp
                      .height(70)             // 图片高度70vp
                      .objectFit(ImageFit.Cover)  // 填充方式：覆盖
                      .borderRadius(8)        // 圆角8vp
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
                  .margin({ bottom: 8, left: 8, right: 8 })
                })
                
                Divider().color('#f0f0f0').margin({ top: 5, bottom: 10 })
                
                // 订单信息
                Column() {
                  Row() {
                    Text('收货人：')
                      .fontSize(12)
                      .fontColor('#999')
                    Text(`${order.address.receiverName} ${order.address.receiverPhone}`)
                      .fontSize(12)
                      .fontColor('#666')
                  }
                  .width('100%')
                  .margin({ bottom: 5 })
                  
                  Row() {
                    Text('订单金额：')
                      .fontSize(14)
                      .fontColor('#333')
                    Blank()
                    Text() {
                      Span('¥').fontSize(14).fontColor('#cf0a2c')
                      Span(order.totalPrice.toFixed(2)).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
                    }
                  }
                  .width('100%')
                }
                
                // 操作按钮
                if (order.status === OrderStatus.PENDING_PAYMENT) {
                  Row() {
                    Button('去支付')
                      .fontSize(14)
                      .backgroundColor('#cf0a2c')
                      .height(32)
                      .onClick(() => {
                        this.goToPay(order.orderId)
                      })
                  }
                  .width('100%')
                  .justifyContent(FlexAlign.End)
                  .margin({ top: 10 })
                }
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
          Text('暂无订单')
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
