/**
 * 文件名：ImageSwiperPreview.ets
 * 功能说明：图片轮播预览组件
 * 
 * 这是一个图片轮播预览组件，提供：
 * 1. 图片轮播展示
 * 2. 点击图片全屏查看
 * 3. 图片计数显示（如：1/5）
 * 4. 全屏对话框预览
 * 
 * 使用场景：
 * - 商品详情页的商品图片轮播
 * - 需要展示多张图片的场景
 * 
 * 特点：
 * - 普通模式：轮播展示，右下角显示图片序号
 * - 全屏模式：点击进入全屏查看，可左右滑动
 */

/**
 * imageSwiperType 接口：图片数据类型
 * @property ImageUrl - 图片URL地址
 */
export interface imageSwiperType {
  ImageUrl: string
}

/**
 * @CustomDialog 装饰器：自定义对话框组件
 * 
 * 说明：
 * - 用于全屏查看图片
 * - 可以通过 CustomDialogController 控制显示/隐藏
 */
@CustomDialog
struct CustomDialogExample {
  /**
   * @Prop 装饰器：单向数据传递
   * defaultSwiperIndex：默认显示的图片索引
   * 
   * 说明：
   * - @Prop 从父组件接收数据
   * - 子组件可以修改，但不会影响父组件
   */
  @Prop defaultSwiperIndex: number
  
  /**
   * @Prop 装饰器：图片数组
   * imageSwiper：要展示的图片列表
   */
  @Prop imageSwiper: imageSwiperType[]
  
  /**
   * controller：对话框控制器
   * 
   * 说明：
   * - ? 表示可选，可能为undefined
   * - 用于控制对话框的打开和关闭
   */
  controller?: CustomDialogController

  /**
   * build 方法：构建全屏预览UI
   */
  build() {
    /**
     * Column：垂直布局容器
     */
    Column() {
      /**
       * 图片轮播区域
       * 
       * Column：容器
       * 
       * 属性说明：
       * - layoutWeight(1) 占据除底部文字外的所有空间
       * - justifyContent(FlexAlign.Center) 内容垂直居中
       */
      Column() {
        /**
         * Swiper：轮播组件
         */
        Swiper() {
          /**
           * ForEach：循环渲染图片
           */
          ForEach(this.imageSwiper, (item: imageSwiperType) => {
            /**
             * Image：图片组件
             * 
             * 属性说明：
             * - width('100%') 宽度占满
             * - height('100%') 高度占满
             * - objectFit(ImageFit.Contain) 保持纵横比，完整显示图片
             * - interpolation(ImageInterpolation.Medium) 中等质量的图片插值
             * 
             * 说明：
             * - ImageFit.Contain 确保图片完整显示，不裁剪
             * - ImageInterpolation 控制图片缩放时的质量
             * - 智能判断：如果是http/https开头则使用URL，否则使用资源引用
             */
            Image(item.ImageUrl.startsWith('http') ? item.ImageUrl : $r(`app.media.${item.ImageUrl}`))
              .width('100%')
              .height('100%')
              .objectFit(ImageFit.Contain)
              .interpolation(ImageInterpolation.Medium)
          })
        }
        /**
         * Swiper 的属性
         * 
         * - width('100%') 宽度占满
         * - height(360) 高度360vp
         * - index(this.defaultSwiperIndex) 初始显示的图片索引
         * - indicator(false) 不显示指示器（圆点）
         * - onChange 轮播切换时触发
         */
        .width('100%')
        .height(360)
        .index(this.defaultSwiperIndex)
        .indicator(false)
        .onChange((index: number) => {
          // 更新当前显示的图片索引
          this.defaultSwiperIndex = index
        })
      }
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)

      /**
       * 顶部控制栏（浮动显示）
       * 
       * Row：水平布局容器
       */
      Row() {
        /**
         * 图片计数显示
         * 
         * 格式：当前索引+1 / 总数量
         * 示例：1/5 表示共5张图片，当前是第1张
         * 
         * 属性说明：
         * - fontSize(25) 字体大小25fp
         * - margin({ top: 20 }) 上边距20vp
         * - width('100%') 宽度占满
         * - textAlign(TextAlign.Center) 文字居中对齐
         */
        Text(`${this.defaultSwiperIndex + 1}/${this.imageSwiper.length}`)
          .fontSize(25)
          .margin({ top: 20 })
          .width('100%')
          .textAlign(TextAlign.Center)

        /**
         * 返回按钮
         * 
         * 属性说明：
         * - fontFamily('sysFont') 使用自定义字体
         * - fontSize(26) 字体大小26fp
         * - position({ left: 20, top: 20 }) 绝对定位在左上角
         * - onClick 点击关闭对话框
         */
        Text('返回')
          .fontFamily('sysFont')
          .fontSize(26)
          .position({ left: 20, top: 20 })
          .onClick(() => {
            // 关闭对话框，返回普通模式
            if (this.controller != undefined) {
              this.controller.close()
            }
          })
      }.position({ left: 0, top: 0 })
    }
  }
}

/**
 * @Component 装饰器：图片轮播预览组件（普通模式）
 */
@Component
export struct ImageSwiperPreview {
  /**
   * @Prop 装饰器：图片数组
   * imageSwiper：要展示的图片列表
   */
  @Prop imageSwiper: imageSwiperType[]
  
