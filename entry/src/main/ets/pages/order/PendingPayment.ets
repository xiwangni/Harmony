/**
 * 文件名：PendingPayment.ets
 * 功能说明：待付款商品管理页面
 * 包含：商品勾选、删除、结算跳转到确认订单
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ORDER_LIST } from '../../utils/constant'
import { OrderInfo, OrderStatus } from './OrderTypes'
import { CartItem } from '../product/ProductDetail'

@Entry
@Component
struct PendingPayment {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @State selectedOrderIds: string[] = []  // 选中的订单ID列表
  
  /**
   * 获取待付款订单列表
   */
  getPendingOrders(): OrderInfo[] {
    return this.orderList.filter(order => 
      order.userId === this.currentUser && 
      order.status === OrderStatus.PENDING_PAYMENT
    ).sort((a, b) => b.createTime - a.createTime)
  }
  
  /**
   * 切换订单选中状态
   */
  toggleOrderSelection(orderId: string) {
    const index = this.selectedOrderIds.indexOf(orderId)
    if (index > -1) {
      // 已选中，取消选中
      this.selectedOrderIds.splice(index, 1)
    } else {
      // 未选中，添加选中
      this.selectedOrderIds.push(orderId)
    }
  }
  
  /**
   * 全选/取消全选
   */
  toggleSelectAll() {
    const pendingOrders = this.getPendingOrders()
    if (this.selectedOrderIds.length === pendingOrders.length) {
      // 已全选，取消全选
      this.selectedOrderIds = []
    } else {
      // 未全选，全选
      this.selectedOrderIds = pendingOrders.map(order => order.orderId)
    }
  }
  
  /**
   * 删除选中的订单
   */
  deleteSelected() {
    if (this.selectedOrderIds.length === 0) {
      AlertDialog.show({
        title: '提示',
        message: '请先选择要删除的订单',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
      return
    }
    
    AlertDialog.show({
      title: '确认删除',
      message: `确定要删除选中的 ${this.selectedOrderIds.length} 个订单吗？`,
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '删除',
        action: () => {
          // 删除选中的订单
          this.orderList = this.orderList.filter(order => 
            !this.selectedOrderIds.includes(order.orderId)
          )
          this.selectedOrderIds = []
        }
      }
    })
  }
  
  /**
   * 结算选中的订单
   */
  settleSelected() {
    if (this.selectedOrderIds.length === 0) {
      AlertDialog.show({
        title: '提示',
        message: '请先选择要结算的订单',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
      return
    }
    
    // 获取选中的订单
    const selectedOrders = this.orderList.filter(order => 
      this.selectedOrderIds.includes(order.orderId)
    )
    
    // 合并所有订单的商品
    const allItems: CartItem[] = []
    selectedOrders.forEach(order => {
      allItems.push(...order.items)
    })
    
    // 跳转到确认订单页面
    router.pushUrl({
      url: 'pages/order/OrderConfirm',
      params: {
        source: 'pendingPayment',
        items: allItems
      }
    })
  }
  
  /**
   * 计算选中订单的总价
   */
  getSelectedTotalPrice(): number {
    const selectedOrders = this.orderList.filter(order => 
      this.selectedOrderIds.includes(order.orderId)
    )
    return selectedOrders.reduce((total, order) => total + order.totalPrice, 0)
  }
  
  /**
   * 格式化时间
   */
  formatTime(timestamp: number): string {
    const date = new Date(timestamp)
    const month = String(date.getMonth() + 1).padStart(2, '0')
    const day = String(date.getDate()).padStart(2, '0')
    const hours = String(date.getHours()).padStart(2, '0')
    const minutes = String(date.getMinutes()).padStart(2, '0')
    return `${month}-${day} ${hours}:${minutes}`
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
        Text('待付款')
          .fontSize(18)
          .fontWeight(600)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text('删除')
          .fontSize(16)
          .fontColor('#cf0a2c')
          .onClick(() => {
            this.deleteSelected()
          })
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { bottom: 1 }, color: '#f0f0f0' })
      
      if (this.getPendingOrders().length > 0) {
        // 订单列表
        List() {
          ForEach(this.getPendingOrders(), (order: OrderInfo) => {
            ListItem() {
              Column() {
                // 订单头部
                Row() {
                  Checkbox()
                    .select(this.selectedOrderIds.includes(order.orderId))
                    .onChange((isChecked: boolean) => {
                      this.toggleOrderSelection(order.orderId)
                    })
                    .margin({ right: 10 })
                  
                  Text(`订单号：${order.orderId}`)
                    .fontSize(12)
                    .fontColor('#999')
                    .layoutWeight(1)
                  
                  Text(this.formatTime(order.createTime))
                    .fontSize(12)
                    .fontColor('#999')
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
                  .margin({ bottom: 10 })
                })
                
                Divider().color('#f0f0f0').margin({ top: 5, bottom: 10 })
                
                // 订单总价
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
        
        // 底部操作栏
        Row() {
          Checkbox()
            .select(this.selectedOrderIds.length > 0 && 
                    this.selectedOrderIds.length === this.getPendingOrders().length)
            .onChange(() => {
              this.toggleSelectAll()
            })
            .margin({ right: 8 })
          
          Text('全选')
            .fontSize(14)
            .fontColor('#333')
            .onClick(() => {
              this.toggleSelectAll()
            })
          
          Blank()
          
          Column() {
            Text(`已选 ${this.selectedOrderIds.length} 个订单`)
              .fontSize(12)
              .fontColor('#666')
            Row() {
              Text('合计：').fontSize(14).fontColor('#333')
              Text() {
                Span('¥').fontSize(14).fontColor('#cf0a2c')
                Span(this.getSelectedTotalPrice().toFixed(2)).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
              }
            }
          }
          .alignItems(HorizontalAlign.End)
          .margin({ right: 15 })
          
          Button('去结算')
            .fontSize(16)
            .backgroundColor('#cf0a2c')
            .height(40)
            .onClick(() => {
              this.settleSelected()
            })
        }
        .width('100%')
        .height(60)
        .padding({ left: 15, right: 15 })
        .backgroundColor('#fff')
        .border({ width: { top: 1 }, color: '#f0f0f0' })
      } else {
        // 空状态
        Column() {
          Image($r('app.media.convemptyCart'))
            .width(150)
            .height(150)
            .margin({ bottom: 20 })
          Text('暂无待付款订单')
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
