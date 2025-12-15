/**
 * 文件名：NewProduct.ets
 * 功能说明：新品展示页面
 * 
 * 特点：
 * 1. 商品预约卡片
 * 2. 视频播放模块
 * 3. 垂直滚动列表
 */

import VideoModule from '../../../components/common/VideoModule'  // 视频播放组件

@Component
struct NewProduct {
  build() {
    Scroll() {
      Column() {

        // 预约卡片1
        Column() {
          Image($r('app.media.car'))  // 商品图片
            .width('100%')
            .borderRadius({
              topLeft: 15,
              topRight: 15
            })
          Row() {
            Text('8月6日 14:30 正式开启')
              .fontWeight(600)
            Button('立即预约')
              .controlSize(ControlSize.SMALL)
              .buttonStyle(ButtonStyleMode.NORMAL)
              .fontColor('#000')
          }
          .width('100%')
          .justifyContent(FlexAlign.SpaceAround)
          .padding({
            top: 15,
            bottom: 15
          })
        }
        .backgroundColor('#fff')
        .width('100%')
        .borderRadius(15)
        .margin({ top: 6, bottom: 6 })

        // 视频卡片
        Column() {
          VideoModule()  // 视频播放组件
            .height(180)
          Row() {
            Text('8月6日 14:30 正式开启')
              .fontWeight(600)
          }
          .width('100%')
          .justifyContent(FlexAlign.SpaceAround)
          .padding({
            top: 15,
            bottom: 15
          })
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(230)
        .borderRadius(15)
        .clip(true)  // 裁剪超出部分
        .margin({ top: 6, bottom: 6 })

        // 预约卡片2（重复）
        Column() {
          Image($r('app.media.car'))
            .width('100%')
            .borderRadius({
              topLeft: 15,
              topRight: 15
            })
          Row() {
            Text('8月6日 14:30 正式开启')
              .fontWeight(600)
            Button('立即预约')
              .controlSize(ControlSize.SMALL)
              .buttonStyle(ButtonStyleMode.NORMAL)
              .fontColor('#000')
          }
          .width('100%')
          .justifyContent(FlexAlign.SpaceAround)
          .padding({
            top: 15,
            bottom: 15
          })
        }
        .backgroundColor('#fff')
        .width('100%')
        .borderRadius(15)
        .margin({ top: 6, bottom: 6 })

        // 预约卡片3（重复）
        Column() {
          Image($r('app.media.car'))
            .width('100%')
            .borderRadius({
              topLeft: 15,
              topRight: 15
            })
          Row() {
            Text('8月6日 14:30 正式开启')
              .fontWeight(600)
            Button('立即预约')
              .controlSize(ControlSize.SMALL)
              .buttonStyle(ButtonStyleMode.NORMAL)
              .fontColor('#000')
          }
          .width('100%')
          .justifyContent(FlexAlign.SpaceAround)
          .padding({
            top: 15,
            bottom: 15
          })
        }
        .backgroundColor('#fff')
        .width('100%')
        .borderRadius(15)
        .margin({ top: 6, bottom: 6 })
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Off)
  }
}

export default NewProduct