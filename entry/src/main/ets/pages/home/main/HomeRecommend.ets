/**
 * 文件名：HomeRecommend.ets
 * 功能说明：首页甄选推荐组件
 * 
 * 这是首页的"甄选推荐"模块，特点：
 * 1. 标题："甄选推荐"
 * 2. 商品轮播展示
 * 3. 点击商品跳转到详情页
 * 
 * 展示内容：
 * - 商品图片
 * - 商品名称
 * - 商品特点描述
 * - 价格
 * - "立即购买"按钮
 */

// 导入路由模块，用于跳转到商品详情页
import { router } from "@kit.ArkUI"

@Component
export struct HomeRecommend {
  build() {
    Column() {

      Column() {
        /**
         * 标题："甄选推荐"
         */
        Text('甄选推荐')
          .fontSize(18)
          .fontWeight(700)
        
        /**
         * Swiper：商品轮播容器
         * 说明：自动轮播展示5个商品
         */
        Swiper() {
          /**
           * ForEach：生成5个商品卡片
           * 说明：Array.from({ length: 5 }) 创建长度为5的数组
           * 实际项目中应该遍历真实的商品数据
           */
          ForEach(Array.from({ length: 5 }), () => {
            /**
             * Column：单个商品卡片
             */
            Column() {
              /**
               * Image：商品图片
               * 资源：recommend01
               * 说明：注释掉的 objectFit 可以控制图片裁剪方式
               */
              Image($r('app.media.recommend01'))
                .width('100%')
              
              /**
               * Text：商品名称
               */
              Text('HUAWEI FreeBuds 6i')
                .fontSize(16)
                .fontWeight(600)
              
              /**
               * Text：商品特点描述
               * 内容：卖点介绍
               */
              Text('旗舰级降噪深度 | 智慧动态降噪 3.0 | 低音澎湃')
                .fontSize(12)
                .fontColor('#666')
                .margin({
                  top: 5
                })
              
              /**
               * Row：价格和购买按钮
               */
              Row() {
                /**
                 * Text：价格
                 * 格式：￥5499起
                 */
                Text(`￥5499起`)
                  .fontSize(13)
                  .fontColor('#000')
                  .fontWeight(600)
                
                /**
                 * Blank：占位符，将购买按钮推到右边
                 */
                Blank()
                
                /**
                 * Text："立即购买"按钮
                 * 样式：灰色背景、圆角、内边距
                 */
                Text('立即购买')
                  .fontSize(13)
                  .fontColor('#000')
                  .fontWeight(600)
                  .backgroundColor('#eee')
                  .borderRadius(20)
                  .padding({
                    left: 20,
                    right: 20,
                    top: 8,
                    bottom: 8
                  })
              }
              .width('100%')
              .margin({
                top: 8
              })
              .padding({ bottom: 20 })
            }
            /**
             * Column 的属性
             * - alignItems：子元素左对齐
             * - onClick：点击事件，跳转到商品详情页
             */
            .alignItems(HorizontalAlign.Start)
            .onClick(() => {
              /**
               * 跳转到商品详情页
               * 路由：pages/product/ProductDetail
               */
              router.pushUrl({ url: 'pages/product/ProductDetail' })
            })
          })
        }
        /**
         * Swiper 的属性
         * - autoPlay(true)：自动轮播
         * - indicator：圆点指示器
         *   - selectedColor：选中的圆点为红色 #cf0a2c（华为主题色）
         */
        .autoPlay(true)
        .indicator(
          Indicator.dot()
            .selectedColor('#cf0a2c')
        )
      }
      /**
       * 内容容器属性
       * - 白色背景
       * - 圆角设计
       * - 内边距
       * - 子元素左对齐
       */
      .width('100%')
      .backgroundColor('#fff')
      .borderRadius(15)
      .padding({
        left: 15,
        right: 15,
        top: 15
      })
      .alignItems(HorizontalAlign.Start)
    }
    /**
     * 根容器属性
     * - 左右外边距
     * - 上外边距
     */
    .width('100%')
    .padding({
      left: 12,
      right: 12
    })
    .margin({
      top: 8
    })
  }
}

export default HomeRecommend
