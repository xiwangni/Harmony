/**
 * 文件名：PageBottomNavBox.ets
 * 功能说明：商品详情页底部导航栏
 * 包含：首页、客服、购物车图标按钮 + 加入购物车/立即购买按钮
 */

import { router } from '@kit.ArkUI'

@Component
export default struct PageBottomNavBox {
  // 加入购物车回调函数
  onAddToCart?: () => void
  // 立即购买回调函数
  onBuyNow?: () => void
  
  build() {
    Row() {
      // 首页
      Column({ space: 4 }) {
        Image($r('app.media.ic_public_home_filled'))
          .width(26)
          .height(26)
          .fillColor(Color.Black)
        Text('首页').fontSize(12)
      }
      .justifyContent(FlexAlign.Center)
      .onClick(() => {
        router.pushUrl({
          url: 'pages/Index',
          params: { index: 0 }
        })
      })

      // 客服
      Column({ space: 4 }) {
        Image($r('app.media.ic_public_comments'))
          .width(24)
          .height(24)
          .fillColor(Color.Black)
        Text('客服').fontSize(12)
      }
      .justifyContent(FlexAlign.Center)
      .padding({ left: 15, right: 15 })
      .onClick(() => {
        router.pushUrl({ url: 'pages/user/CustomerServicePage' })
      })

      // 购物车
      Column({ space: 4 }) {
        Image($r('app.media.ic_public_appstore'))
          .width(26)
          .height(26)
          .fillColor(Color.Black)
        Text('购物车').fontSize(12)
      }
      .justifyContent(FlexAlign.Center)
      .onClick(() => {
        router.pushUrl({
          url: 'pages/Index',
          params: { index: 3 }
        })
      })

      // 购买按钮组
      Row() {
        Text('加入购物车')
          .fontColor(Color.White)
          .backgroundColor('#ff924c')
          .padding(10)
          .border({ radius: { topLeft: 30, bottomLeft: 30 } })
          .onClick(() => {
            // 调用传入的回调函数
            if (this.onAddToCart) {
              this.onAddToCart()
            }
          })
        Text('立即购买')
          .fontColor(Color.White)
          .backgroundColor('#db211e')
          .padding(10)
          .border({ radius: { topRight: 30, bottomRight: 30 } })
          .onClick(() => {
            // 调用立即购买回调
            if (this.onBuyNow) {
              this.onBuyNow()
            }
          })
      }.margin({ left: 10 })
    }
    .width('100%').height(60).backgroundColor($r('app.color.main_bg'))
    .border({ width: { top: 1 }, color: '#ffd9d5d5' })
    .justifyContent(FlexAlign.Center)
  }
}