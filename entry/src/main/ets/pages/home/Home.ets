/**
 * 文件名：Home.ets
 * 功能说明：首页主组件
 * 
 * 这是华为商城首页的主容器组件，负责：
 * 1. 整合所有首页子组件
 * 2. 实现页面滚动功能
 * 3. "回到顶部"按钮的显示与控制
 * 4. 渐变背景设置
 * 
 * 子组件包括：
 * - HomeHeader：头部搜索栏
 * - HomeTab：顶部标签切换
 * - HomeBanner：轮播图
 * - HomeClassify：分类菜单
 * - HomeWelfare：福利专区
 * - HomeRecommend：甄选推荐
 * - HomeSubarea：专区展示
 * - GoodPick：精选好物
 */

// 导入首页各个子组件
import HomeBanner from './main/HomeBanner';         // 轮播图组件
import HomeClassify from './main/HomeClassify';     // 分类菜单组件
import HomeRecommend from './main/HomeRecommend';   // 推荐商品组件
import HomeSubarea from './main/HomeSubarea';       // 专区展示组件
import HomeTab from './main/HomeTab';               // 顶部标签组件
import HomeWelfare from './main/HomeWelfare';       // 福利专区组件
import HomeHeader from './main/HomeHeader';         // 头部组件
import GoodPick from '../../components/common/GoodPick';  // 精选好物通用组件

/**
 * @Component 装饰器：标记这是一个自定义组件
 */
@Component
struct Home {
  /**
   * scroller：滚动控制器
   * 类型：Scroller
   * 
   * 作用：
   * - 控制 Scroll 组件的滚动行为
   * - 获取当前滚动位置
   * - 执行滚动到指定位置等操作
   */
  scroller: Scroller = new Scroller()
  
  /**
   * @State 装饰器：状态变量（未使用）
   * message：测试用消息
   */
  @State message: string = 'Hello World';
  
  /**
   * @State 装饰器：是否显示"回到顶部"按钮
   * isShowGoTopButton：控制回到顶部按钮的显示/隐藏
   * 
   * 逻辑：当页面向下滚动超过500px时显示按钮
   */
  @State isShowGoTopButton: boolean = false
  
  /**
   * @State 装饰器：当前选中的品牌标签
   * currentTab：0-华为 1-鸿蒙智行 2-华为智选 3-生态周边
   */
  @State currentTab: number = 0

  /**
   * aboutToAppear 生命周期回调：组件即将出现时调用
   * 
   * 说明：
   * - 记录日志，用于调试
   * - 注释掉的代码可以实现页面加载时自动滚动到指定位置
   */
  aboutToAppear(): void {
    console.log('home aboutToAppear')

    /**
     * 自动滚动示例（已注释）
     * 说明：可以让页面加载时自动滚动到yOffset=100的位置
     */
    // this.scroller.scrollTo({ xOffset: 0, yOffset: 100 })
  }

