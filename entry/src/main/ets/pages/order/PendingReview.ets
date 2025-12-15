/**
 * 文件名：PendingReview.ets
 * 功能说明：待评价页面
 * 包含：订单信息展示、评价框、提交评价
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ORDER_LIST } from '../../utils/constant'
import { OrderInfo, OrderStatus } from './OrderTypes'
import { CartItem } from '../product/ProductDetail'

@Entry
@Component
struct PendingReview {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @State reviewText: string = ''  // 评价内容
  @State rating: number = 5  // 评分（1-5星）
  @State currentReviewOrderId: string = ''  // 当前正在评价的订单ID
  
  /**
   * 获取待评价订单列表
   */
  getPendingReviewOrders(): OrderInfo[] {
    return this.orderList.filter(order => 
      order.userId === this.currentUser && 
      order.status === OrderStatus.PENDING_REVIEW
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
   * 显示评价对话框
   */
  showReviewDialog(orderId: string) {
    this.currentReviewOrderId = orderId
    this.reviewText = ''
    this.rating = 5
  }
  
  /**
   * 提交评价
   */
  submitReview(orderId: string) {
    if (!this.reviewText.trim()) {
      AlertDialog.show({
        title: '提示',
        message: '请输入评价内容',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
      return
    }
    
    // 更新订单状态为已完成
    const orderIndex = this.orderList.findIndex(o => o.orderId === orderId)
    if (orderIndex !== -1) {
      const oldOrder = this.orderList[orderIndex]
      const updatedOrder: OrderInfo = {
        orderId: oldOrder.orderId,
        userId: oldOrder.userId,
        items: oldOrder.items,
        address: oldOrder.address,
        totalPrice: oldOrder.totalPrice,
        status: OrderStatus.COMPLETED,  // 更新为已完成
        createTime: oldOrder.createTime,
        payTime: oldOrder.payTime,
        deliveryTime: oldOrder.deliveryTime,
        receiveTime: oldOrder.receiveTime,
        paymentMethod: oldOrder.paymentMethod
      }
      this.orderList[orderIndex] = updatedOrder
      
      this.reviewText = ''
      this.rating = 5
      this.currentReviewOrderId = ''
      
      AlertDialog.show({
        title: '评价成功',
        message: '感谢您的评价！',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
    }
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
        Text('待评价')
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
      
      if (this.getPendingReviewOrders().length > 0) {
        // 订单列表
        List() {
          ForEach(this.getPendingReviewOrders(), (order: OrderInfo) => {
            ListItem() {
              Column() {
                // 订单头部
                Row() {
                  Column() {
                    Text(`订单号：${order.orderId}`)
                      .fontSize(12)
                      .fontColor('#999')
                    Text(`收货时间：${this.formatTime(order.receiveTime || order.createTime)}`)
                      .fontSize(12)
                      .fontColor('#999')
                      .margin({ top: 4 })
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                  
                  Text(order.status)
                    .fontSize(14)
                    .fontColor('#FF6B6B')
                    .fontWeight(500)
                }
                .width('100%')
                .margin({ bottom: 15 })
                
                // 商品列表：显示订单中的所有商品
                Column() {
                  // 循环遍历每个商品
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
                    .margin({ bottom: 8 })
                  })
                }
                .width('100%')
                .margin({ bottom: 15 })
                
                Divider().color('#f0f0f0').margin({ bottom: 15 })
                
                // 评价区域
                Column() {
                  Text('商品评价')
                    .fontSize(15)
                    .fontWeight(600)
                    .width('100%')
                    .margin({ bottom: 10 })
                  
                  // 星级评分
                  Row() {
                    Text('评分：')
                      .fontSize(14)
                      .fontColor('#666')
                    
                    Row({ space: 5 }) {
                      ForEach([1, 2, 3, 4, 5], (star: number) => {
                        Text(this.currentReviewOrderId === order.orderId && this.rating >= star ? '★' : '☆')
                          .fontSize(24)
                          .fontColor(this.currentReviewOrderId === order.orderId && this.rating >= star ? '#FFB930' : '#ccc')
                          .onClick(() => {
                            if (this.currentReviewOrderId === '' || this.currentReviewOrderId === order.orderId) {
                              this.currentReviewOrderId = order.orderId
                              this.rating = star
                            }
                          })
                      })
                    }
                  }
                  .width('100%')
                  .margin({ bottom: 10 })
                  
                  // 评价输入框
                  TextArea({
                    placeholder: '分享您的购物体验吧~（必填）',
                    text: this.currentReviewOrderId === order.orderId ? this.reviewText : ''
                  })
                    .width('100%')
                    .height(100)
                    .fontSize(14)
                    .borderRadius(8)
                    .backgroundColor('#fafafa')
                    .onChange((value: string) => {
                      if (this.currentReviewOrderId === '' || this.currentReviewOrderId === order.orderId) {
                        this.currentReviewOrderId = order.orderId
                        this.reviewText = value
                      }
                    })
                    .onFocus(() => {
                      this.currentReviewOrderId = order.orderId
                    })
                }
                .width('100%')
                .padding(15)
                .backgroundColor('#f9f9f9')
                .borderRadius(8)
                .margin({ bottom: 15 })
                
                // 订单金额和提交按钮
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
                  
                  Button('提交评价')
                    .fontSize(14)
                    .backgroundColor('#FF6B6B')
                    .height(36)
                    .onClick(() => {
                      this.submitReview(order.orderId)
                    })
                }
                .width('100%')
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#fff')
              .borderRadius(8)
              .margin({ left: 15, right: 15, bottom: 15 })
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
          Text('暂无待评价订单')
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
