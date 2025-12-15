/**
 * 文件名：SearchShowPage.ets
 * 功能说明：搜索结果展示页面
 * 特点：筛选功能、双列/单列切换、排序功能
 */

import Navigate from '../../components/common/Navigate'
import { Chip, ChipSize, router } from '@kit.ArkUI'
import SearchFilter from './filter/SearchFilter'

interface RouterParams { searchTip: string }
interface filterListType { title: string, key: string, type: string }

@Entry
@Component
struct SearchPage {
  private filterList: filterListType[] = [
    { title: '综合', key: '1', type: 'common' },
    { title: '最新', key: '2', type: 'common' },
    { title: '评论数', key: '3', type: 'common' },
    { title: '价格', key: '4', type: 'upAndDown' },  // 支持升降序
    { title: '筛选', key: '5', type: 'common' },
  ]
  @State currentFilterCount: number = 0  // 当前选中的筛选项
  @State isUpAndDown: boolean = false  // 价格升降序
  @State drawerShow: boolean = false  // 筛选抽屉显示状态
  @State routerParams: RouterParams = { searchTip: '' }
  @State isBoxStyle: boolean = true  // true=双列，false=单列

  async aboutToAppear(): Promise<void> {
    const params = router.getParams() as RouterParams
    if (params) this.routerParams = params
  }

  build() {
    Column() {
      // 顶部搜索栏
      Navigate() {
        Row() {
          Image($r('app.media.ic_public_search')).width(22).fillColor('#5c5c5d')
          Chip({  // Chip组件：可关闭的标签
            label: { text: this.routerParams.searchTip, fontSize: 12 },
            size: ChipSize.SMALL,
            allowClose: true,
            onClose: () => { router.back() },
            onClicked: () => { router.back({ url: 'pages/search/SearchPage' }) }
          })
        }
        .backgroundColor('#fff').borderRadius(25).layoutWeight(1).padding(8).margin({ left: 15, right: 15 })

        // 切换列表样式按钮
        Text(this.isBoxStyle ? '\\ue678' : '\\ue677')  // 双列/单列图标
          .fontFamily('sysFont').fontSize(26)
          .onClick(() => { this.isBoxStyle = !this.isBoxStyle })
      }

      Column() {
        // 筛选栏
        Row() {
          ForEach(this.filterList, (item: filterListType, index: number) => {
            Row() {
              Text(item.title)
                .fontColor(this.currentFilterCount === index ? $r('app.color.main_color') : $r('app.color.gray_font'))
                .onClick(() => {
                  this.currentFilterCount = index
                  this.isUpAndDown = index === 3 ? !this.isUpAndDown : false  // 切换升降序
                  this.drawerShow = index === 4 ? true : false  // 打开筛选抽屉
                })
              // 价格排序的上下箭头
              if (item.key === '4') Column() {
                Image($r("app.media.arrow_up_filling")).width(10)
                  .fillColor(this.currentFilterCount === index && this.isUpAndDown ? $r('app.color.main_color') : $r('app.color.gray_font'))
                Image($r("app.media.arrow_down_filling")).width(10)
                  .fillColor(this.currentFilterCount === index && !this.isUpAndDown ? $r('app.color.main_color') : $r('app.color.gray_font'))
              }
            }
          })
        }
        .width('100%').justifyContent(FlexAlign.SpaceBetween).padding({ left: 5, right: 5, top: 15, bottom: 20 })

        // 商品列表
        List({ space: 10 }) {
          ForEach(Array.from({ length: 20 }), () => {
            ListItem() {
              Flex({
                direction: this.isBoxStyle ? FlexDirection.Column : FlexDirection.Row,
                alignItems: ItemAlign.Center
              }) {
                Image($r('app.media.classify01')).width(150)
                Column() {
                  Text('Mate 60 Pro').fontSize(14)
                  Text('6.88mm轻薄可靠|鸿蒙AI趣玩|后置5000万悬停自拍').fontSize(12).fontColor('#666').maxLines(1)
                  Blank()
                  Text('￥4599').fontSize(14).fontWeight(600)
                }
                .alignItems(HorizontalAlign.Start).width(this.isBoxStyle ? '100%' : 200).height(140).padding(20)
              }
              .width('100%').backgroundColor('#fff').borderRadius(12)
            }
          })
        }
        .lanes(this.isBoxStyle ? 2 : 1, 10)  // lanes：2列或1列
        .scrollBar(BarState.Off)
      }
      .width('100%').padding({ left: 10, top: 8, right: 10 })

      // 筛选抽屉
      if (this.drawerShow) {
        SearchFilter({ show: this.drawerShow })
      }
    }
    .width('100%').height('100%').backgroundColor($r('app.color.main_bg'))
  }
}