/**
 * 文件名：HomeTab.ets
 * 功能说明：首页顶部标签切换组件
 * 
 * 这是首页顶部的标签栏，包含4个标签：
 * 1. 华为（默认选中，带下划线）
 * 2. 鸿蒙智行
 * 3. 华为智选
 * 4. 生态周边
 * 
 * 特点：
 * - 默认显示"华为"标签，带黑色下划线
 * - 其他标签为灰色，未选中状态
 * - 点击标签切换内容显示
 */

/**
 * @Component 装饰器：标记这是一个自定义组件
 * export：导出组件，供其他文件导入使用
 */
@Component
export struct HomeTab {
  // 当前选中的标签索引（0-华为 1-鸿蒙智行 2-华为智选 3-生态周边）
  @Link currentTab: number
  /**
   * build 方法：构建UI界面
   */
  build() {
    /**
     * Column：垂直布局容器
     */
    Column() {
      /**
       * Row：水平布局容器
       * 
       * 参数：
       * - space: 16 子元素间距16vp
       */
      Row({ space: 16 }) {
        /**
         * "华为"标签（选中状态）
         * 
         * Column：垂直布局，包含文字和下划线
         */
        Column() {
          Text('华为')
            .fontColor(this.currentTab === 0 ? '#000' : '#656565')
            .fontSize(14)
          
          // 仅在选中时显示下划线
          if (this.currentTab === 0) {
            Row()
              .width(15)
              .height(2)
              .backgroundColor('#000')
              .margin({ top: 8 })
          }
        }
        .onClick(() => {
          this.currentTab = 0  // 切换到华为
        })

        Text('鸿蒙智行')
          .fontColor(this.currentTab === 1 ? '#000' : '#656565')
          .fontSize(14)
          .onClick(() => {
            this.currentTab = 1  // 切换到鸿蒙智行
          })
        
        Text('华为智选')
          .fontColor(this.currentTab === 2 ? '#000' : '#656565')
          .fontSize(14)
          .onClick(() => {
            this.currentTab = 2  // 切换到华为智选
          })
        
        Text('生态周边')
          .fontColor(this.currentTab === 3 ? '#000' : '#656565')
          .fontSize(14)
          .onClick(() => {
            this.currentTab = 3  // 切换到生态周边
          })
      }
      /**
       * Row 的属性
       * 
       * - alignItems(VerticalAlign.Top) 子元素顶部对齐
       * 
       * 说明：因为"华为"标签下方有下划线（额外高度）
       * 使用顶部对齐可以让所有文字在同一水平线上
       */
      .alignItems(VerticalAlign.Top)
    }
    /**
     * Column 的属性
     * 
     * - width('100%') 宽度占满
     * - margin 上下边距
     *   - top: 18 上边距18vp
     *   - bottom: 12 下边距12vp
     */
    .width('100%')
    .margin({
      top: 18,
      bottom: 12
    })
  }
}

/**
 * 导出 HomeTab 组件
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import HomeTab from './main/HomeTab'
 */
export default HomeTab
