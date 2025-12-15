/**
 * 文件名：SearchPage.ets
 * 功能说明：搜索页面
 * 
 * 特点：
 * 1. 最近搜索记录（持久化存储）
 * 2. 猜你想搜（API获取）
 * 3. 搜索去重和排序
 */

import Navigate from '../../components/common/Navigate'  // 导航组件
import { router } from '@kit.ArkUI'  //路由
import IndexApi from '../../api/home'  // API
import SearchTop from './tip/SearchTop'  // 商城头条组件
import { RECENT_SEARCH_LIST, SEARCH_TIP } from '../../utils/constant'  // 常量

// 路由参数类型
interface RouterParams {
  searchTip?: string  // 搜索提示关键词
}

@Entry
@Component
struct SearchPage {
  @State searchValue: string = ''  // 搜索框输入值
  @State tipList: string[] = []  // 猜你想搜列表
  @StorageLink(RECENT_SEARCH_LIST) recentSearchList: string[] = []  // 最近搜索（持久化）
  @StorageLink(SEARCH_TIP) searchTip: string = ''  // 来自首页的搜索提示
  @State routerParams: RouterParams = {}

  async aboutToAppear(): Promise<void> {
    this.tipList = await IndexApi.getTipList()  // 获取搜索提示列表
  }

  onPageShow(): void {
    this.searchValue = ''
    const params = router.getParams() as RouterParams
    if (params) {
      this.routerParams = params
      this.searchValue = this.routerParams?.searchTip || ''  // 接收路由参数
    }
  }

  // 搜索处理函数
  searchTipHandler(value: string) {
    // 跳转到搜索结果页
    router.pushUrl({
      url: 'pages/search/SearchShowPage',
      params: { searchTip: value }
    })
    
    // 更新最近搜索（去重+置顶）
    const index = this.recentSearchList.findIndex(item => item === value)
    if (index !== -1) {  // 数据存在需要提到第一个
      this.recentSearchList.splice(index, 1)
    }
    this.recentSearchList.unshift(value)  // 添加到最前面
  }

  // 搜索按钮Builder
  @Builder
  searchTipButtonBuilder(item: string) {
    Button(item)
      .backgroundColor('#ffe3e3e3')
      .controlSize(ControlSize.SMALL)
      .fontColor($r('app.color.gray_font'))
      .margin({ right: 10, top: 10 })
      .onClick(() => {
        this.searchTipHandler(item)  // 点击快捷搜索
      })
  }

  build() {
    Column() {
      // 顶部搜索栏
      Navigate() {
        Search({
          value: this.searchValue,
          placeholder: this.searchTip || '请输入'
        })
          .backgroundColor('#fff')
          .layoutWeight(1)
          .margin({
            left: 15,
            right: 15
          })
          .onChange((value: string) => {
            this.searchValue = value
          })

        Text('搜索')
          .fontWeight(600)
          .fontColor(Color.Black)
          .onClick(() => {
            const value: string = this.searchValue || this.searchTip
            this.searchTipHandler(value)
          })
      }

      Scroll() {
        Column() {
          // 最近搜索
          if (this.recentSearchList.length > 0) Column() {
            Row() {
              Text('最近搜索')
                .fontWeight(500)
              Blank()
              Image($r('app.media.delete'))  // 删除图标
                .width(22)
                .onClick(() => {
                  this.recentSearchList = []  // 清空最近搜索
                })
            }
            .width('100%')

            // 最近搜索列表（标签形式）
            Flex({ wrap: FlexWrap.Wrap }) {
              ForEach(this.recentSearchList, (item: string) => {
                this.searchTipButtonBuilder(item)
              })
            }.width('100%')
            .margin({
              top: 10
            })
          }
          .width('100%')
          .padding({ left: 15, right: 15, top: 15 })

          // 猜你想搜
          Column() {
            Row() {
              Text('猜你想搜')
                .fontWeight(500)
            }
            .width('100%')

            Flex({ wrap: FlexWrap.Wrap }) {
              ForEach(this.tipList, (item: string) => {
                this.searchTipButtonBuilder(item)
              })
            }
            .width('100%')
          }
          .width('100%')
          .padding({ left: 15, right: 15, top: 15 })

          // 商城头条
          SearchTop()
        }
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.main_bg'))
  }
}