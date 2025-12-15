/**
 * 文件名：ClassifyList.ets
 * 功能说明：分类列表组件
 * 左右分栏结构：左侧一级分类菜单，右侧二级分类列表
 * 支持点击二级分类跳转到商品列表
 */

import { router } from '@kit.ArkUI'
import { categoryList, CategoryType } from '../../../viewModal/classifyData'  // 分类数据
import { ProductCategory, CATEGORY_NAMES } from '../../../utils/productData'  // 商品分类

// 分类名称映射到ProductCategory的对应关系
const CLASSIFY_TO_PRODUCT_CATEGORY: Record<string, string> = {
  '手机': ProductCategory.PHONE,
  '穿戴': ProductCategory.WEARABLE,
  '平板': ProductCategory.TABLET,
  '笔记本': ProductCategory.LAPTOP,
  '耳机音箱': ProductCategory.AUDIO,
  '智能家居': ProductCategory.SMART_HOME,
  '智选汽车': ProductCategory.TRAVEL,
  '全场景新品': 'random'  // 全场景新品随机显示
}

@Component
struct ClassifyList {
  @State currentCategory: number = 0  // 当前选中的分类索引

  build() {
    Row() {
      Row() {
        // 左侧分类菜单
        List() {
          ForEach(categoryList, (item: CategoryType, index: number) => {
            ListItem() {
              Text(item.categoryName)  // 分类名称
                .fontSize(14)
                .fontColor(this.currentCategory === index ? '#ca141d' : '#666')  // 选中红色，未选中灰色
                .padding({ left: 16 })
                .border({
                  width: { left: 2 },
                  color: this.currentCategory === index ? '#ca141d' : Color.Transparent  // 选中显示左侧红色边框
                })
            }
            .margin({
              top: 15,
              bottom: 15
            })
            .onClick(() => {
              this.currentCategory = index  // 点击切换分类
            })
          })
        }
        .width(100)
        .height('100%')
        .scrollBar(BarState.Off)  // 隐藏滚动条

        // 右侧商品列表
        List() {
          ForEach(categoryList[this.currentCategory].subCategoryList, (item: CategoryType) => {
            ListItem() {
              Column() {
                Text(item.categoryName)  // 二级分类名称
                  .fontSize(14)
                  .fontWeight(700)

                // 商品网格（3列）
                Flex({
                  wrap: FlexWrap.Wrap
                }) {
                  // 商品1
                  Column() {
                    Image($r('app.media.classify01'))
                      .width(60)
                    Text('Mate 60 Pro')
                      .fontSize(12)
                      .margin(6)
                  }
                  .width('33%')

                  // 商品2
                  Column() {
                    Image($r('app.media.classify02'))
                      .width(60)
                    Text('Mate 60 Pro')
                      .fontSize(12)
                      .margin(6)
                  }
                  .width('33%')

                  // 商品3
                  Column() {
                    Image($r('app.media.classify03'))
                      .width(60)
                    Text('Mate 60 Pro')
                      .fontSize(12)
                      .margin(6)
                  }
                  .width('33%')
                }
              }
              .backgroundColor('#fff')
              .borderRadius(15)
              .margin({ top: 12 })
              .padding(15)
              .alignItems(HorizontalAlign.Start)
              .onClick(() => {
                // 点击二级分类，跳转到商品列表
                const parentCategoryName = categoryList[this.currentCategory].categoryName
                // 获取对应的商品分类
                const productCategory = CLASSIFY_TO_PRODUCT_CATEGORY[parentCategoryName]
                
                if (productCategory) {
                  router.pushUrl({
                    url: 'pages/category/CategoryProductList',
                    params: {
                      category: productCategory,
                      categoryName: parentCategoryName
                    }
                  })
                }
              })
            }
          })
        }
        .height('100%')
        .layoutWeight(1)
        .padding({ right: 15 })
      }
    }
    .height('100%')
    .width('100%')
  }
}

export default ClassifyList