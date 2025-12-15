/**
 * 文件名：CategoryPage.ets
 * 功能说明：分类页面（通用）
 * 包含：华为、鸿蒙智行、华为智选、生态周边四个分类
 */

import { router } from '@kit.ArkUI'

/**
 * 路由参数类型
 */
interface RouteParams {
  categoryType: string  // 分类类型：huawei/hongmeng/selected/ecology
  title: string         // 页面标题
}

@Entry
@Component
struct CategoryPage {
  @State categoryType: string = 'huawei'
  @State pageTitle: string = '华为'
  
  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (params) {
      this.categoryType = params.categoryType || 'huawei'
      this.pageTitle = params.title || '华为'
    }
  }
  
  /**
   * 获取分类内容
   */
  getCategoryContent(): string {
    switch (this.categoryType) {
      case 'huawei':
        return '华为产品分类\n\n热门产品：\n• Mate系列手机\n• P系列手机\n• nova系列手机\n• 平板电脑\n• 笔记本电脑\n• 智能手表\n• 耳机音频\n\n更多精彩产品，敬请期待...'
      
      case 'hongmeng':
        return '鸿蒙智行产品分类\n\n热门产品：\n• 问界系列\n• 智界系列\n• 享界系列\n• 车载智能设备\n• 车载音响\n\n智能出行，鸿蒙赋能...'
      
      case 'selected':
        return '华为智选产品分类\n\n热门产品：\n• 智能家居\n• 智能照明\n• 智能安防\n• 智能健康\n• 智能穿戴\n\n让生活更智能...'
      
      case 'ecology':
        return '生态周边产品分类\n\n热门产品：\n• 手机壳\n• 保护膜\n• 数据线\n• 充电器\n• 移动电源\n• 支架配件\n\n品质配件，完美搭配...'
      
      default:
        return '产品分类开发中...'
    }
  }
  
  /**
   * 获取推荐商品列表
   */
  getRecommendProducts(): string[] {
    switch (this.categoryType) {
      case 'huawei':
        return [
          'HUAWEI Mate 60 Pro',
          'HUAWEI P60 Pro',
          'HUAWEI MatePad Pro',
          'HUAWEI MateBook X Pro',
          'HUAWEI WATCH GT 4',
          'HUAWEI FreeBuds Pro 3'
        ]
      case 'hongmeng':
        return [
          '问界M9',
          '问界M7',
          '智界S7',
          '享界S9',
          '车载智慧屏',
          '车载HiCar'
        ]
      case 'selected':
        return [
          '智能摄像头',
          '智能门锁',
          '智能台灯',
          '智能体脂秤',
          '智能插座',
          '智能窗帘'
        ]
      case 'ecology':
        return [
          '液态硅胶保护壳',
          '钢化保护膜',
          'SuperCharge充电器',
          '66W快充数据线',
          '20000mAh移动电源',
          '车载支架'
        ]
      default:
        return []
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
        Text(this.pageTitle)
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
          // 分类介绍
          Column() {
            Text(this.getCategoryContent())
              .fontSize(14)
              .fontColor('#333')
              .lineHeight(24)
              .width('100%')
          }
          .width('100%')
          .padding(15)
          .backgroundColor('#fff')
          .borderRadius(8)
          .margin({ left: 15, right: 15, top: 15, bottom: 15 })
          
          // 推荐商品
          Column() {
            Text('推荐商品')
              .fontSize(16)
              .fontWeight(600)
              .width('100%')
              .margin({ bottom: 15 })
            
            ForEach(this.getRecommendProducts(), (product: string) => {
              Row() {
                // 商品图标
                Image($r('app.media.ic_header_logo'))
                  .width(60)
                  .height(60)
                  .borderRadius(8)
                  .margin({ right: 12 })
                
                Column() {
                  Text(product)
                    .fontSize(15)
                    .fontWeight(500)
                    .fontColor('#333')
                  
                  Text('查看详情 >')
                    .fontSize(12)
                    .fontColor('#999')
                    .margin({ top: 5 })
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
                
                Image($r('app.media.ic_public_arrow_right'))
                  .width(18)
                  .fillColor('#999')
              }
              .width('100%')
              .padding(12)
              .backgroundColor('#fafafa')
              .borderRadius(8)
              .margin({ bottom: 10 })
            })
          }
          .width('100%')
          .padding(15)
          .backgroundColor('#fff')
          .borderRadius(8)
          .margin({ left: 15, right: 15, bottom: 15 })
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
    }
    .width('100%')
    .height('100%')
  }
}
