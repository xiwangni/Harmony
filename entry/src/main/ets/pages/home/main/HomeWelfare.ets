/**
 * 文件名：HomeWelfare.ets
 * 功能说明：首页福利专区组件
 * 
 * 这是首页的"新人有礼 福利专区"模块，展示：
 * 1. 标题和副标题
 * 2. "领10元劵"按钮
 * 3. 4个特惠商品
 * 
 * 商品类型：
 * - 用券价商品（显示"起"字）
 * - 限购商品（1元专区）
 */

/**
 * commodityType 接口：商品数据类型
 * @property id - 商品ID
 * @property imgUrl - 商品图片资源名
 * @property tip - 提示标签（如："用券价"、"限购1件"）
 * @property price - 价格
 * @property isSlowPrice - 是否显示"起"字
 */
interface commodityType {
  id: number              // 商品ID
  imgUrl: string          // 图片资源名（不含路径和扩展名）
  tip: string             // 提示标签
  price: number           // 价格
  isSlowPrice: boolean    // true表示价格后面显示"起"字
}

@Component
export struct HomeWelfare {

  /**
   * @State commodityList：商品列表
   * 包含4个福利商品
   */
  @State commodityList: commodityType[] = [
    {id: 1, imgUrl: 'classify020', tip: '用券价', price: 439, isSlowPrice: true},
    {id: 2, imgUrl: 'classify019', tip: '用券价', price: 439, isSlowPrice: true},
    {id: 3, imgUrl: 'classify018', tip: '限购1件', price: 1, isSlowPrice: false},
    {id: 4, imgUrl: 'classify017', tip: '限购1件', price: 1, isSlowPrice: false},
  ]
  
  build() {
    Column() {
      Column() {
        /**
         * 标题区域
         */
        Row() {
          /**
           * 左侧：标题和副标题
           */
          Column({ space: 6 }) {
            /**
             * 主标题
             */
            Text('新人有礼 福利专区')
              .fontSize(18)
              .fontWeight(700)
            /**
             * 副标题
             */
            Text('用券专区 | 一元专区 | 新人特惠')
              .fontSize(10)
              .fontColor('#ff858585')
          }
          .alignItems(HorizontalAlign.Start)

          /**
           * Blank：占位符，将右侧内容推到最右边
           */
          Blank()
          
          /**
           * 右侧：领券按钮
           */
          Row() {
            Text('领10元劵')
              .fontSize(12)
              .fontWeight(600)
            Image($r('app.media.ic_public_arrow_right'))
              .width(16)
          }
        }
        .width('100%')
        
        /**
         * 商品列表
         */
        Row() {
          /**
           * ForEach：循环渲染4个商品
           */
          ForEach(this.commodityList, (item: commodityType) => {
            Column() {
              /**
               * 商品图片
               * 资源：动态拼接（如：classify020）
               */
              Image($r(`app.media.${item.imgUrl}`))
                .width(50)
              
              /**
               * 提示标签
               * 内容："用券价"或"限购1件"
               * 样式：圆角、灰色背景、小字
               */
              Text(item.tip)
                .fontSize(10)
                .borderRadius(10)
                .fontColor('#666')
                .backgroundColor('#eee')
                .padding({
                  left: 8,
                  right: 8,
                  top: 3,
                  bottom: 3
                })
                .margin({
                  top: 8,
                  bottom: 6
                })
              
              /**
               * 价格
               * Text容器包含多个Span，组成复杂文本
               */
              Text() {
                /**
                 * Span：价格主体
                 * 格式：￥439
                 */
                Span(`￥${item.price}`)
                  .fontWeight(600)
                  .fontSize(14)
                /**
                 * Span："起"字（条件渲染）
                 * 说明：只在isSlowPrice为true时显示
                 * 效果："￥439起"
                 */
                if(item.isSlowPrice) 
                  Span('起')
                    .fontWeight(600)
                    .fontSize(10)
              }
            }
            /**
             * layoutWeight(1)：每个商品占据相等空间（25%）
             */
            .layoutWeight(1)
          })
        }
        .margin({
          top: 20
        })
      }
      /**
       * 内容容器属性
       * - 白色背景
       * - 圆角设计
       * - 内边距
       */
      .width('100%')
      .backgroundColor('#fff')
      .borderRadius(15)
      .padding(15)
    }
    /**
     * 根容器属性
     * - 左右外边距
     * - 上外边距
     */
    .width('100%')
    .padding({
      left: 12,
      right: 12
    })
    .margin({
      top: 8
    })
  }
}

export default HomeWelfare
