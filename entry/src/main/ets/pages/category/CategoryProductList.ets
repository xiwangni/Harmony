/**
 * 文件名：CategoryProductList.ets
 * 功能说明：分类商品列表页面
 * 
 * 显示某个分类下的所有商品
 * 支持点击商品跳转到详情页
 */

import { router } from '@kit.ArkUI'
import { ProductInfo, getProductsByCategory, CATEGORY_NAMES } from '../../utils/productData'

/**
 * 路由参数接口
 */
interface RouteParams {
  category: string  // 商品分类
  categoryName?: string  // 分类名称
}

@Entry
@Component
struct CategoryProductList {
  @State category: string = ''
  @State categoryName: string = ''
  @State productList: ProductInfo[] = []
  
  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (params) {
      this.category = params.category || ''
      this.categoryName = params.categoryName || CATEGORY_NAMES[this.category] || '商品列表'
      this.productList = getProductsByCategory(this.category)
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
        Text(this.categoryName)
          .fontSize(18)
          .fontWeight(600)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        
        // 搜索图标
        Image($r('app.media.ic_public_search'))
          .width(24)
          .fillColor('#333')
          .onClick(() => {
            router.pushUrl({ url: 'pages/search/SearchPage' })
          })
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { bottom: 1 }, color: '#f0f0f0' })
      
      if (this.productList.length > 0) {
        // 商品列表
        Scroll() {
          Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
            ForEach(this.productList, (product: ProductInfo) => {
              Column() {
                // 商品图片
                Image($r(`app.media.${product.imageUrl}`))
                  .width('100%')
                  .height(160)
                  .objectFit(ImageFit.Cover)
                  .borderRadius({ topLeft: 8, topRight: 8 })
                
                Column() {
                  // 商品名称
                  Text(product.name)
                    .fontSize(14)
                    .fontWeight(500)
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .width('100%')
                  
                  // 商品描述
                  Text(product.description)
                    .fontSize(12)
                    .fontColor('#999')
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .width('100%')
                    .margin({ top: 4 })
                  
                  // 价格和销量
                  Row() {
                    Text() {
                      Span('¥').fontSize(12).fontColor('#cf0a2c')
                      Span(product.price.toString()).fontSize(16).fontColor('#cf0a2c').fontWeight(600)
                    }
                    
                    Blank()
                    
                    if (product.sales) {
                      Text(`已售${product.sales}`)
                        .fontSize(11)
                        .fontColor('#999')
                    }
                  }
                  .width('100%')
                  .margin({ top: 8 })
                }
                .padding(12)
                .alignItems(HorizontalAlign.Start)
              }
              .width('48%')
              .backgroundColor('#fff')
              .borderRadius(8)
              .margin({ bottom: 12 })
              .onClick(() => {
                // 跳转到商品详情页
                router.pushUrl({
                  url: 'pages/product/ProductDetail',
                  params: { productId: product.id }
                })
              })
            })
          }
          .width('100%')
          .padding({ left: 15, right: 15, top: 15 })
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
          Text('暂无商品')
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
