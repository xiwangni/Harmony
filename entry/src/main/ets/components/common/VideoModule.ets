/**
 * 文件名：VideoModule.ets
 * 功能说明：视频播放组件
 * 
 * 这是一个封装的视频播放器组件，提供：
 * 1. 视频播放/暂停控制
 * 2. 自定义播放按钮
 * 3. 视频播放状态监听
 * 4. 设备兼容性检测
 * 
 * 使用场景：
 * - 商品详情页的视频展示
 * - 活动页面的视频播放
 * 
 * 特点：
 * - 隐藏系统默认控制栏，使用自定义UI
 * - 点击视频暂停，点击播放按钮开始播放
 * - 检测设备类型，预览器中显示提示
 */

// 导入设备信息工具包，用于获取设备类型
import { deviceInfo } from '@kit.BasicServicesKit';

/**
 * @Component 装饰器：标记这是一个自定义组件
 */
@Component
struct VideoModule {
  /**
   * @State 装饰器：视频源
   * videoSrc：视频文件路径
   * 
   * 说明：
   * - $rawfile() 引用 rawfile 目录下的原始文件
   * - video1.mp4 是视频文件名
   */
  @State videoSrc: Resource = $rawfile('video1.mp4')
  
  /**
   * @State 装饰器：预览图
   * previewUri：视频播放前显示的封面图
   * 
   * 说明：用户点击播放前会显示此图片
   */
  @State previewUri: Resource = $r('app.media.classify02')
  
  /**
   * @State 装饰器：播放速度
   * curRate：当前播放速率
   * 
   * 说明：
   * - Speed_Forward_1_00_X 表示1倍速（正常速度）
   * - 可选值：0.75倍、1.25倍、2倍等
   */
  @State curRate: PlaybackSpeed = PlaybackSpeed.Speed_Forward_1_00_X
  
  /**
   * @State 装饰器：是否自动播放
   * isAutoPlay：控制视频是否自动播放
   * 
   * 说明：false 表示需要用户手动点击播放
   */
  @State isAutoPlay: boolean = false
  
  /**
   * @State 装饰器：是否显示控制栏
   * showControls：控制是否显示系统默认的控制栏
   * 
   * 说明：false 表示隐藏系统控制栏，使用自定义控制UI
   */
  @State showControls: boolean = false
  
  /**
   * @State 装饰器：播放状态
   * isPlay：当前是否正在播放
   * 
   * 说明：用于控制播放按钮的显示/隐藏
   */
  @State isPlay: boolean = false
  
  /**
   * @State 装饰器：设备类型
   * deviceType：当前设备类型
   * 
   * 说明：用于判断是否在真机上运行
   * 某些功能在预览器中不可用
   */
  @State deviceType: string = ''
  
  /**
   * controller：视频控制器
   * 
   * 说明：
   * - VideoController 用于控制视频的播放、暂停、停止等
   * - 通过此控制器可以代码控制视频行为
   */
  controller: VideoController = new VideoController()

  /**
   * aboutToAppear 生命周期回调：组件即将出现时调用
   * 
   * 作用：获取设备类型信息
   */
  aboutToAppear() {
    /**
     * 获取设备类型
     * 
     * 说明：
     * - deviceInfo.deviceType 返回设备类型字符串
     * - 如：'phone'、'tablet'、'2in1'等
     * - 预览器中可能返回空字符串
     */
    this.deviceType = deviceInfo.deviceType
  }

