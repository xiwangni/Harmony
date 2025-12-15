/**
 * 文件名：HomeHeader.ets
 * 功能说明：首页头部组件
 * 
 * 这是首页顶部的导航栏组件，包含：
 * 1. 华为Logo
 * 2. 搜索框（带自动轮播的搜索提示）
 * 3. 消息图标
 * 4. 登录按钮
 * 
 * 特点：
 * - 搜索提示每3秒自动切换
 * - 点击搜索框跳转到搜索页面
 * - 点击登录跳转到登录页面
 */

// 导入路由模块，用于页面跳转
import { router } from '@kit.ArkUI'
// 导入首页API，用于获取搜索提示列表
import IndexApi from '../../../api/home';
// 导入常量，用于存储搜索提示和当前用户
import { SEARCH_TIP, CURRENT_USER, USER_AVATAR } from '../../../utils/constant';

/**
 * @Component 装饰器：标记这是一个自定义组件
 */
@Component
struct HomeHeader {
  /**
   * @StorageLink 装饰器：当前登录用户
   * currentUser：存储当前登录用户的手机号
   */
  @StorageLink(CURRENT_USER) currentUser: string = ''
  
  /**
   * @StorageLink 装饰器：用户头像
   * userAvatar：存储用户ID到头像URL的映射
   */
  @StorageLink(USER_AVATAR) userAvatar: Record<string, string> = {}
  
  /**
   * @State 装饰器：搜索提示列表
   * tipList：存储从API获取的搜索提示文字数组
   * 
   * 示例数据：['华为Mate XT 非凡大师', '耳机', '笔记本电脑']
   */
  @State tipList: string[] = []
  
  /**
   * @State 装饰器：当前显示的提示索引
   * findTipsCount：指向 tipList 中当前要显示的提示索引
   * 
   * 逻辑：每3秒自动递增，循环显示所有提示
   */
  @State findTipsCount: number = 0
  
  /**
   * timer：定时器ID
   * 类型：number
   * 初始值：-1（表示未初始化）
   * 
   * 作用：保存 setInterval 返回的定时器ID，用于清除定时器
   */
  private timer: number = -1

  /**
   * 获取当前用户的头像 URL
   */
  getCurrentUserAvatar(): string {
    if (!this.currentUser) {
      return ''  // 未登录，返回空
    }
    return this.userAvatar[this.currentUser] || ''  // 返回用户头像，如果没有则返回空
  }
  
  /**
   * aboutToAppear 生命周期回调：组件即将出现时调用
   * 使用 async 关键字，因为需要等待异步操作完成
   * 
   * 执行流程：
   * 1. 请求搜索提示列表
   * 2. 启动定时器，自动切换提示
   */
  async aboutToAppear(): Promise<void> {
    /**
     * 请求输入框的提示文案列表
     * 使用 await 等待异步请求完成
     */
    await this.getTipList()
    
    /**
     * 开启定时器用于切换提示文案
     */
    this.findTipsCountChange()
  }

  /**
   * getTipList 方法：获取搜索提示列表
   * 使用 async 关键字，因为API调用是异步的
   * 
   * 作用：从API获取搜索提示数据并保存到 tipList
   */
  async getTipList(): Promise<void> {
    // 调用API获取提示列表，并赋值给 tipList
    this.tipList = await IndexApi.getTipList()
  }

  /**
   * findTipsCountChange 方法：启动搜索提示切换定时器
   * 
   * 逻辑：
   * 1. 清除之前的定时器（如果有）
   * 2. 创建新的定时器，每3秒切换一次提示
   * 3. 索引递增，到达末尾后重置为0（循环显示）
   */
  findTipsCountChange(): void {
    // 清除之前的定时器，避免重复创建
    clearInterval(this.timer)
    
    /**
     * setInterval：每3秒执行一次
     * 
     * 逻辑：
     * - 如果当前索引 >= 数组长度-1，重置为0
     * - 否则索引+1
     * 
     * 效果：循环显示所有搜索提示
     */
    this.timer = setInterval(() => {
      if (this.findTipsCount >= this.tipList.length - 1) {
        this.findTipsCount = 0
      } else {
        this.findTipsCount++
      }
    }, 3000)  // 3000毫秒 = 3秒
  }

  /**
   * aboutToDisappear 生命周期回调：组件即将销毁时调用
   * 
   * 作用：清除定时器，防止内存泄漏
   * 
   * 重要性：非常重要！
   * - 如果不清除，定时器会一直运行
   * - 可能导致内存泄漏和性能问题
   */
  aboutToDisappear(): void {
    clearInterval(this.timer)
  }

