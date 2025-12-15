/**
 * 文件名：ProductDetail.ets
 * 功能说明：商品详情页面
 * 包含：商品轮播图、价格、标题、排行榜等信息 + 顶部/底部导航
 * 特点：使用@Extend自定义样式、滚动监听
 */

import Navigate from '../../components/common/Navigate';
import { ImageSwiperPreview, imageSwiperType } from '../../components/image/ImageSwiperPreview';
import PageBottomNavBox from './PageBottomNavBox';
import { router } from '@kit.ArkUI';
import PageTopNavBox from './PageTopNavBox';
import { CURRENT_USER, CART_ITEMS } from '../../utils/constant';
import { ProductInfo, PRODUCT_LIST } from '../../utils/productData';

/**
 * 购物车商品数据结构
 */
export interface CartItem {
  id: string           // 商品唯一标识
  title: string        // 商品标题
  desc: string         // 商品描述
  price: number        // 商品价格
  imageUrl: string     // 商品图片URL
  quantity: number     // 数量
  selected: boolean    // 是否选中
  userId: string       // 所属用户手机号
}

/**
 * 路由参数接口
 */
interface RouteParams {
  productId: string
}

// @Extend：自定义Column样式扩展函数
@Extend(Column)
function ColumnExtend() {
  .border({ radius: 16 }).backgroundColor(Color.White).padding(12)
  .margin({ left: 8, right: 8 }).justifyContent(FlexAlign.Start)
}

@Entry
@Component
struct ProductDetail {
  private scroller: Scroller = new Scroller()  // 滚动控制器
  @State scrollYOffset: number = 0  // 滚动偏移量
  @StorageLink(CURRENT_USER) currentUser: string = ''  // 当前登录用户
  @StorageLink(CART_ITEMS) cartItems: CartItem[] = []  // 购物车列表
  
  // 商品信息（从路由参数获取）
  @State productInfo: ProductInfo | null = null
  // 商品轮播图（动态生成）
  @State imageSwiper: imageSwiperType[] = []