  /**
   * build 方法：构建UI界面
   */
  build() {
    /**
     * 检查设备类型
     * 
     * 说明：如果 deviceType 有值，说明在真机或模拟器上运行
     * 否则在预览器中，显示提示信息
     */
    if (this.deviceType) {
      /**
       * Stack：堆叠布局容器
       * 说明：将视频和播放按钮层叠在一起
       */
      Stack() {
        /**
         * Video：视频组件
         * 
         * 参数说明：
         * - src: 视频源文件
         * - previewUri: 预览封面图
         * - currentProgressRate: 播放速率
         * - controller: 视频控制器
         */
        Video({
          src: this.videoSrc,
          previewUri: this.previewUri,
          currentProgressRate: this.curRate,
          controller: this.controller
        })
          /**
           * 视频组件的属性
           * 
           * - width('100%') 宽度占满容器
           * - height('100%') 高度占满容器
           * - autoPlay(false) 不自动播放
           * - controls(false) 不显示系统控制栏
           */
          .width('100%')
          .height('100%')
          .autoPlay(this.isAutoPlay)
          .controls(this.showControls)
          /**
           * onStart 事件：视频开始播放时触发
           * 说明：记录日志，可用于数据统计
           */
          .onStart(() => {
            console.info('onStart')
          })
          /**
           * onPause 事件：视频暂停时触发
           */
          .onPause(() => {
            console.info('onPause')
          })
          /**
           * onFinish 事件：视频播放完成时触发
           * 说明：可以在这里实现播放完成后的逻辑
           */
          .onFinish(() => {
            console.info('onFinish')
          })
          /**
           * onError 事件：视频加载或播放出错时触发
           * 说明：可以在这里显示错误提示
           */
          .onError(() => {
            console.info('onError')
          })
          /**
           * onStop 事件：视频停止时触发
           */
          .onStop(() => {
            console.info('onStop')
          })
          /**
           * onPrepared 事件：视频准备就绪时触发
           * @param e - 包含视频总时长的对象
           * 
           * 说明：
           * - 视频加载完成，可以开始播放时触发
           * - e.duration 是视频的总时长（秒）
           */
          .onPrepared((e?: DurationObject) => {
            if (e != undefined) {
              console.info('onPrepared is ' + e.duration)
            }
          })
          /**
           * onSeeking 事件：开始拖动进度条时触发
           * @param e - 包含拖动目标时间的对象
           */
          .onSeeking((e?: TimeObject) => {
            if (e != undefined) {
              console.info('onSeeking is ' + e.time)
            }
          })
          /**
           * onSeeked 事件：拖动进度条完成时触发
           * @param e - 包含最终定位时间的对象
           */
          .onSeeked((e?: TimeObject) => {
            if (e != undefined) {
              console.info('onSeeked is ' + e.time)
            }
          })
          /**
           * onUpdate 事件：视频播放进度更新时触发
           * @param e - 包含当前播放时间的对象
           * 
           * 说明：每隔一段时间触发一次，可用于更新进度条
           */
          .onUpdate((e?: TimeObject) => {
            if (e != undefined) {
              console.info('onUpdate is ' + e.time)
            }
          })
          /**
           * onClick 事件：点击视频时触发
           * 
           * 功能：点击视频暂停播放
           */
          .onClick(() => {
            this.isPlay = false
            this.controller.pause() // 调用控制器暂停播放
          })

        /**
         * 播放按钮
         * 
         * 说明：只在暂停状态（!this.isPlay）时显示
         */
        if (!this.isPlay) {
          /**
           * Row：水平布局容器
           * 说明：用于居中显示播放按钮
           */
          Row() {
            /**
             * Button：播放按钮
             */
            Button() {
              /**
               * Text：播放图标
               * 
               * 说明：
               * - '\ue717' 是iconfont字体中播放图标的Unicode编码
               * - fontFamily('sysFont') 使用注册的自定义字体
               * - fontSize(26) 图标大小26fp
               * - fontColor('#fff') 白色图标
               */
              Text('\ue717')
                .fontFamily('sysFont')
                .fontSize(26)
                .fontColor('#fff')
            }
            /**
             * 播放按钮的点击事件
             * 
             * 功能：开始播放视频
             */
            .onClick(() => {
              this.isPlay = true
              this.controller.start() // 调用控制器开始播放
            })
            /**
             * 播放按钮的属性
             * 
             * - type(ButtonType.Circle) 圆形按钮
             * - backgroundColor('#33484444') 半透明灰色背景
             * - padding(10) 内边距10vp
             */
            .type(ButtonType.Circle)
            .backgroundColor('#33484444')
            .padding(10)
          }
        }

        /**
         * 以下是已注释的调试控制按钮
         * 
         * 说明：
         * - 这些按钮用于开发调试
         * - 可以测试视频的各种功能
         * - 实际发布时应保持注释状态
         */
        // Row() {
        //   Button('src').onClick(() => {
        //     this.videoSrc = $rawfile('video1.mp4') // 切换视频源
        //   }).margin(5)
        //   Button('previewUri').onClick(() => {
        //     this.previewUri = $r('app.media.classify03') // 切换视频预览海报
        //   }).margin(5)
        //   Button('controls').onClick(() => {
        //     this.showControls = !this.showControls // 切换是否显示视频控制栏
        //   }).margin(5)
        // }
        //
        // Row() {
        //   Button('start').onClick(() => {
        //     this.controller.start() // 开始播放
        //   }).margin(2)
        //   Button('pause').onClick(() => {
        //     this.controller.pause() // 暂停播放
        //   }).margin(2)
        //   Button('stop').onClick(() => {
        //     this.controller.stop() // 结束播放
        //   }).margin(2)
        //   Button('reset').onClick(() => {
        //     this.controller.reset() // 重置AVPlayer
        //   }).margin(2)
        //   Button('setTime').onClick(() => {
        //     this.controller.setCurrentTime(10, SeekMode.Accurate) // 精准跳转到视频的10s位置
        //   }).margin(2)
        // }
        //
        // Row() {
        //   Button('rate 0.75').onClick(() => {
        //     this.curRate = PlaybackSpeed.Speed_Forward_0_75_X // 0.75倍速播放
        //   }).margin(5)
        //   Button('rate 1').onClick(() => {
        //     this.curRate = PlaybackSpeed.Speed_Forward_1_00_X // 原倍速播放
        //   }).margin(5)
        //   Button('rate 2').onClick(() => {
        //     this.curRate = PlaybackSpeed.Speed_Forward_2_00_X // 2倍速播放
        //   }).margin(5)
        // }
      }
    } else {
      /**
       * 预览器提示
       * 
       * 说明：
       * - 当设备类型为空时显示
       * - 表示在预览器环境中视频无法加载
       * - 需要在真机或模拟器上查看效果
       */
      Text('预览器无法加载视频')
        .margin({ top: 50 })
    }
  }
}

/**
 * DurationObject 接口：视频时长对象类型
 * @property duration - 视频总时长（秒）
 */
interface DurationObject {
  duration: number;
}

/**
 * TimeObject 接口：时间对象类型
 * @property time - 时间值（秒）
 * 
 * 说明：用于进度更新、拖动等事件的参数
 */
interface TimeObject {
  time: number;
}

/**
 * 导出 VideoModule 组件
 */
export default VideoModule