/**
 * 文件名：Navigate.ets
 * 功能说明：通用顶部导航组件
 * 
 * 这是一个可复用的顶部导航栏组件，提供：
 * 1. 左侧返回按钮
 * 2. 自定义中间内容区域（通过BuilderParam传入）
 * 
 * 使用场景：
 * - 各个二级页面的顶部导航
 * - 需要返回功能的页面
 * 
 * 使用示例：
 * Navigate() {
 *   Text('页面标题')
 * }
 */

// 导入路由模块，用于页面返回功能
import { router } from '@kit.ArkUI'

/**
 * @Component 装饰器：标记这是一个自定义组件
 * 说明：可以在其他页面中复用此组件
 */
@Component
struct Navigate {
  /**
   * @BuilderParam 装饰器：构建器参数
   * ContentBuilder：允许父组件传入自定义的UI内容
   * 
   * 说明：
   * - @BuilderParam 是一种特殊的参数类型
   * - 可以接收一个UI构建函数作为参数
   * - 默认值是 defaultBuilder（空实现）
   * 
   * 作用：实现组件内容的灵活定制
   * 例如：可以传入标题、搜索框等任意UI元素
   */
  @BuilderParam ContentBuilder: () => void = this.defaultBuilder

  /**
   * @Builder 装饰器：默认构建器
   * defaultBuilder：默认的内容构建器（空实现）
   * 
   * 说明：如果父组件没有传入ContentBuilder，则使用此默认实现
   */
  @Builder
  defaultBuilder() {
    // 空实现，不显示任何内容
  }

  /**
   * build 方法：构建UI界面
   * 说明：这是组件的核心方法，返回组件的UI结构
   */
  build() {
    /**
     * Row：水平布局容器
     * 说明：将返回按钮和自定义内容横向排列
     */
    Row() {
      /**
       * Image：图片组件，显示返回按钮图标
       * 
       * 参数说明：
       * - $r('app.media.ic_public_back') 引用返回图标资源
       * 
       * 属性说明：
       * - width(26) 设置图标宽度为26vp
       * - margin({ left: 15 }) 左边距15vp，增加点击区域
       * - onClick 点击事件处理
       */
      Image($r('app.media.ic_public_back'))
        .width(26)
        .margin({ left: 15 })
        /**
         * onClick 事件：点击返回按钮时触发
         * 
         * 功能：调用router.back()返回上一个页面
         * 
         * 说明：
         * - router.back() 会关闭当前页面，返回到前一个页面
         * - 类似于浏览器的后退功能
         */
        .onClick(() => {
          router.back()
        })
      
      /**
       * this.ContentBuilder()：调用父组件传入的内容构建器
       * 
       * 说明：在这里渲染父组件传入的自定义内容
       * 例如：标题文字、搜索框等
       */
      this.ContentBuilder()
    }
    /**
     * Row 的属性设置
     * 
     * margin({ right: 15, top: 10 })：设置外边距
     * - right: 15 右边距15vp
     * - top: 10 上边距10vp，与状态栏保持距离
     */
    .margin({ right: 15, top: 10 })
  }
}

/**
 * 导出 Navigate 组件
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import Navigate from '../components/common/Navigate'
 */
export default Navigate