  /**
   * 页面即将显示时的生命周期函数
   * 从路由参数获取商品ID，并加载对应的商品信息
   */
  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (params && params.productId) {
      // 根据商品ID从商品列表中查找对应商品
      const product = PRODUCT_LIST.find(p => p.id === params.productId)
      if (product) {
        this.productInfo = product
        // 使用商品图片生成轮播图（重复3次作为示例，实际可根据需要调整）
        // 注意：这里直接使用imageUrl，在显示时再转换为资源引用
        this.imageSwiper = [
          { ImageUrl: product.imageUrl },
          { ImageUrl: product.imageUrl },
          { ImageUrl: product.imageUrl }
        ]
      }
    }
  }
  
  // 滚动到指定索引
  scrollToIndex(index: number) {
    this.scroller.scrollToIndex(index)
  }
  
  /**
   * 加入购物车功能
   */
  addToCart() {
    // 检查是否已登录
    if (!this.currentUser) {
      AlertDialog.show({
        title: '提示',
        message: '请先登录后再加入购物车',
        primaryButton: {
          value: '取消',
          action: () => {}
        },
        secondaryButton: {
          value: '去登录',
          action: () => {
            router.pushUrl({
              url: 'pages/login/Login'
            })
          }
        }
      })
      return
    }
    
    // 检查商品信息是否存在
    if (!this.productInfo) {
      AlertDialog.show({
        title: '错误',
        message: '商品信息加载失败',
        confirm: { value: '确定', action: () => {} }
      })
      return
    }
    
    // 检查商品是否已在购物车中
    const existIndex = this.cartItems.findIndex(
      item => item.id === this.productInfo!.id && item.userId === this.currentUser
    )
    
    if (existIndex !== -1) {
      // 商品已存在，数量+1
      this.cartItems[existIndex].quantity += 1
      AlertDialog.show({
        title: '添加成功',
        message: `商品数量已更新为 ${this.cartItems[existIndex].quantity}`,
        confirm: {
          value: '确定',
          action: () => {}
        }
      })
    } else {
      // 新增商品
      const newItem: CartItem = {
        id: this.productInfo!.id,
        title: this.productInfo!.name,
        desc: this.productInfo!.description,
        price: this.productInfo!.price,
        imageUrl: this.productInfo!.imageUrl,
        quantity: 1,
        selected: true,
        userId: this.currentUser
      }
      this.cartItems.push(newItem)
      
      AlertDialog.show({
        title: '添加成功',
        message: '已加入购物车',
        primaryButton: {
          value: '继续购物',
          action: () => {}
        },
        secondaryButton: {
          value: '去购物车',
          action: () => {
            router.pushUrl({
              url: 'pages/Index',
              params: { index: 3 }  // 跳转到购物车Tab
            })
          }
        }
      })
    }
  }
  
  /**
   * 立即购买功能
   */
  buyNow() {
    // 检查是否已登录
    if (!this.currentUser) {
      AlertDialog.show({
        title: '提示',
        message: '请先登录后再购买',
        primaryButton: {
          value: '取消',
          action: () => {}
        },
        secondaryButton: {
          value: '去登录',
          action: () => {
            router.pushUrl({
              url: 'pages/login/Login'
            })
          }
        }
      })
      return
    }
    
    // 检查商品信息是否存在
    if (!this.productInfo) {
      AlertDialog.show({
        title: '错误',
        message: '商品信息加载失败',
        confirm: { value: '确定', action: () => {} }
      })
      return
    }
    
    // 跳转到确认订单页面，传递商品信息
    router.pushUrl({
      url: 'pages/order/OrderConfirm',
      params: {
        source: 'buyNow',  // 来源：立即购买
        items: [{
          id: this.productInfo.id,
          title: this.productInfo.name,
          desc: this.productInfo.description,
          price: this.productInfo.price,
          imageUrl: this.productInfo.imageUrl,
          quantity: 1,
          selected: true,
          userId: this.currentUser
        }]
      }
    })
  }

  build() {
    Column() {
      if (!this.productInfo) {
        // 如果商品信息未加载，显示加载提示
        Column() {
          Text('加载中...')
            .fontSize(16)
            .fontColor('#999')
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
      } else {
        // 正常显示商品详情
        Column() {
          // 商品详情列表
          List({ space: 10, scroller: this.scroller }) {
            // 商品轮播图
            ListItem() {
              ImageSwiperPreview({ imageSwiper: this.imageSwiper })
            }

            // 价格模块
            ListItem() {
              Column() {
                Row() {
                  Text('预估到手').fontColor($r('app.color.main_color')).fontSize(12).fontWeight(600)
                  Text('¥').fontColor($r('app.color.main_color')).fontSize(14).fontWeight(600)
                  Text(this.productInfo.price.toString()).fontColor($r('app.color.main_color')).fontSize(24).fontWeight(900)
                }.width('100%')
                // 优惠标签（显示销量）
                if (this.productInfo.sales) {
                  Row({ space: 5 }) {
                    Text(`已售${this.productInfo.sales}件`)
                      .fontSize(10)
                      .fontColor($r('app.color.main_color'))
                      .padding({ top: 3, bottom: 3, left: 6, right: 6 })
                      .border({ width: 1, color: '#f3b6bd', radius: 5 })
                      .linearGradient({ colors: [['#fcf1ec', 1], ['#fee7e5', 1]] })
                  }.width('100%').margin({ top: 10 })
                }
              }.ColumnExtend()  // 使用自定义样式
            }

            // 商品标题
            ListItem() {
              Column() {
                Text(this.productInfo.name)
                  .fontColor(Color.Black)
                  .fontSize(15)
                  .fontWeight(600)
                  .width('100%')
                  .wordBreak(WordBreak.BREAK_ALL)
                Text(this.productInfo.description)
                  .margin({ top: 10 })
                  .fontSize(12)
                  .width('100%')
                  .fontColor('#666')
              }.ColumnExtend()
            }

            // 排行榜
            ListItem() {
              Column() {
                Row() {
                  Text() {
                    Span('排行榜 手机热卖榜 第'); Span('3'); Span('名')
                  }.fontColor(Color.Black).fontSize(14).fontWeight(500).width('100%')
                  Text('\\ue665').fontFamily('sysFont').fontSize(12).fontColor($r('app.color.gray_font'))
                }.padding({ left: 10, right: 10, top: 6, bottom: 6 })
              }.ColumnExtend()
            }

            // 其他模块占位
            ListItem() {
              Column({ space: 50 }) {
                Text('各种自己的模块').fontColor(Color.Black).fontSize(14).fontWeight(500).width('100%')
                // ...更多模块
              }.ColumnExtend()
            }
          }
          .onWillScroll(() => {
            this.scrollYOffset = this.scroller.currentOffset().yOffset  // 更新滚动偏移量
          })

          // 顶部导航（传入滚动偏移量）
          PageTopNavBox({
            scrollYOffset: this.scrollYOffset,
            scrollToIndex: (index: number) => { this.scrollToIndex(index) }
          })
        }.layoutWeight(1)

        // 底部操作栏（传入加入购物车和立即购买回调）
        PageBottomNavBox({ 
          onAddToCart: () => { this.addToCart() },
          onBuyNow: () => { this.buyNow() }
        })
      }
    }
    .width('100%').height('100%').backgroundColor($r('app.color.main_bg'))
  }
}
