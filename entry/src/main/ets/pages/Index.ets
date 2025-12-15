/**
 * 文件名：Index.ets
 * 功能说明：应用主入口页面，实现底部Tab导航
 * 
 * 这是整个应用的核心页面，负责：
 * 1. 底部Tab导航栏的展示
 * 2. 5个主要功能模块的切换（首页、分类、发现、购物车、我的）
 * 3. 自定义字体的注册
 * 4. 支持从其他页面直接跳转到指定Tab
 */

// 导入5个主要功能模块的组件
import Activity from './activity/Activity' // 发现页
import Classify from './category/Classify' // 分类页
import Home from './home/Home' // 首页
import ShoppingCart from './shoppingCart/ShoppingCart' // 购物车页
import UserCenter from './userCenter/UserCenter' // 个人中心页

// 导入 Axios 相关类型，用于网络请求（已注释的示例代码中使用）
import { AxiosError, AxiosResponse } from '@ohos/axios';
// 导入首页API模块（已注释的示例代码中使用）
import IndexApi from '../api/home';
// 导入 ArkUI 工具包中的字体和路由模块
import { font, router } from '@kit.ArkUI'

/**
 * MenuItemType 接口：定义底部菜单项的数据结构
 * @property icon - 图标名称，对应 resources/media 目录下的图片资源
 * @property text - 菜单文字，显示在图标下方
 */
interface MenuItemType {
  icon: string, // 图标资源名称
  text: string  // 菜单显示文字
}

/**
 * ParamsType 接口：定义路由跳转时传递的参数类型
 * @property index - 要跳转到的Tab索引（0-4）
 */
interface ParamsType {
  index: number // Tab索引值
}

/**
 * @Entry 装饰器：标记这是一个入口页面
 * 说明：HarmonyOS会自动将带有@Entry的组件注册为可路由的页面
 */
@Entry
/**
 * @Component 装饰器：标记这是一个自定义组件
 * 说明：所有的UI组件都需要使用@Component装饰器
 */
@Component
struct Index {
  /**
   * @State 装饰器：状态变量，当值改变时会自动更新UI
   * currentIndex：当前选中的Tab索引
   * 初始值为0，表示默认显示首页
   */
  @State currentIndex: number = 0
  
  /**
   * @State 装饰器：菜单列表数据
   * menus：包含5个底部导航菜单项的数组
   * 
   * 菜单说明：
   * - 首页：显示商品推荐、轮播图等
   * - 分类：显示商品分类列表
   * - 发现：显示新品、活动等
   * - 购物车：显示已添加的商品
   * - 我的：显示个人信息和设置
   */
  @State menus: MenuItemType[] = [
    { icon: 'ic_public_home_filled', text: '首页' },     // 索引0
    { icon: 'ic_public_view_grid', text: '分类' },        // 索引1
    { icon: 'ic_public_timer', text: '发现' },            // 索引2
    { icon: 'ic_public_appstore', text: '购物车' },       // 索引3
    { icon: 'ic_public_contacts', text: '我的' },         // 索引4
  ]

  /**
   * aboutToAppear 生命周期回调：组件即将出现时调用
   * 说明：这是组件创建后、显示前的最后一个回调，适合做初始化工作
   */
  aboutToAppear(): void {
    /**
     * 注册自定义字体iconfont
     * 
     * 参数说明：
     * - familyName: 'sysFont' - 字体家族名称，在代码中使用.fontFamily('sysFont')引用
     * - familySrc: '/utils/font/iconfont.ttf' - 字体文件路径
     * 
     * 作用：注册后可以在Text组件中使用iconfont图标字体
     * 使用方式：Text('\\ue717').fontFamily('sysFont')
     */
    font.registerFont({
      familyName: 'sysFont',
      familySrc: '/utils/font/iconfont.ttf'
    })

    /**
     * 功能直达进入页面
     * 
     * 逻辑说明：
     * 1. router.getParams() 获取路由跳转时传递的参数
     * 2. as ParamsType 进行类型断言
     * 3. ?.index 使用可选链操作符，如果params不存在则返回undefined
     * 4. || 0 如果index不存在，则默认为0（首页）
     * 
     * 使用场景：
     * - 从通知或其他页面跳转到此页面时，可以直接显示指定的Tab
     * - 例如：router.pushUrl({url: 'pages/Index', params: {index: 3}}) 直接打开购物车
     */
    this.currentIndex = (router.getParams() as ParamsType)?.index || 0
    
    /**
     * 网络请求示例代码（已注释）
     * 
     * 功能说明：
     * - IndexApi.getList() 调用API获取列表数据
     * - .then() 请求成功的处理
     * - .catch() 请求失败的处理
     * 
     * 这是一个标准的异步请求处理流程
     */
    // IndexApi.getList().then((res: AxiosResponse) => {
    //   console.log('list数据', JSON.stringify(res))
    // }).catch((err: AxiosError) => {
    //   console.log('err', err)
    // })
  }

