/**
 * 文件名：HomeSubarea.ets
 * 功能说明：首页专区展示组件（可复用）
 * 
 * 这是一个通用的专区展示模块，包含：
 * 1. 专区标题（如："手机专区"、"电脑专区"）
 * 2. "更多"按钮
 * 3. 2个商品展示（从productData动态获取）
 */

import { router } from '@kit.ArkUI'
import { ProductInfo, getProductsByCategory } from '../../../utils/productData'

@Component
export struct HomeSubarea {
  @Prop title: string = '手机专区'  // 专区标题
  @Prop category: string = 'phone'  // 商品分类
  @State productList: ProductInfo[] = []  // 商品列表
  
  aboutToAppear() {
    // 获取对应分类的商品，只取前2个
    this.productList = getProductsByCategory(this.category).slice(0, 2)
  }
  
  build() {
    Column() {
      Column() {
        /**
         * 标题行
         * 包含：专区标题 + "更多"按钮
         */
        Row() {
          /**
           * 专区标题
           */
          Text(this.title)
            .fontSize(18)
            .fontWeight(700)
          
          /**
           * Blank：占位符，将"更多"按钮推到右边
           */
          Blank()
          
          /**
           * "更多"按钮
           */
          Row() {
            Text('更多')
              .fontSize(14)
              .fontColor('#ff9b9a9a')  // 浅灰色
            Image($r('app.media.ic_public_arrow_right'))
              .width(18)
              .fillColor('#ff9b9a9a')  // 与文字颜色一致
          }
          .onClick(() => {
            // 点击跳转到分类商品列表页
            router.pushUrl({
              url: 'pages/category/CategoryProductList',
              params: {
                category: this.category,
                categoryName: this.title
              }
            })
          })
        }
        .width('100%')

        /**
         * Flex：弹性布局容器
         * 参数：
         * - wrap: FlexWrap.Wrap 允许换行
         * 
         * 说明：用于2列商品布局
         */
        Flex({
          wrap: FlexWrap.Wrap
        }) {
          // 遍历商品列表，动态显示商品
          ForEach(this.productList, (product: ProductInfo) => {
            Column() {
              /**
               * 商品图片
               */
              Image($r(`app.media.${product.imageUrl}`))
                .width(120)
                .height(120)
                .objectFit(ImageFit.Contain)
              /**
               * 商品名称
               */
              Text(product.name)
                .fontSize(14)
                .fontWeight(600)
                .margin(6)
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })

              /**
               * 商品价格
               */
              Text(`￥${product.price}`)
                .fontSize(14)
                .fontWeight(600)
                .fontColor('#cf0a2c')
            }
            /**
             * width('50%')：占据50%宽度
             */
            .width('50%')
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
       * 内容容器属性
       * - 白色背景
       * - 圆角设计
       * - 内边距
       * - 子元素左对齐
       */
      .width('100%')
      .backgroundColor('#fff')
      .borderRadius(15)
      .padding(15)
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

export default HomeSubarea
