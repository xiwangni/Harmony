/**
 * 文件名：PageTopNavBox.ets
 * 功能说明：商品详情页顶部导航组件
 * 特点：根据滚动高度切换导航样式、功能直达对话框
 */

import { router } from "@kit.ArkUI"

interface MenuItemType { icon: string, text: string }

// 功能直达对话框
@CustomDialog
struct CustomDialogExample {
  controller?: CustomDialogController
  menus: MenuItemType[] = [
    { icon: 'ic_public_home_filled', text: '首页' },
    { icon: 'ic_public_view_grid', text: '分页' },
    { icon: 'ic_public_timer', text: '发现' },
    { icon: 'ic_public_appstore', text: '购物车' },
    { icon: 'ic_public_contacts', text: '我的' },
  ]

  build() {
    Column() {
      Row() {
        Text('功能直达').fontSize('16.00fp').height(100).fontColor(Color.White)
        Text('\\ue604').fontFamily('sysFont').fontSize(24).fontColor(Color.White)
          .onClick(() => { this.controller?.close() })
      }.width('100%').height(50).justifyContent(FlexAlign.SpaceBetween)

      // 功能图标网格
      GridRow({ columns: 4, gutter: 10 }) {
        ForEach(this.menus, (item: MenuItemType, index: number) => {
          GridCol() {
            Column({ space: 8 }) {
              Image($r(`app.media.${item.icon}`)).width(25).fillColor(Color.White)
              Text(item.text).fontColor(Color.White).fontSize(12)
            }
          }
          .padding({ top: 15, bottom: 15 }).backgroundColor('#ff292929').borderRadius(10)
          .onClick(() => {
            this.controller?.close()
            router.pushUrl({ url: 'pages/Index', params: { index } })
          })
        })
      }.width("100%")
    }.padding({ left: 16, right: 16, bottom: 20 })
  }
}

@Component
export default struct PageTopNavBox {
  scrollToIndex?: (index: number) => void  // 滚动到指定索引的回调
  @Prop scrollYOffset: number  // 当前滚动偏移量
  @State menus: MenuItemType[] = [
    { icon: 'ic_public_home_filled', text: '商品' },
    { icon: 'ic_public_view_grid', text: '评价' },
    { icon: 'ic_public_timer', text: '参数' },
    { icon: 'ic_public_appstore', text: '详情' },
  ]
  @State currentIndex: number = 0
  dialogController: CustomDialogController = new CustomDialogController({
    builder: CustomDialogExample(),
    alignment: DialogAlignment.Top,
    width: '100%',
    backgroundColor: '#ff5a5757',
  })

  build() {
    Column() {
      // 根据滚动高度展示不同导航
      if (this.scrollYOffset < 50) {
        // 简化导航（半透明圆形按钮）
        Row() {
          Image($r('app.media.ic_public_back')).width(36).padding(8).fillColor(Color.White)
            .backgroundColor('#666').borderRadius(20).onClick(() => { router.back() })
          // 使用系统图标替代字体图标
          Image($r('app.media.ic_public_view_grid'))
            .width(36)
            .padding(8)
            .fillColor(Color.White)
            .backgroundColor('#666')
            .borderRadius(20)
            .onClick(() => { this.dialogController.open() })
        }.width('100%').padding({ left: 15, right: 15, top: 10 }).justifyContent(FlexAlign.SpaceBetween)
      } else {
        // 完整导航（带搜索框和Tab）
        Column() {
          Row({ space: 20 }) {
            Image($r('app.media.ic_public_back')).width(32).fillColor($r('app.color.gray_font'))
              .onClick(() => { router.back() })
            Row({ space: 5 }) {
              Image($r('app.media.ic_public_search')).width(16).fillColor('#5c5c5d')
              Text('请输入').fontSize(16).fontColor('#5c5c5d')
                .onClick(() => { router.pushUrl({ url: 'pages/search/SearchPage' }) })
            }.backgroundColor('#fff').borderRadius(20).layoutWeight(1).padding(10)
            // 使用系统图标替代字体图标
            Image($r('app.media.ic_public_view_grid'))
              .width(24)
              .fillColor($r('app.color.gray_font'))
              .onClick(() => { this.dialogController.open() })
          }.width('100%').padding({ left: 15, right: 15, top: 10 })

          // Tab导航
          Tabs({ index: this.currentIndex }) {
            ForEach(this.menus, (item: MenuItemType) => {
              TabContent() {}.tabBar(SubTabBarStyle.of(item.text)
                .indicator({ color: $r('app.color.main_color') })
                .labelStyle({ font: { size: 14 }, unselectedColor: $r('app.color.gray_font'), selectedColor: $r('app.color.main_color') })
              )
            })
          }
          .barBackgroundColor($r('app.color.main_bg')).height(50).padding({ left: 50, right: 50 })
          .onChange((index: number) => { this.scrollToIndex && this.scrollToIndex(index) })
        }.width('100%').backgroundColor($r('app.color.main_bg'))
      }
    }.position({ left: 0, top: 0 })
  }
}