/**
 * 文件名：Drawer.ets
 * 功能说明：抽屉（侧边栏）组件
 * 
 * 这是一个从右侧滑入的抽屉组件，提供：
 * 1. 半透明黑色遮罩层
 * 2. 从右侧滑入的白色内容区域
 * 3. 滑入动画效果
 * 4. 支持自定义内容和底部区域
 * 
 * 使用场景：
 * - 商品详情页的规格选择
 * - 筛选条件面板
 * - 侧边菜单
 * 
 * 使用示例：
 * if (this.showDrawer) {
 *   Drawer({ show: $showDrawer }) {
 *     // 内容区域
 *   } footer: {
 *     // 底部区域
 *   }
 * }
 */

// 导入路由模块（虽然此组件未使用，但保留了导入）
import { router } from '@kit.ArkUI'

/**
 * @Component 装饰器：标记这是一个自定义组件
 */
@Component
struct Drawer {
  /**
   * @Link 装饰器：双向绑定变量
   * show：控制抽屉显示/隐藏状态
   * 
   * 说明：
   * - @Link 实现父子组件间的双向数据绑定
   * - 子组件中修改 show 值，父组件的值也会同步更新
   * - 使用时需要在父组件中用 $ 符号传递：Drawer({ show: $showDrawer })
   */
  @Link show: boolean
  
  /**
   * @State 装饰器：状态变量
   * widthSize：抽屉的宽度
   * 
   * 说明：初始值为0，组件出现时会动画到260
   * 实现从0到260的滑入动画效果
   */
  @State widthSize: number = 0
  
  /**
   * @BuilderParam 装饰器：内容构建器参数
   * ContentBuilder：抽屉主体内容
   * 
   * 说明：父组件可以传入自定义的内容区域
   */
  @BuilderParam ContentBuilder: () => void = this.defaultContentBuilder
  
  /**
   * @BuilderParam 装饰器：底部构建器参数
   * FooterBuilder：抽屉底部内容（如确认按钮等）
   * 
   * 说明：父组件可以传入自定义的底部区域
   */
  @BuilderParam FooterBuilder: () => void = this.defaultFooterBuilder

  /**
   * @Builder 装饰器：默认内容构建器
   * 说明：如果父组件没有传入ContentBuilder，则使用此默认实现（空）
   */
  @Builder
  defaultContentBuilder() {
    // 空实现
  }

  /**
   * @Builder 装饰器：默认底部构建器
   * 说明：如果父组件没有传入FooterBuilder，则使用此默认实现（空）
   */
  @Builder
  defaultFooterBuilder() {
    // 空实现
  }

  /**
   * aboutToAppear 生命周期回调：组件即将出现时调用
   * 
   * 作用：实现抽屉滑入动画
   */
  aboutToAppear(): void {
    /**
     * setTimeout：延迟执行
     * 
     * 说明：延迟一小段时间后开始动画
     * 如果不延迟，动画可能不会播放
     */
    setTimeout(() => {
      /**
       * animateTo：动画函数
       * 
       * 参数说明：
       * - duration: 500 动画持续500毫秒
       * - 回调函数中修改状态变量，会自动产生动画效果
       * 
       * 效果：抽屉宽度从0动画到260，实现滑入效果
       */
      animateTo({ duration: 500 }, () => {
        this.widthSize = 260
      })
    })
  }

  /**
   * build 方法：构建UI界面
   */
  build() {
    /**
     * Stack：堆叠布局容器
     * 
     * 参数说明：
     * - alignContent: Alignment.End 内容靠右对齐
     * 
     * 说明：
     * - Stack 会将子组件层叠放置
     * - 第一个子组件在底层（遮罩）
     * - 第二个子组件在上层（抽屉内容）
     */
    Stack({ alignContent: Alignment.End }) {
      /**
       * 遮罩层
       * 
       * Column：垂直布局容器（这里实际是一个纯色矩形）
       * 
       * 属性说明：
       * - width('100%') 宽度占满屏幕
       * - height('100%') 高度占满屏幕
       * - backgroundColor(Color.Black) 黑色背景
       * - align(Alignment.Top) 顶部对齐
       * - opacity(.5) 透明度50%，实现半透明效果
       * - onClick 点击遮罩层时关闭抽屉
       * 
       * 作用：
       * - 遮挡下层页面内容
       * - 点击遮罩层可关闭抽屉
       */
      Column()
        .width('100%')
        .height('100%')
        .backgroundColor(Color.Black)
        .align(Alignment.Top)
        .opacity(.5)
        .onClick(() => {
          // 点击遮罩层，设置 show 为 false，关闭抽屉
          this.show = false
        })

      /**
       * 抽屉主体
       * 
       * Column：垂直布局容器
       */
      Column() {
        /**
         * 内容区域
         * 
         * Column：内容容器
         * 
         * 属性说明：
         * - width('100%') 宽度占满抽屉
         * - flexGrow(1) 弹性增长，占据剩余空间
         * 
         * 说明：
         * - 调用 ContentBuilder() 渲染父组件传入的内容
         * - flexGrow(1) 确保内容区域占据除底部外的所有空间
         */
        Column() {
          this.ContentBuilder()
        }
        .width('100%')
        .flexGrow(1)

        /**
         * 底部区域
         * 
         * Row：水平布局容器
         * 
         * 属性说明：
         * - width('100%') 宽度占满抽屉
         * 
         * 说明：调用 FooterBuilder() 渲染父组件传入的底部内容
         * 通常放置"确定"、"取消"等按钮
         */
        Row() {
          this.FooterBuilder()
        }
        .width('100%')
      }
      /**
       * 抽屉主体的属性
       * 
       * - width(this.widthSize) 宽度为widthSize（会从0动画到260）
       * - height('100%') 高度占满屏幕
       * - backgroundColor(Color.White) 白色背景
       * - align(Alignment.End) 靠右对齐
       * - borderRadius({ topLeft: 20, bottomLeft: 20 }) 左侧圆角
       * 
       * 说明：
       * - 从右侧滑入效果是通过 width 从0到260的动画实现的
       * - 左侧圆角让抽屉更美观
       */
      .width(this.widthSize)
      .height('100%')
      .backgroundColor(Color.White)
      .align(Alignment.End)
      .borderRadius({
        topLeft: 20,
        bottomLeft: 20
      })
    }
    /**
     * Stack 的属性
     * 
     * - width('100%') 宽度占满屏幕
     * - height('100%') 高度占满屏幕
     * - position({ left: 0, top: 0 }) 绝对定位在左上角
     * 
     * 说明：
     * - 使用绝对定位让抽屉覆盖在页面内容之上
     * - 占满整个屏幕，确保遮罩层能覆盖所有内容
     */
    .width('100%').height('100%').position({ left: 0, top: 0 })
  }
}

/**
 * 导出 Drawer 组件
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import Drawer from '../components/common/Drawer'
 */
export default Drawer
