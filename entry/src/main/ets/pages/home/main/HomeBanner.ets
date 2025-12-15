/**
 * 文件名：HomeBanner.ets
 * 功能说明：首页轮播图组件
 * 
 * 这是首页的轮播图区域，展示5张Banner图片：
 * - banner01：第1张广告图
 * - banner02：第2张广告图
 * - banner03：第3张广告图
 * - banner04：第4张广告图
 * - banner05：第5张广告图
 * 
 * 特点：
 * - 自动轮播（3秒切换一次）
 * - 圆点指示器（白色）
 * - 圆角设计（borderRadius: 10）
 * 
 * 使用的组件：Swiper（轮播容器组件）
 */

/**
 * @Component 装饰器：标记这是一个自定义组件
 * export：导出组件，供其他文件导入使用
 */
@Component
export struct HomeBanner {

  /**
   * build 方法：构建UI界面
   */
  build() {
    /**
     * Swiper：轮播容器组件
     * 
     * 说明：HarmonyOS 提供的轮播图组件
     * 可以自动滚动展示多个子组件
     */
    Swiper(){
      /**
       * Image：第1张轮播图
       * 
       * 资源：$r('app.media.banner01')
       * 
       * 属性：
       * - objectFit(ImageFit.Cover) 覆盖填充，保持比例裁剪
       *   - ImageFit.Cover 确保图片填满容器，可能会裁剪边缘
       *   - 视觉效果更好，不会有留白
       * - width('100%') 宽度占满容器
       * - height(200) 固定高度200vp，让轮播图更加醒目
       */
      Image($r('app.media.banner01'))
        .objectFit(ImageFit.Cover)
        .width('100%')
        .height(200)
      
      /**
       * Image：第2张轮播图
       * 
       * 资源：$r('app.media.banner02')
       * 属性：同第1张
       */
      Image($r('app.media.banner02'))
        .objectFit(ImageFit.Cover)
        .width('100%')
        .height(200)
      
      /**
       * Image：第3张轮播图
       * 
       * 资源：$r('app.media.banner03')
       * 属性：同第1张
       */
      Image($r('app.media.banner03'))
        .objectFit(ImageFit.Cover)
        .width('100%')
        .height(200)
      
      /**
       * Image：第4张轮播图
       * 
       * 资源：$r('app.media.banner04')
       * 属性：同第1张
       */
      Image($r('app.media.banner04'))
        .objectFit(ImageFit.Cover)
        .width('100%')
        .height(200)
      
      /**
       * Image：第5张轮播图
       * 
       * 资源：$r('app.media.banner05')
       * 属性：同第1张
       */
      Image($r('app.media.banner05'))
        .objectFit(ImageFit.Cover)
        .width('100%')
        .height(200)
    }
    /**
     * Swiper 的属性
     * 
     * width：宽度设置
     * - '100%' 占满容器宽度
     * 
     * height：高度设置
     * - 200 固定高度200vp，让轮播图更醒目
     * 
     * margin：外边距
     * - left: 12 左边距12vp
     * - right: 12 右边距12vp
     * - top: 10 顶部边距10vp
     * - bottom: 10 底部边距10vp
     * 
     * 说明：左右留出12vp的空白，不紧贴屏幕边缘，上下留出空间
     */
    .width('100%')
    .height(200)
    .margin({
      left: 12,
      right: 12,
      top: 10,
      bottom: 10
    })
    /**
     * borderRadius(10)：设置圆角
     * 
     * 说明：
     * - 圆角半径为10vp
     * - 让轮播图呈现圆角矩形效果
     * - 更加美观，符合现代UI设计规范
     */
    .borderRadius(10)
    /**
     * autoPlay(true)：自动播放
     * 
     * 说明：
     * - 启用自动轮播功能
     * - 默认每隔几秒（通常是3秒）自动切换到下一张
     * - 用户也可以手动滑动切换
     */
    .autoPlay(true)
    /**
     * interval(3000)：轮播间隔时间
     * 
     * 说明：
     * - 每3000毫秒（3秒）自动切换到下一张
     * - 让用户有足够时间查看当前内容
     */
    .interval(3000)
    /**
     * loop(true)：循环播放
     * 
     * 说明：
     * - 播放到最后一张后，自动回到第一张
     * - 实现无限循环轮播效果
     */
    .loop(true)
    /**
     * indicator：指示器样式
     * 
     * 参数：
     * - Indicator.dot() 圆点指示器
     *   - selectedColor(Color.White) 选中的圆点为白色
     * 
     * 说明：
     * - 在轮播图底部显示5个圆点
     * - 当前显示的图片对应的圆点为白色
     * - 其他圆点为半透明白色
     * 
     * 作用：让用户知道当前是第几张图片，总共有几张
     */
    .indicator(
      Indicator.dot()
        .selectedColor(Color.White)
    )
  }
}

/**
 * 导出 HomeBanner 组件
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import HomeBanner from './main/HomeBanner'
 */
export default HomeBanner
