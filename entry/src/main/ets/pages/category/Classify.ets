/**
 * 文件名：Classify.ets
 * 功能说明：分类页面主组件
 * 包含顶部搜索栏和分类列表
 */

import ClassifyList from './classify/ClassifyList'  // 分类列表组件
import { router } from '@kit.ArkUI'  // 路由模块

@Component
struct Classify {
  build() {
    Column() {
      // 顶部搜索栏
      Row({ space: 10 }) {
        // 搜索框
        Row({ space: 5 }) {
          Image($r('app.media.ic_public_search'))  // 搜索图标
            .width(16)
            .fillColor('#5c5c5d')
          Text('请输入')  // 提示文字
            .fontSize(16)
            .fontColor('#5c5c5d')
            .onClick(() => {
              // 点击跳转到搜索页面
              router.pushUrl({
                url: 'pages/search/SearchPage'
              })
            })
        }
        .backgroundColor('#fff')
        .borderRadius(20)
        .layoutWeight(1)
        .padding(10)

        // 消息图标
        Image($r('app.media.ic_public_comments'))
          .width(22)
      }
      .width('100%')
      .height(58)
      .padding({
        left: 10,
        right: 10
      })

      // 分类列表部分
      ClassifyList()
        .layoutWeight(1)
    }
    .height('100%')
    .backgroundColor('#f1f3f5')
  }
}

export default Classify