  /**
   * build 方法：构建UI界面
   */
  build() {
    /**
     * Column：垂直布局容器（根容器）
     */
    Column() {
      /**
       * 头部组件
       * 包含：logo、搜索框、登录按钮
       * 固定在顶部，不随页面滚动
       */
      HomeHeader()

      /**
       * Scroll：可滚动容器
       * 
       * 参数：
       * - this.scroller 滚动控制器
       * 
       * 作用：包含所有可滚动的内容
       */
      Scroll(this.scroller) {
        /**
         * Column：内容容器
         */
        Column() {

          HomeTab({ currentTab: $currentTab })  // 传递状态给HomeTab
          
          // 根据当前Tab显示不同内容
          if (this.currentTab === 0) {
            // 华为 - 默认内容
            HomeBanner()      // 轮播图（5张banner图）
            HomeClassify()    // 分类菜单（横向滚动）
            HomeWelfare()     // 福利专区（新人有礼等）
            HomeRecommend()   // 甄选推荐
            // 专区1 - 手机专区
            HomeSubarea({ title: '手机专区', category: 'phone' })
            // 专区2 - 电脑专区
            HomeSubarea({ title: '电脑专区', category: 'laptop' })
            // 专区3 - 智能家居专区
            HomeSubarea({ title: '智能家居专区', category: 'smart_home' })
            // 好物精选 - 随机显示商品
            GoodPick({ category: 'random', count: 20 })
              .margin({ left: 15, right: 15 })
          } else if (this.currentTab === 1) {
            // 鸿蒙智行
            Column() {
              Text('鸿蒙智行')
                .fontSize(24)
                .fontWeight(700)
                .margin({ top: 20, bottom: 10 })
              
              Text('智能汽车生态，为您带来全新出行体验')
                .fontSize(14)
                .fontColor('#666')
                .margin({ bottom: 20 })
              
              // 显示鸿蒙智行相关内容
              GoodPick({ category: 'travel', count: 20 })
                .margin({ left: 15, right: 15 })
            }
            .width('100%')
            .padding(15)
          } else if (this.currentTab === 2) {
            // 华为智选
            Column() {
              Text('华为智选')
                .fontSize(24)
                .fontWeight(700)
                .margin({ top: 20, bottom: 10 })
              
              Text('精选优质智能家居产品，打造智慧生活')
                .fontSize(14)
                .fontColor('#666')
                .margin({ bottom: 20 })
              
              // 显示华为智选相关内容
              GoodPick({ category: 'smart_home', count: 20 })
                .margin({ left: 15, right: 15 })
            }
            .width('100%')
            .padding(15)
          } else {
            // 生态周边
            Column() {
              Text('生态周边')
                .fontSize(24)
                .fontWeight(700)
                .margin({ top: 20, bottom: 10 })
              
              Text('耳机、手表、配件等丰富产品线')
                .fontSize(14)
                .fontColor('#666')
                .margin({ bottom: 20 })
              
              // 显示生态周边相关内容
              GoodPick({ category: 'audio', count: 20 })
                .margin({ left: 15, right: 15 })
            }
            .width('100%')
            .padding(15)
          }
        }
        /**
         * Column 的属性
         * 
         * - width('100%') 宽度占满
         * - margin({ bottom: 15 }) 底部边距15vp
         */
        .width('100%')
        .margin({ bottom: 15 })
      }
      /**
       * Scroll 的属性
       * 
       * - width('100%') 宽度占满
       * - layoutWeight(1) 弹性增长，占据剩余空间
       * - onWillScroll 滚动监听事件
       */
      .width('100%')
      .layoutWeight(1)
      .onWillScroll(() => {
        /**
         * 滚动事件处理
         * 
         * 逻辑：
         * 1. 获取当前垂直滚动偏移量
         * 2. 如果滚动超过500px，显示"回到顶部"按钮
         * 3. 否则隐藏按钮
         */
        const scrollYOffset = this.scroller.currentOffset().yOffset
        this.isShowGoTopButton = scrollYOffset > 500 ? true : false
      })

      /**
       * "回到顶部"按钮
       * 
       * 条件渲染：只在 isShowGoTopButton 为 true 时显示
       */
      if (this.isShowGoTopButton) 
        /**
         * Button：圆形按钮
         * 
         * 参数：
         * - type: ButtonType.Circle 圆形按钮
         * - stateEffect: true 启用按下效果
         */
        Button({ type: ButtonType.Circle, stateEffect: true }) {
          /**
           * Image：回到顶部图标
           * 
           * 属性：
           * - width(20) 图标宽度20vp
           * - fillColor('#666') 图标颜色深灰色
           */
          Image($r('app.media.ic_public_backtotop'))
            .width(20)
            .fillColor('#666')
        }
        /**
         * Button 的属性
         * 
         * - width(35), height(35) 按钮尺寸35x35
         * - backgroundColor('#fff') 白色背景
         * - shadow 阴影效果，让按钮有立体感
         * - position 绝对定位在右下角
         * - onClick 点击事件：滚动到顶部
         */
        .width(35)
        .height(35)
        .backgroundColor('#fff')
        .shadow({
          radius: 3,      // 阴影半径
          color: '#666',  // 阴影颜色
          offsetX: 2,     // X轴偏移
          offsetY: 2      // Y轴偏移
        })
        .position({
          bottom: 10,     // 距离底部10vp
          right: 10       // 距离右侧10vp
        })
        .onClick(() => {
          /**
           * 点击按钮，滚动到顶部
           * 
           * scrollEdge(Edge.Top)：滚动到顶部边缘
           */
          this.scroller.scrollEdge(Edge.Top)
        })
    }
    /**
     * Column 根容器的属性
     * 
     * - width('100%'), height('100%') 占满整个屏幕
     * - linearGradient 线性渐变背景
     *   - angle: 180 从上到下渐变
     *   - colors: 从浅灰(#fefefe)渐变到深灰(#f2f4f5)
     * 
     * 作用：让页面背景有微妙的渐变效果，更美观
     */
    .width('100%')
    .height('100%')
    .linearGradient({
      angle: 180, // 渐变角度，180表示从上往下渐变
      colors: [['#fefefe', 0], ['#f2f4f5', 1]]
    })

  }
}

/**
 * 导出 Home 组件
 */
export default Home