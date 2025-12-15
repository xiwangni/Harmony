/**
 * 文件名：ShoppingCart.ets
 * 功能说明：购物车页面
 * 显示空购物车状态和推荐商品
 * 根据登录状态显示不同内容
 * 包含：商品列表、勾选框、数量调整、去结算功能
 */

import GoodPick from '../../components/common/GoodPick'  // 精选好物组件
import { router } from '@kit.ArkUI'  // 路由
import { CURRENT_USER, CART_ITEMS } from '../../utils/constant'  // 当前用户常量
import { CartItem } from '../product/ProductDetail'  // 购物车商品数据结构

@Component
struct ShoppingCart {
  @StorageLink(CURRENT_USER) currentUser: string = ''  // 当前登录用户
  @StorageLink(CART_ITEMS) cartItems: CartItem[] = []  // 购物车列表
  @State selectAll: boolean = false  // 全选状态
  
  /**
   * 获取当前用户的购物车商品
   */
  getUserCartItems(): CartItem[] {
    if (!this.currentUser) {
      return []
    }
    return this.cartItems.filter(item => item.userId === this.currentUser)
  }
  
  /**
   * 计算选中商品总价
   */
  getTotalPrice(): number {
    return this.getUserCartItems()
      .filter(item => item.selected)
      .reduce((total, item) => total + item.price * item.quantity, 0)
  }
  
  /**
   * 计算选中商品数量
   */
  getSelectedCount(): number {
    return this.getUserCartItems()
      .filter(item => item.selected)
      .reduce((count, item) => count + item.quantity, 0)
  }
  
  /**
   * 全选/取消全选
   */
  toggleSelectAll() {
    this.selectAll = !this.selectAll
    this.cartItems.forEach(item => {
      if (item.userId === this.currentUser) {
        item.selected = this.selectAll
      }
    })
  }
  
  /**
   * 切换单个商品选中状态
   */
  toggleItemSelect(itemId: string) {
    const item = this.cartItems.find(i => i.id === itemId && i.userId === this.currentUser)
    if (item) {
      item.selected = !item.selected
      // 更新全选状态
      this.selectAll = this.getUserCartItems().every(i => i.selected)
    }
  }
  
  /**
   * 增加商品数量
   */
  increaseQuantity(itemId: string) {
    const index = this.cartItems.findIndex(i => i.id === itemId && i.userId === this.currentUser)
    if (index !== -1) {
      // 创建新对象替换，触发UI更新
      const oldItem = this.cartItems[index]
      const newItem: CartItem = {
        id: oldItem.id,
        title: oldItem.title,
        desc: oldItem.desc,
        price: oldItem.price,
        imageUrl: oldItem.imageUrl,
        quantity: oldItem.quantity + 1,
        selected: oldItem.selected,
        userId: oldItem.userId
      }
      this.cartItems[index] = newItem
    }
  }
  
  /**
   * 减少商品数量
   */
  decreaseQuantity(itemId: string) {
    const index = this.cartItems.findIndex(i => i.id === itemId && i.userId === this.currentUser)
    if (index !== -1) {
      const oldItem = this.cartItems[index]
      if (oldItem.quantity > 1) {
        // 数量-1
        const newItem: CartItem = {
          id: oldItem.id,
          title: oldItem.title,
          desc: oldItem.desc,
          price: oldItem.price,
          imageUrl: oldItem.imageUrl,
          quantity: oldItem.quantity - 1,
          selected: oldItem.selected,
          userId: oldItem.userId
        }
        this.cartItems[index] = newItem
      } else if (oldItem.quantity === 1) {
        // 数量为1时，提示删除
        AlertDialog.show({
          title: '提示',
          message: '确定要删除该商品吗？',
          primaryButton: {
            value: '取消',
            action: () => {}
          },
          secondaryButton: {
            value: '删除',
            action: () => {
              this.deleteItem(itemId)
            }
          }
        })
      }
    }
  }
  
  /**
   * 删除商品
   */
  deleteItem(itemId: string) {
    const index = this.cartItems.findIndex(i => i.id === itemId && i.userId === this.currentUser)
    if (index !== -1) {
      this.cartItems.splice(index, 1)
    }
  }
  
