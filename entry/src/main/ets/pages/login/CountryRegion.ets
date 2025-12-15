/**
 * 文件名：CountryRegion.ets
 * 功能说明：国家/地区选择页面
 * 
 * 特点：
 * 1. 按字母分组的国家列表
 * 2. 右侧字母导航快速定位
 * 3. 选择后返回登录页面
 */

import { CountryData, orderByLetter } from '../../viewModal/orderByLetterData';  // 国家数据
import { router } from '@kit.ArkUI';  // 路由
import Navigate from '../../components/common/Navigate';  // 导航组件

@Entry
@Component
struct CountryRegion {
  @State message: string = 'Hello World';
  @State currentTab: number = 0  // 当前滚动到的字母索引
  private scrollerForList: Scroller = new Scroller()  // 列表滚动控制器

  // Builder：列表组头样式（字母）
  @Builder
  itemHead(text: string) {
    Text(text.toUpperCase())  // 大写字母
      .fontSize(20)
      .width("100%")
      .fontColor(Color.Gray)
  }

  build() {
    Column() {
      // 顶部导航
      Navigate() {
        Text('国家/地区')
          .fontSize(22)
          .width('100%')
          .margin(20)
      }

      // 搜索框
      Row() {
        Image($r('app.media.ic_public_search'))
          .width(22)
          .fillColor('#5c5c5d')
        TextInput({
          placeholder: '搜索'
        })
          .backgroundColor(Color.Transparent)
      }
      .backgroundColor('#fff3f0f0')
      .borderRadius(20)
      .padding({
        left: 10,
        right: 10
      })
      .margin(15)

      // 提示文字
      Text('已支持短信验证码登录的国家/地区')
        .width('100%')
        .fontColor('#666')
        .padding({ left: 15 })

      // 国家列表（按字母分组）
      List({ space: 20, initialIndex: 0, scroller: this.scrollerForList }) {
        // 遍历所有字母分组（a-z）
        ForEach(Object.keys(orderByLetter), (item: string) => {
          // ListItemGroup：分组列表，带组头
          ListItemGroup({ header: this.itemHead(item) }) {
            // 遍历该字母下的所有国家
            ForEach(Object(orderByLetter)[item], (order: CountryData) => {
              ListItem() {
                Text(order.label)  // 显示国家和区号，如："中国 +86"
                  .width("100%")
                  .height(50)
                  .fontSize(18)
                  .fontColor('#666')
                  .backgroundColor(0xFFFFFF)
              }
              .onClick(() => {
                // 点击后返回登录页面，并传递选中的国家数据
                router.back({
                  url: 'pages/Login',
                  params: {
                    label: order.label
                  }
                })
              })
            })
          }
          .divider({ strokeWidth: 1, color: '#ccc' })  // 分组之间的分界线
          .padding({ left: 15, right: 15 })
        })
      }
      .layoutWeight(1)
      .onScrollIndex((start: number, end: number, center: number) => {
        this.currentTab = start  // 更新当前滚动到的字母索引
      })
      .margin({ top: 10 })

      // 右侧字母导航（浮动）
      Column() {
        ForEach(Object.keys(orderByLetter), (item: string, index: number) => {
          Text(item.toUpperCase())
            .fontSize(14)
            .height(26)
            .fontColor(this.currentTab === index ? '#007dff' : '#666')  // 当前字母高亮
            .onClick(() => {
              this.scrollerForList.scrollToIndex(index)  // 点击字母滚动到对应位置
            })
        })
      }
      .width(10)
      .position({
        right: 10,
        top: 120
      })
    }
  }
}
