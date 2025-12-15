/**
 * 文件名：OrderConfirm.ets
 * 功能说明：确认订单页面
 * 包含：收货地址选择/新建、商品信息展示、订单提交
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ADDRESS_LIST, ORDER_LIST } from '../../utils/constant'
import { CartItem } from '../product/ProductDetail'
import { OrderInfo, OrderStatus } from './OrderTypes'

/**
 * 收货地址信息接口
 */
export interface AddressInfo {
  id: string           // 地址唯一标识
  receiverName: string // 收货人姓名
  receiverPhone: string // 收货人电话
  province: string     // 省份
  city: string         // 城市
  district: string     // 区/县
  street: string       // 街道/镇（可选）
  detailAddress: string // 详细地址
  isDefault: boolean   // 是否默认地址
  userId: string       // 所属用户手机号
}

/**
 * 路由参数类型
 */
interface RouteParams {
  source: string       // 来源：buyNow（立即购买）或 cart（购物车）
  items: CartItem[]    // 商品列表
}

@Entry
@Component
struct OrderConfirm {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ADDRESS_LIST) addressList: AddressInfo[] = []
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []  // 新增：订单列表
  @State orderItems: CartItem[] = []  // 订单商品列表
  @State source: string = ''  // 订单来源
  @State selectedAddress: AddressInfo | null = null  // 选中的地址
  
  /**
   * 页面显示时触发
   */
  aboutToAppear() {
    // 获取路由参数
    const params = router.getParams() as RouteParams
    if (params) {
      this.source = params.source
      this.orderItems = params.items || []
    }
    
    // 加载默认地址
    this.loadDefaultAddress()
  }
  
  /**
   * 加载默认地址
   */
  loadDefaultAddress() {
    const userAddresses = this.addressList.filter(addr => addr.userId === this.currentUser)
    const defaultAddr = userAddresses.find(addr => addr.isDefault)
    this.selectedAddress = defaultAddr || (userAddresses.length > 0 ? userAddresses[0] : null)
  }
  
  /**
   * 计算订单总价
   */
  getTotalPrice(): number {
    return this.orderItems.reduce((total, item) => total + item.price * item.quantity, 0)
  }
  
  /**
   * 计算商品总数量
   */
  getTotalQuantity(): number {
    return this.orderItems.reduce((total, item) => total + item.quantity, 0)
  }
  
  /**
   * 新建收货地址
   */
  addNewAddress() {
    router.pushUrl({
      url: 'pages/order/AddressEdit',
      params: { mode: 'add' }
    })
  }
  
  /**
   * 选择收货地址
   */
  selectAddress() {
    router.pushUrl({
      url: 'pages/order/AddressList',
      params: { selectMode: true }
    })
  }
  
  /**
   * 提交订单
   */
  submitOrder() {
    if (!this.selectedAddress) {
      AlertDialog.show({
        title: '提示',
        message: '请先选择收货地址',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
      return
    }
    
    // 生成订单ID
    const orderId = `ORDER_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
    
    // 创建订单
    const newOrder: OrderInfo = {
      orderId: orderId,
      userId: this.currentUser,
      items: this.orderItems,
      address: this.selectedAddress,
      totalPrice: this.getTotalPrice(),
      status: OrderStatus.PENDING_PAYMENT,  // 待付款状态
      createTime: Date.now()
    }
    
    // 添加到订单列表
    this.orderList.push(newOrder)
    
    // 跳转到支付页面
    router.pushUrl({
      url: 'pages/order/Payment',
      params: {
        orderId: orderId
      }
    }).then(() => {
      console.log('Jump to payment page successfully')
    }).catch((err: Error) => {
      console.error('Failed to jump to payment page:', JSON.stringify(err))
      AlertDialog.show({
        title: '错误',
        message: '跳转失败，请重试',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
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
        Text('确认订单')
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
      
      Scroll() {
        Column() {
          // 收货地址区域
          Column() {
            if (this.selectedAddress) {
              // 已有地址
              Column() {
                Row() {
                  Column() {
                    Row() {
                      Text(this.selectedAddress.receiverName)
                        .fontSize(16)
                        .fontWeight(600)
                      Text(this.selectedAddress.receiverPhone)
                        .fontSize(14)
                        .fontColor('#666')
                        .margin({ left: 15 })
                    }
                    
                    Text(`${this.selectedAddress.province} ${this.selectedAddress.city} ${this.selectedAddress.district} ${this.selectedAddress.detailAddress}`)
                      .fontSize(14)
                      .fontColor('#666')
                      .margin({ top: 8 })
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                  
                  Image($r('app.media.ic_public_arrow_right'))
                    .width(20)
                    .fillColor('#999')
                }
                .width('100%')
                .onClick(() => {
                  this.selectAddress()
                })
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#fff')
              .borderRadius(8)
            } else {
              // 无地址，显示新建按钮
              Row() {
                Text('+ 新建收货地址')
                  .fontSize(16)
                  .fontColor('#cf0a2c')
              }
              .width('100%')
              .height(60)
              .justifyContent(FlexAlign.Center)
              .backgroundColor('#fff')
              .borderRadius(8)
              .onClick(() => {
                this.addNewAddress()
              })
            }
          }
          .width('100%')
          .padding(15)
          
          // 商品信息
          Column() {
            Text('商品信息')
              .fontSize(16)
              .fontWeight(600)
              .margin({ bottom: 10 })
            
            // 循环遍历订单中的每一个商品
            ForEach(this.orderItems, (item: CartItem) => {
              Row() {
                // 商品图片
                // 判断：如果是http开头的网络图片，直接使用；否则使用资源引用格式
                Image(item.imageUrl.startsWith('http') ? item.imageUrl : $r(`app.media.${item.imageUrl}`))
                  .width(80)              // 图片宽度80vp
                  .height(80)             // 图片高度80vp
                  .objectFit(ImageFit.Cover)  // 图片填充方式：覆盖
                  .borderRadius(8)        // 圆角半径8vp
                  .margin({ right: 10 })  // 右边距10vp
                
                Column() {
                  Text(item.title)
                    .fontSize(14)
                    .fontWeight(500)
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                  
                  Text(item.desc)
                    .fontSize(12)
                    .fontColor('#999')
                    .margin({ top: 5 })
                    .maxLines(1)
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
              .padding(10)
              .backgroundColor('#fff')
              .borderRadius(8)
              .margin({ bottom: 10 })
            })
          }
          .width('100%')
          .padding(15)
          .alignItems(HorizontalAlign.Start)
          
          // 价格明细
          Column() {
            Row() {
              Text('商品金额')
                .fontSize(14)
                .fontColor('#666')
              Blank()
              Text(`¥${this.getTotalPrice().toFixed(2)}`)
                .fontSize(14)
                .fontColor('#333')
            }
            .width('100%')
            .margin({ bottom: 10 })
            
            Row() {
              Text('运费')
                .fontSize(14)
                .fontColor('#666')
              Blank()
              Text('免运费')
                .fontSize(14)
                .fontColor('#cf0a2c')
            }
            .width('100%')
            .margin({ bottom: 15 })
            
            Divider()
              .color('#f0f0f0')
              .margin({ bottom: 15 })
            
            Row() {
              Text('实付款')
                .fontSize(16)
                .fontWeight(600)
              Blank()
              Text() {
                Span('¥').fontSize(14).fontColor('#cf0a2c')
                Span(this.getTotalPrice().toFixed(2)).fontSize(20).fontColor('#cf0a2c').fontWeight(600)
              }
            }
            .width('100%')
          }
          .width('100%')
          .padding(15)
          .backgroundColor('#fff')
          .borderRadius(8)
          .margin({ left: 15, right: 15, bottom: 80 })
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
      
      // 底部提交栏
      Row() {
        Column() {
          Text(`共 ${this.getTotalQuantity()} 件`)
            .fontSize(12)
            .fontColor('#666')
          Row() {
            Text('合计：').fontSize(14).fontColor('#333')
            Text() {
              Span('¥').fontSize(14).fontColor('#cf0a2c')
              Span(this.getTotalPrice().toFixed(2)).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
            }
          }
        }
        .alignItems(HorizontalAlign.End)
        .layoutWeight(1)
        
        Button('提交订单')
          .fontSize(16)
          .backgroundColor('#cf0a2c')
          .padding({ left: 30, right: 30 })
          .margin({ left: 15 })
          .onClick(() => {
            this.submitOrder()
          })
      }
      .width('100%')
      .height(60)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { top: 1 }, color: '#f0f0f0' })
    }
    .width('100%')
    .height('100%')
  }
}