  /**
   * 去结算
   */
  goToCheckout() {
    const selectedItems = this.getUserCartItems().filter(item => item.selected)
    if (selectedItems.length === 0) {
      AlertDialog.show({
        title: '提示',
        message: '请先选择要结算的商品',
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
      return
    }
    
    // 跳转到确认订单页面
    router.pushUrl({
      url: 'pages/order/OrderConfirm',
      params: {
        source: 'cart',  // 来源：购物车
        items: selectedItems
      }
    })
  }
  
  build() {
    Column() {
      // 标题行：购物车 + 用户信息
      Row() {
        Text('购物车')
          .fontSize(20)
          .fontWeight(600)
        
        Blank()
        
        // 显示当前登录用户
        if (this.currentUser) {
          Text(`用户：${this.currentUser}`)
            .fontSize(14)
            .fontColor('#666')
        } else {
          Text('未登录')
            .fontSize(14)
            .fontColor('#999')
            .onClick(() => {
              router.pushUrl({
                url: 'pages/login/Login'
              })
            })
        }
      }
      .width('100%')
      
      Scroll() {
        Column() {
          // 根据登录状态和购物车内容显示不同界面
          if (!this.currentUser) {
            // 未登录提示
            Column() {
              Image($r('app.media.convemptyCart'))
                .width(100)
              Text('请先登录')
                .fontColor('#666')
                .padding({ top: 20, bottom: 10 })
              Button('去登录')
                .padding({ left: 40, right: 40 })
                .backgroundColor('#cf0a2c')
                .margin({ top: 20 })
                .onClick(() => {
                  router.pushUrl({
                    url: 'pages/login/Login'
                  })
                })
            }
            .margin({ top: 40 })
          } else if (this.getUserCartItems().length === 0) {
            // 购物车为空
            Column() {
              Image($r('app.media.convemptyCart'))
                .width(100)
              Text('购物车空荡荡')
                .fontColor('#666')
                .padding({ top: 20, bottom: 10 })
              Text('为辛苦的自己去挑选几件商品吧')
                .fontColor('#666')
                .fontSize(13)
              Button('去购物')
                .padding({ left: 40, right: 40 })
                .backgroundColor('#cf0a2c')
                .margin({ top: 20 })
                .onClick(() => {
                  router.pushUrl({
                    url: 'pages/Index',
                    params: { index: 0 }
                  })
                })
            }
            .margin({ top: 40 })
          } else {
            // 显示购物车商品列表
            Column() {
              ForEach(this.getUserCartItems(), (item: CartItem) => {
                Row() {
                  // 勾选框
                  Checkbox({ name: item.id, group: 'cartGroup' })
                    .select(item.selected)
                    .selectedColor('#cf0a2c')
                    .onChange((value: boolean) => {
                      this.toggleItemSelect(item.id)
                    })
                    .margin({ right: 10 })
                  
                  // 商品图片：智能判断是网络图片还是本地资源
                  Image(item.imageUrl.startsWith('http') 
                    ? item.imageUrl                      // 网络图片，直接使用
                    : $r(`app.media.${item.imageUrl}`)  // 本地资源，使用$r()引用
                  )
                    .width(80)              // 图片宽度80vp
                    .height(80)             // 图片高度80vp
                    .objectFit(ImageFit.Cover)  // 填充方式：覆盖
                    .borderRadius(8)        // 圆角8vp
                    .margin({ right: 10 })  // 右边距10vp
                  
                  // 商品信息
                  Column({ space: 5 }) {
                    Text(item.title)
                      .fontSize(14)
                      .fontWeight(500)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                    
                    Text(item.desc)
                      .fontSize(12)
                      .fontColor('#999')
                      .maxLines(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                    
                    Blank()
                    
                    Row() {
                      // 价格
                      Text() {
                        Span('¥').fontSize(12).fontColor('#cf0a2c')
                        Span(item.price.toString()).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
                      }
                      
                      Blank()
                      
                      // 数量控制
                      Row({ space: 10 }) {
                        Text('-')
                          .width(24)
                          .height(24)
                          .textAlign(TextAlign.Center)
                          .fontSize(18)
                          .border({ width: 1, color: '#ddd', radius: 4 })
                          .onClick(() => {
                            this.decreaseQuantity(item.id)
                          })
                        
                        Text(item.quantity.toString())
                          .fontSize(14)
                          .width(30)
                          .textAlign(TextAlign.Center)
                        
                        Text('+')
                          .width(24)
                          .height(24)
                          .textAlign(TextAlign.Center)
                          .fontSize(18)
                          .border({ width: 1, color: '#cf0a2c', radius: 4 })
                          .fontColor('#cf0a2c')
                          .onClick(() => {
                            this.increaseQuantity(item.id)
                          })
                      }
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
          }

          // 精选好物推荐（始终显示）
          GoodPick()
        }
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
      
      // 底部结算栏（只在有商品时显示）
      if (this.currentUser && this.getUserCartItems().length > 0) {
        Row() {
          // 全选
          Row({ space: 5 }) {
            Checkbox({ name: 'selectAll', group: 'cartGroup' })
              .select(this.selectAll)
              .selectedColor('#cf0a2c')
              .onChange(() => {
                this.toggleSelectAll()
              })
            Text('全选')
              .fontSize(14)
          }
          
          Blank()
          
          // 总价
          Column({ space: 2 }) {
            Row({ space: 3 }) {
              Text('合计：').fontSize(12).fontColor('#666')
              Text() {
                Span('¥').fontSize(12).fontColor('#cf0a2c')
                Span(this.getTotalPrice().toFixed(2)).fontSize(18).fontColor('#cf0a2c').fontWeight(600)
              }
            }
            Text(`共 ${this.getSelectedCount()} 件`)
              .fontSize(12)
              .fontColor('#999')
          }
          .alignItems(HorizontalAlign.End)
          
          // 结算按钮
          Button('去结算')
            .backgroundColor('#cf0a2c')
            .fontSize(16)
            .padding({ left: 30, right: 30 })
            .margin({ left: 15 })
            .onClick(() => {
              this.goToCheckout()
            })
        }
        .width('100%')
        .padding({ left: 15, right: 15, top: 10, bottom: 10 })
        .backgroundColor('#fff')
        .border({ width: { top: 1 }, color: '#f0f0f0' })
      }
    }
    .height('100%')
    .width('100%')
    .padding(15)
    .backgroundColor('#f1f3f5')
  }
}

export default ShoppingCart