  /**
   * @State 装饰器：图片计数提示文字
   * swiperTip：显示在图片右下角的计数文字
   * 
   * 初始值：1/图片总数
   */
  @State swiperTip: string = `1/${this.imageSwiper.length}`
  
  /**
   * @State 装饰器：当前图片索引
   * swiperIndex：当前显示的图片索引（从0开始）
   */
  @State swiperIndex: number = 0
  
  /**
   * dialogController：自定义对话框控制器
   * 
   * 作用：控制全屏预览对话框的打开和关闭
   * 
   * 配置说明：
   * - builder: CustomDialogExample 指定对话框内容
   * - autoCancel: true 点击遮罩层自动关闭
   * - onWillDismiss: 对话框即将关闭时的回调
   * - alignment: DialogAlignment.Center 居中显示
   * - offset: { dx: 0, dy: 0 } 偏移量为0
   * - customStyle: false 使用系统样式
   * - cornerRadius: 0 无圆角（全屏）
   * - width: '100%' 宽度占满屏幕
   * - height: '100%' 高度占满屏幕
   * - borderWidth: 0 无边框
   */
  dialogController: CustomDialogController | null = new CustomDialogController({
    builder: CustomDialogExample({
      defaultSwiperIndex: this.swiperIndex,
      imageSwiper: this.imageSwiper
    }),
    autoCancel: true,
    /**
     * onWillDismiss 回调：对话框即将关闭时触发
     * @param dismissDialogAction - 关闭动作对象
     * 
     * 说明：可以在这里判断关闭原因，决定是否允许关闭
     */
    onWillDismiss: (dismissDialogAction: DismissDialogAction) => {
      console.info("reason=" + JSON.stringify(dismissDialogAction.reason))
      console.log("dialog onWillDismiss")
      
      /**
       * 按返回键关闭
       * 
       * 说明：DismissReason.PRESS_BACK 表示用户按了返回键
       * dismissDialogAction.dismiss() 确认关闭对话框
       */
      if (dismissDialogAction.reason == DismissReason.PRESS_BACK) {
        dismissDialogAction.dismiss()
      }
      
      /**
       * 点击外部区域关闭
       * 
       * 说明：DismissReason.TOUCH_OUTSIDE 表示点击了遮罩层
       */
      if (dismissDialogAction.reason == DismissReason.TOUCH_OUTSIDE) {
        dismissDialogAction.dismiss()
      }
    },
    alignment: DialogAlignment.Center,
    offset: { dx: 0, dy: 0 },
    customStyle: false,
    cornerRadius: 0,
    width: '100%',
    height: '100%',
    borderWidth: 0,
  })

  /**
   * build 方法：构建普通预览UI
   */
  build() {
    /**
     * Column：垂直布局容器
     */
    Column() {
      /**
       * Swiper：轮播组件
       */
      Swiper() {
        /**
         * ForEach：循环渲染图片
         */
        ForEach(this.imageSwiper, (item: imageSwiperType) => {
          /**
           * Image：图片组件
           * 
           * 属性说明：
           * - width('100%') 宽度占满
           * - height('100%') 高度占满
           * - objectFit(ImageFit.Contain) 保持纵横比，完整显示图片
           * - interpolation(ImageInterpolation.Medium) 中等质量的图片插值
           * 
           * 智能判断：如果是http/https开头则使用URL，否则使用资源引用
           */
          Image(item.ImageUrl.startsWith('http') ? item.ImageUrl : $r(`app.media.${item.ImageUrl}`))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Contain)
            .interpolation(ImageInterpolation.Medium)
        })
      }
      /**
       * Swiper 的属性
       * 
       * - width('100%') 宽度占满
       * - height(360) 高度360vp
       * - indicator(false) 不显示默认指示器（因为有自定义计数显示）
       * - onChange 轮播切换时触发
       * - onClick 点击图片时打开全屏预览
       */
      .width('100%')
      .height(360)
      .indicator(false)
      .onChange((index: number) => {
        /**
         * 轮播切换时更新索引和提示文字
         * 
         * 说明：
         * - swiperIndex 更新当前索引
         * - swiperTip 更新显示文字，例如"2/5"
         */
        this.swiperIndex = index
        this.swiperTip = `${index + 1}/${this.imageSwiper.length}`
      })
      .onClick(() => {
        /**
         * 点击图片打开全屏预览对话框
         * 
         * 说明：调用 dialogController.open() 打开全屏预览
         */
        if (this.dialogController != null) {
          this.dialogController.open()
        }
      })

      /**
       * 图片计数显示（浮动在右下角）
       * 
       * 内容：例如 "1/5"
       * 
       * 属性说明：
       * - padding 内边距，让文字与背景有间距
       * - borderRadius(10) 圆角半径10vp
       * - backgroundColor('#eeebeb') 浅灰色背景
       * - opacity(0.6) 透明度60%，半透明效果
       * - fontSize(12) 字体大小12fp
       * - position({ right: 10, bottom: 10 }) 绝对定位在右下角
       * 
       * 作用：
       * - 让用户知道当前查看的是第几张图片
       * - 知道总共有多少张图片
       */
      Text(this.swiperTip)
        .padding({
          left: 10,
          right: 10,
          top: 3,
          bottom: 3
        })
        .borderRadius(10)
        .backgroundColor('#eeebeb')
        .opacity(0.6)
        .fontSize(12)
        .position({ right: 10, bottom: 10 })
    }
  }
}