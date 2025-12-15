/**
 * 文件名：Activity.ets
 * 功能说明：发现页面（活动页面）
 * 包含4个Tab：新品秀、玩转VMALL、玩转技巧、推荐
 */

import NewProduct from './product/NewProduct'  // 新品展示组件

// Tab数据类型
interface TabType {
  title: string  // Tab标题
}

@Component
struct Activity {
  @State bars: TabType[] = [
    { title: '新品秀' },      // Tab1
    { title: '玩转VMALL' },  // Tab2
    { title: '玩转技巧' },    // Tab3
    { title: '推荐' },        // Tab4
  ]
  @State currentIndex: number = 0  // 当前选中的Tab索引

  // TabBar样式构建器
  @Builder
  TabBarBuilder(item: TabType, index: number) {
    Column() {
      Text(item.title)
        .fontColor(index === this.currentIndex ? '#000' : '#666')  // 选中黑色，未选中灰色
        .fontSize(15)
        .fontWeight(600)
      Row() {  // 下划线
      }
      .width(15)
      .height(2)
      .backgroundColor(index === this.currentIndex ? '#000' : Color.Transparent)  // 选中显示黑色下划线
      .margin({
        top: 8
      })
    }
  }

  // Tab内容构建器
  @Builder
  TabEachBuilder(index: number) {
    if (index === 0) {
      NewProduct()  // 新品秀页面
    } else if (index === 1) {
      Text(index.toString())  // 占位
    } else if (index === 2) {
      Text(index.toString())  // 占位
    } else {
      Text(index.toString())  // 占位
    }
  }

  build() {
    // Tabs组件：$$双向绑定，允许Tab内部修改index
    Tabs({ index: $$this.currentIndex }) {
      ForEach(this.bars, (item: TabType, index: number) => {
        TabContent() {
          this.TabEachBuilder(index)
        }.tabBar(this.TabBarBuilder(item, index))
        .padding({ left: 15, right: 15 })
      })
    }
    .animationDuration(0)  // 禁用切换动画
    .backgroundColor('#f1f3f5')
  }
}

export default Activity