  /**
   * @Builder 装饰器：自定义构建函数，用于构建可复用的UI结构
   * TabBarBuilder：构建底部Tab栏的单个菜单项
   * 
   * @param item - 菜单项数据（图标和文字）
   * @param index - 菜单项索引
   */
  @Builder
  TabBarBuilder(item: MenuItemType, index: number) {
    // Column：垂直布局容器，space参数设置子元素间距为4vp
    Column({ space: 4 }) {
      /**
       * Image：图片组件，显示菜单图标
       * 
       * 参数说明：
       * - $r(`app.media.${item.icon}`) 动态引用资源
       *   - $r() 是资源引用函数
       *   - app.media 表示图片资源目录
       *   - ${item.icon} 动态拼接图标名称
       * 
       * 属性说明：
       * - width(25) 设置图标宽度为25vp
       * - fillColor() 设置图标填充色
       *   - 当前Tab选中时显示红色 #ca141d（华为主题色）
       *   - 未选中时显示灰色 #808182
       */
      Image($r(`app.media.${item.icon}`))
        .width(25)
        .fillColor(index === this.currentIndex ? '#ca141d' : '#808182')
      
      /**
       * Text：文本组件，显示菜单文字
       * 
       * 属性说明：
       * - fontSize(12) 设置字体大小为12fp
       * - fontColor() 设置文字颜色
       *   - 选中状态：红色 #ca141d
       *   - 未选中状态：灰色 #808182
       */
      Text(item.text)
        .fontSize(12)
        .fontColor(index === this.currentIndex ? '#ca141d' : '#808182')
    }
  }

  /**
   * @Builder 装饰器：加载菜单对应的组件
   * TabEachBuilder：根据索引加载对应的页面组件
   * 
   * @param index - Tab索引（0-4）
   * 
   * 组件映射：
   * - 0: Home() 首页
   * - 1: Classify() 分类页
   * - 2: Activity() 发现页
   * - 3: ShoppingCart() 购物车
   * - 4: UserCenter() 个人中心
   */
  @Builder
  TabEachBuilder(index: number) {
    if (index === 0) {
      Home() // 首页组件
    } else if (index === 1) {
      Classify() // 分类组件
    } else if (index === 2) {
      Activity() // 发现组件
    } else if (index === 3) {
      ShoppingCart() // 购物车组件
    } else {
      UserCenter() // 个人中心组件
    }
  }

  /**
   * build 方法：构建UI界面
   * 说明：这是组件的核心方法，返回组件的UI结构
   */
  build() {
    // Column：垂直布局容器，作为根容器
    Column() {
      /**
       * Tabs：标签页容器组件
       * 
       * 参数说明：
       * - barPosition: BarPosition.End - Tab栏位置在底部
       *   - BarPosition.Start 在顶部
       *   - BarPosition.End 在底部
       * - index: this.currentIndex - 当前显示的Tab索引
       */
      Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {
        /**
         * ForEach：循环渲染组件
         * 
         * 参数说明：
         * - this.menus 数据源数组
         * - 回调函数接收两个参数：
         *   - item: 当前遍历的菜单项数据
         *   - index: 当前索引
         */
        ForEach(this.menus, (item: MenuItemType, index: number) => {
          /**
           * TabContent：Tab页内容容器
           * 说明：每个TabContent对应一个Tab页
           */
          TabContent() {
            // 加载对应索引的页面内容
            this.TabEachBuilder(index)
          }
          /**
           * tabBar：设置Tab栏显示内容
           * 说明：调用自定义的TabBarBuilder构建器
           */
          .tabBar(this.TabBarBuilder(item, index))
        })
      }
      /**
       * animationDuration(0)：设置Tab切换动画时长为0
       * 说明：禁用切换动画，实现瞬间切换效果
       */
      .animationDuration(0)
      /**
       * barBackgroundColor：设置Tab栏背景色
       * 说明：$r('app.color.main_bg') 引用颜色资源
       */
      .barBackgroundColor($r('app.color.main_bg'))
      /**
       * onChange：Tab切换事件监听
       * @param index - 切换后的Tab索引
       * 
       * 作用：当用户点击Tab时，更新currentIndex状态变量
       */
      .onChange((index: number) => {
        this.currentIndex = index
      })
      /**
       * divider：设置分割线样式
       * 
       * 参数说明：
       * - strokeWidth: 1 - 分割线宽度1vp
       * - color: '#ffeaeaea' - 分割线颜色（浅灰色）
       * 
       * 作用：在Tab栏上方显示一条分割线
       */
      .divider({
        strokeWidth: 1,
        color: '#ffeaeaea'
      })
    }
    /**
     * height('100%')：设置Column高度为100%
     * 说明：占满整个屏幕高度
     */
    .height('100%')
  }
}
