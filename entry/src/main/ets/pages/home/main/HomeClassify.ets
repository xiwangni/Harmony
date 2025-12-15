/**
 * 文件名：HomeClassify.ets
 * 功能说明：首页分类菜单组件
 * 
 * 这是首页的横向滚动分类菜单，展示多个分类入口：
 * - 智慧办公
 * - 智慧家居
 * - 华为手机
 * - 音乐娱乐
 * - 运动健康
 * - 等20个分类项
 * 
 * 特点：
 * - 横向滚动（两行显示）
 * - 自定义滚动条
 * - Grid网格布局
 */

import { router } from '@kit.ArkUI'

/**
 * ClassifyListType 接口：分类项数据类型
 * @property text - 分类名称
 * @property category - 商品分类（用于跳转）
 */
interface ClassifyListType {
  text: string          // 分类名称（如："智慧办公"）
  category: string      // 商品分类
}

@Component
struct HomeClassify {
  /**
   * scroller：滚动控制器
   * 作用：控制横向滚动和自定义滚动条
   */
  private scroller: Scroller = new Scroller()
  
  /**
   * @State classifyList：分类列表数据
   * 包含20个分类项
   */
  @State classifyList: ClassifyListType[] = [
    {text:'手机', category: 'phone'},
    {text:'穿戴', category: 'wearable'},
    {text:'平板', category: 'tablet'},
    {text:'笔记本', category: 'laptop'},
    {text:'耳机音响', category: 'audio'},
    {text:'智能家居', category: 'smart_home'},
    {text:'出行车品', category: 'travel'},
    {text:'全屋智能', category: 'whole_house'},
    {text:'配件中心', category: 'audio'},
    {text:'直播间', category: 'phone'},
    {text:'生态周边', category: 'wearable'},
    {text:'家庭绿电', category: 'smart_home'},
    {text:'鸿蒙智家', category: 'smart_home'},
    {text:'鸿蒙智行', category: 'travel'},
    {text:'乾坤智驾', category: 'travel'},
    {text:'国家补贴', category: 'phone'},
    {text:'教育优惠', category: 'tablet'},
    {text:'她之选', category: 'wearable'},
    {text:'企业商用', category: 'laptop'},
    {text:'以旧换新', category: 'phone'},
  ]

  build() {
    Column() {
      /**
       * Scroll：横向滚动容器
       */
      Scroll(this.scroller) {
        /**
         * Grid：网格布局
         * 说明：将分类项排列成2行10列的网格
         */
        Grid() {
          /**
           * ForEach：循环渲染分类项
           */
          ForEach(this.classifyList, (item: ClassifyListType, index:number) => {
            GridItem() {
              Column() {
                /**
                 * Image：分类图标
                 * 资源：classify01-classify20（动态拼接）
                 * 说明：index+1是因为图片从01开始编号
                 */
                Image($r(`app.media.classify0${index+1}`))
                  .width(50)
                /**
                 * Text：分类名称
                 */
                Text(item.text)
                  .fontSize(12)
                  .fontColor('#fd262626')
              }
              .width('100%')
              .height('100%')
              .onClick(() => {
                // 点击跳转到分类商品列表
                router.pushUrl({
                  url: 'pages/category/CategoryProductList',
                  params: {
                    category: item.category,
                    categoryName: item.text
                  }
                })
              })
            }
          })
        }
        /**
         * Grid 的属性
         * - columnsTemplate：列模板，10列，每列宽度相等（1fr）
         * - rowsTemplate：行模板，2行，每行高度相等（1fr）
         * - height(150)：总高度150vp
         * - width('200%')：宽度为容器的200%，实现横向滚动
         */
        .columnsTemplate('1fr 1fr 1fr 1fr 1fr 1fr 1fr 1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr')
        .height(150)
        .width('200%')
      }
      /**
       * Scroll 的属性
       * - scrollable：设置为横向滚动
       * - scrollBar：隐藏系统滚动条（使用自定义滚动条）
       */
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)

      /**
       * ScrollBar：自定义滚动条
       * 
       * 参数：
       * - scroller：关联的滚动控制器
       * - direction：横向滚动条
       * - state：显示状态为On
       */
      ScrollBar({ scroller: this.scroller, direction: ScrollBarDirection.Horizontal, state: BarState.On }) {
        /**
         * Text：滚动条滑块
         * 说明：使用空Text组件作为滑块
         */
        Text()
          .width(15)
          .height(5)
          .borderRadius(10)
          .backgroundColor('#000')
      }
      /**
       * ScrollBar 的属性
       * - width(30)：滚动条宽度30vp
       * - borderRadius(5)：圆角5vp
       * - backgroundColor('#ededed')：浅灰色背景
       */
      .width(30)
      .borderRadius(5)
      .backgroundColor('#ededed')
    }
    /**
     * Column 的属性
     * - margin：外边距
     * - padding：内边距
     */
    .margin({
      left: 12,
      right: 12,
      top: 10
    })
    .padding({
      bottom: 5
    })
  }
}

export default HomeClassify