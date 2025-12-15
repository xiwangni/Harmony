/**
 * 文件名：GoodPick.ets
 * 功能说明：好物精选组件
 * 
 * 这是一个展示商品列表的组件，提供：
 * 1. "好物精选"标题
 * 2. 商品网格布局（两列）
 * 3. 商品卡片（图片、标题、描述、价格）
 * 4. 支持随机显示或按分类筛选
 */

import { router } from '@kit.ArkUI'
import { ProductInfo, getRandomProducts, getProductsByCategory } from '../../utils/productData'

/**
 * @Component 装饰器：标记这是一个自定义组件
 */
@Component
struct GoodPick {
  @Prop category: string = 'random'  // 'random' 表示随机显示，其他值按分类显示
  @Prop count: number = 20  // 显示商品数量，默认20个
  @State productList: ProductInfo[] = []  // 商品列表
  
  aboutToAppear() {
    // 根据类型获取商品数据
    if (this.category === 'random') {
      // 随机获取商品
      this.productList = getRandomProducts(this.count)
    } else {
      // 按分类获取商品
      const categoryProducts = getProductsByCategory(this.category)
      this.productList = categoryProducts.slice(0, this.count)
    }
  }
  
  /**
   * build 方法：构建 UI界面
   */
  build() {
    /**
     * Column：垂直布局容器
     * 说明：包含标题和商品列表
     */
    Column() {
      /**
       * 标题：好物精选
       * 
       * 属性说明：
       * - fontSize(16) 字体大小16fp
       * - fontWeight(600) 字重600（加粗）
       * - width('100%') 宽度占满整行
       * - margin({ bottom: 12 }) 底部边距12vp
       */
      Text('好物精选')
        .fontSize(16)
        .fontWeight(600)
        .width('100%')
        .margin({
          bottom: 12
        })
      
      /**
       * Flex：弹性布局容器
       * 
       * 参数说明：
       * - wrap: FlexWrap.Wrap 允许换行
       * - justifyContent: FlexAlign.SpaceBetween 两端对齐
       * 
       * 作用：实现两列商品网格布局
       * - 每行两个商品卡片
       * - 卡片之间均匀分布
       * - 自动换行
       */
      Flex({
        wrap: FlexWrap.Wrap,
        justifyContent: FlexAlign.SpaceBetween
      }) {
        /**
         * ForEach：循环渲染组件
         * 遍历真实的商品数据数组
         */
        ForEach(this.productList, (product: ProductInfo) => {
          /**
           * Column：单个商品卡片容器
           */
          Column() {
            /**
             * Image：商品图片
             * 动态加载商品图片
             */
            Image($r(`app.media.${product.imageUrl}`))
              .width(120)
              .height(120)
              .objectFit(ImageFit.Contain)
            
            /**
             * Column：商品信息容器
             * 包含：标题、描述、价格
             */
            Column() {
              /**
               * 商品标题
               */
              Text(product.name)
                .fontSize(14)
                .fontWeight(500)
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
              
              /**
               * 商品描述
               */
              Text(product.description)
                .fontSize(12)
                .fontColor('#666')
                .margin({ top: 6, bottom: 6 })
                .textOverflow({
                  overflow: TextOverflow.Ellipsis
                })
                .maxLines(1)

              /**
               * 商品价格
               */
              Text(`￥${product.price}`)
                .fontSize(14)
                .fontWeight(600)
                .fontColor('#cf0a2c')
            }
            .alignItems(HorizontalAlign.Start)
          }
          /**
           * 商品卡片的属性
           * 
           * - width('49%') 宽度为49%，确保每行恰好两列
           * - backgroundColor('#fff') 白色背景
           * - margin({ bottom: 6 }) 底部边距6vp，卡片之间有间距
           * - borderRadius(12) 圆角半径12vp
           * - padding(8) 内边距8vp
           * 
           * 说明：
           * - 49%的宽度 + 间距 = 正好两列
           * - 圆角和内边距让卡片更美观
           */
          .width('49%')
          .backgroundColor('#fff')
          .margin({ bottom: 6 })
          .borderRadius(12)
          .padding(8)
          .onClick(() => {
            // 点击商品跳转到详情页
            router.pushUrl({
              url: 'pages/product/ProductDetail',
              params: { productId: product.id }
            })
          })
        })
      }
    }
    /**
     * 整体容器的属性
     * 
     * margin({ top: 20, bottom: 20 })：上下外边距各20vp
     * 说明：与其他模块保持距离
     */
    .margin({
      top: 20,
      bottom: 20
    })
  }
}

/**
 * 导出 GoodPick 组件
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import GoodPick from '../components/common/GoodPick'
 */
export default GoodPick