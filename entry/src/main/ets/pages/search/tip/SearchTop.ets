/**
 * 文件名：SearchTop.ets
 * 功能说明：商城头条组件（热门搜索排行榜）
 * 显示热门搜索排行榜列表
 */

import IndexApi from '../../../api/search'  // 搜索API
import { querySearchRankingType } from '../../../api/search/type'  // 类型定义

@Component
struct SearchTop {
  @State searchRanking: querySearchRankingType[] = []  // 热门搜索排行榜数据

  async aboutToAppear(): Promise<void> {
    this.searchRanking = await IndexApi.querySearchRanking()  // 获取排行榜数据
  }

  build() {
    Column() {
      // 头图（热门推荐标题）
      Image($r("app.media.hot_recommend_wap"))
        .width('100%')

      // 排行榜列表
      List({ space: 10 }) {
        ForEach(this.searchRanking, (item: querySearchRankingType, index: number) => {
          ListItem() {
            Row({ space: 10 }) {
              Text((index + 1).toString())  // 排名序号
                .fontSize(13)
              Image(item.photoURL)  // 商品图片
                .width(50).height(50).backgroundColor('#fff')
              Text(item.title)  // 商品标题
                .fontSize(13)
            }
          }
        })
      }
    }
    .padding({ left: 15, right: 15 })
    .width('100%')
  }
}

export default SearchTop
