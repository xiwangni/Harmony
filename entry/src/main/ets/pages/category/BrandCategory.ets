/**
 * 文件名：BrandCategory.ets
 * 功能说明：品牌分类页面（华为、鸿蒙智行、华为智选、生态周边）
 * 
 * 参数：
 * - brandType: 品牌类型 ('huawei' | 'harmony' | 'smart' | 'ecology')
 * - brandName: 品牌名称
 */

import { router } from '@kit.ArkUI'
import GoodPick from '../../components/common/GoodPick'

/**
 * 路由参数接口
 */
interface RouteParams {
  brandType: string   // 品牌类型
  brandName: string   // 品牌名称
}

@Entry
@Component
struct BrandCategory {
  @State brandType: string = 'huawei'
  @State brandName: string = '华为'
  @State bannerList: string[] = []
  
  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (params) {
      this.brandType = params.brandType || 'huawei'
      this.brandName = params.brandName || '华为'
    }
    
    // 根据品牌类型设置banner
    this.loadBannerData()
  }
  
  /**
   * 加载Banner数据
   */
  loadBannerData() {
    switch (this.brandType) {
      case 'huawei':
        this.bannerList = [
          '华为Mate 60 Pro',
          '华为P60 Pro',
          '华为nova 11'
        ]
        break
      case 'harmony':
        this.bannerList = [
          '问界M9',
          '问界M7',
          '智界S7'
        ]
        break
      case 'smart':
        this.bannerList = [
          '华为智选空调',
          '华为智选冰箱',
          '华为智选洗衣机'
        ]
        break
      case 'ecology':
        this.bannerList = [
          'FreeBuds Pro 3',
          'HUAWEI WATCH 4',
          'MatePad Pro'
        ]
        break
    }
  }
  
  /**
   * 获取品牌介绍
   */
  getBrandIntro(): string {
    switch (this.brandType) {
      case 'huawei':
        return '华为终端产品，包括手机、平板、笔记本等智能设备'
      case 'harmony':
        return '鸿蒙智行，智能汽车生态，为您带来全新出行体验'
      case 'smart':
        return '华为智选，精选优质智能家居产品，打造智慧生活'
      case 'ecology':
        return '生态周边，耳机、手表、配件等丰富产品线'
      default:
        return ''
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
        Text(this.brandName)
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
      
      Scroll() {
        Column() {
          // Banner区域
          Column() {
            Text(this.brandName)
              .fontSize(24)
              .fontWeight(700)
              .width('100%')
              .margin({ bottom: 10 })
            
            Text(this.getBrandIntro())
              .fontSize(14)
              .fontColor('#666')
              .width('100%')
              .margin({ bottom: 20 })
            
            // 轮播图占位
            Row() {
              Text('推荐产品')
                .fontSize(16)
                .fontWeight(600)
                .fontColor('#fff')
            }
            .width('100%')
            .height(200)
            .backgroundColor('#f0f0f0')
            .borderRadius(12)
            .justifyContent(FlexAlign.Center)
            .linearGradient({
              angle: 135,
              colors: [['#667eea', 0], ['#764ba2', 1]]
            })
          }
          .width('100%')
          .padding(15)
          .backgroundColor('#fff')
          .margin({ bottom: 10 })
          
          // 热门推荐
          Column() {
            Row() {
              Text('热门推荐')
                .fontSize(18)
                .fontWeight(700)
              
              Blank()
              
              Text('查看更多 >')
                .fontSize(13)
                .fontColor('#999')
            }
            .width('100%')
            .margin({ bottom: 15 })
            
            // 产品列表（使用精选好物组件）
            GoodPick()
          }
          .width('100%')
          .padding(15)
          .backgroundColor('#fff')
          .margin({ bottom: 10 })
          
          // 分类导航
          Column() {
            Text('分类浏览')
              .fontSize(18)
              .fontWeight(700)
              .width('100%')
              .margin({ bottom: 15 })
            
            Grid() {
              ForEach(this.getCategoryList(), (category: string) => {
                GridItem() {
                  Column() {
                    Row()
                      .width(50)
                      .height(50)
                      .backgroundColor('#f5f5f5')
                      .borderRadius(25)
                      .margin({ bottom: 8 })
                    
                    Text(category)
                      .fontSize(13)
                      .fontColor('#333')
                  }
                }
              })
            }
            .columnsTemplate('1fr 1fr 1fr 1fr')
            .rowsGap(15)
            .columnsGap(15)
            .height(200)
          }
          .width('100%')
          .padding(15)
          .backgroundColor('#fff')
          .margin({ bottom: 10 })
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
    }
    .width('100%')
    .height('100%')
  }
  
  /**
   * 获取分类列表
   */
  getCategoryList(): string[] {
    switch (this.brandType) {
      case 'huawei':
        return ['手机', '平板', '笔记本', '台式机', '显示器', '路由器', '智慧屏', '其他']
      case 'harmony':
        return ['SUV', '轿车', '智能座舱', '自动驾驶', '车载配件', '服务', '社区', '其他']
      case 'smart':
        return ['空调', '冰箱', '洗衣机', '电视', '净化器', '扫地机', '台灯', '其他']
      case 'ecology':
        return ['耳机', '手表', '手环', '音箱', '键鼠', '充电器', '保护壳', '其他']
      default:
        return []
    }
  }
}