  /**
   * build 方法：构建UI界面
   */
  build() {
    /**
     * Row：水平布局容器
     * 
     * 参数：
     * - space: 10 子元素间距10vp
     */
    Row({ space: 10 }) {
      /**
       * Image：华为Logo
       * 
       * 属性：
       * - width(80) 宽度80vp
       */
      Image($r('app.media.logo_red'))
        .width(80)
      
      /**
       * 搜索框
       * 
       * Row：水平布局，包含搜索图标和提示文字
       */
      Row() {
        /**
         * Image：搜索图标
         * 
         * 属性：
         * - width(22) 宽度22vp
         * - fillColor('#5c5c5d') 深灰色填充
         */
        Image($r('app.media.ic_public_search'))
          .width(22)
          .fillColor('#5c5c5d')
        
        /**
         * Text：搜索提示文字
         * 
         * 内容：this.tipList[this.findTipsCount]
         * 说明：显示当前索引对应的提示文字
         * 
         * 属性：
         * - backgroundColor(Color.Transparent) 透明背景
         * - fontColor 灰色文字
         * - textOverflow 文字溢出时显示省略号
         * - maxLines(1) 最多显示1行
         * - layoutWeight(1) 占据剩余空间
         */
        Text(this.tipList[this.findTipsCount])
          .backgroundColor(Color.Transparent)
          .fontColor($r('app.color.gray_font'))
          .textOverflow({
            overflow: TextOverflow.Ellipsis
          })
          .maxLines(1)
          .layoutWeight(1)
      }
      /**
       * Row（搜索框）的属性
       * 
       * - backgroundColor('#e5e7e9') 浅灰色背景
       * - borderRadius(25) 圆角半径25vp，呈现椭圆形
       * - layoutWeight(1) 占据剩余空间
       * - padding(10) 内边距10vp
       * - onClick 点击事件：跳转到搜索页面
       */
      .backgroundColor('#e5e7e9')
      .borderRadius(25)
      .layoutWeight(1)
      .padding(10)
      .onClick(() => {
        /**
         * 点击搜索框的处理逻辑：
         * 
         * 1. 将当前提示文字保存到 AppStorage
         *    - AppStorage 是应用级状态管理
         *    - setOrCreate 方法：如果不存在则创建，存在则更新
         *    - SEARCH_TIP 是键名（常量）
         *    - this.tipList[this.findTipsCount] 是当前提示文字
         * 
         * 2. 跳转到搜索页面
         *    - router.pushUrl 方法跳转到指定路由
         *    - url: 'pages/search/SearchPage' 搜索页面路径
         * 
         * 作用：让搜索页面可以获取到用户点击的提示文字
         */
        AppStorage.setOrCreate(SEARCH_TIP, this.tipList[this.findTipsCount])
        router.pushUrl({
          url: 'pages/search/SearchPage'
        })
      })

      /**
       * Image：消息图标
       * 
       * 属性：
       * - width(28) 宽度28vp
       */
      Image($r('app.media.ic_public_comments'))
        .width(28)
        .onClick(() => {
          router.pushUrl({ url: 'pages/user/CustomerServicePage' })
        })
      
      if (this.currentUser) {
        /**
         * 已登录：显示用户头像
         */
        if (this.getCurrentUserAvatar()) {
          // 显示用户选择的头像（HTTP 图片）
          Image(this.getCurrentUserAvatar())
            .width(32)
            .height(32)
            .borderRadius(16)
            .objectFit(ImageFit.Cover)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/Index',
                params: { index: 4 }  // 跳转到我的Tab（索引4）
              })
            })
        } else {
          // 默认头像
          Image($r('app.media.ic_header_logo'))
            .width(32)
            .height(32)
            .borderRadius(16)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/Index',
                params: { index: 4 }  // 跳转到我的Tab（索引4）
              })
            })
        }
      } else {
        /**
         * Text：登录按钮
         * 
         * 内容："登录"
         * 
         * 属性：
         * - fontSize(16) 字体大小16fp
         * - onClick 点击事件：跳转到登录页面
         */
        Text('登录')
          .fontSize(16)
          .onClick(() => {
            /**
             * 跳转到登录页面
             * 
             * router.pushUrl：页面跳转方法
             * url: 'pages/login/Login' 登录页面路径
             */
            router.pushUrl({
              url: 'pages/login/Login'
            })
          })
      }
    }
    /**
     * Row 根容器的属性
     * 
     * - width('100%') 宽度占满
     * - height(58) 高度58vp
     * - backgroundColor('#f1f3f5') 浅灰色背景
     * - padding 左右内边距各10vp
     */
    .width('100%')
    .height(58)
    .backgroundColor('#f1f3f5')
    .padding({
      left: 10,
      right: 10
    })
  }
}

/**
 * 导出 HomeHeader 组件
 */
export default HomeHeader