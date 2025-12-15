/**
 * 文件名：PointsPage.ets
 * 功能说明：积分详情页面
 * 包含：总积分显示、积分明细列表
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, POINTS_DATA } from '../../utils/constant'
import { PointRecord } from '../userCenter/UserCenter'

@Entry
@Component
struct PointsPage {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(POINTS_DATA) pointsData: PointRecord[] = []
  
  /**
   * 获取用户总积分
   */
  getTotalPoints(): number {
    return this.pointsData
      .filter(record => record.userId === this.currentUser)
      .reduce((total, record) => total + record.points, 0)
  }
  
  /**
   * 获取用户积分记录
   */
  getUserPointRecords(): PointRecord[] {
    return this.pointsData
      .filter(record => record.userId === this.currentUser)
      .sort((a, b) => b.createTime - a.createTime)  // 按时间倒序
  }
  
  /**
   * 格式化时间
   */
  formatTime(timestamp: number): string {
    const date = new Date(timestamp)
    const year = date.getFullYear()
    const month = String(date.getMonth() + 1).padStart(2, '0')
    const day = String(date.getDate()).padStart(2, '0')
    const hours = String(date.getHours()).padStart(2, '0')
    const minutes = String(date.getMinutes()).padStart(2, '0')
    return `${year}-${month}-${day} ${hours}:${minutes}`
  }
  
  /**
   * 获取积分来源显示颜色
   */
  getSourceColor(source: string): string {
    switch (source) {
      case '购买':
        return '#52C41A'
      case '签到':
        return '#1890FF'
      case '活动':
        return '#FF6B6B'
      default:
        return '#FFB930'
    }
  }
  
  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Image($r('app.media.ic_public_back'))
          .width(24)
          .fillColor('#333')
          .onClick(() => {
            router.back()
          })
        Text('我的积分')
          .fontSize(18)
          .fontWeight(600)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        // 占位，保持标题居中
        Text().width(24)
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { bottom: 1 }, color: '#f0f0f0' })
      
      // 总积分卡片
      Column() {
        Image($r('app.media.ic_points'))
          .width(60)
          .height(60)
          .margin({ bottom: 15 })
        
        Text('当前积分')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 8 })
        
        Text(this.getTotalPoints().toString())
          .fontSize(48)
          .fontWeight(700)
          .fontColor('#FFB930')
      }
      .width('100%')
      .padding({ top: 30, bottom: 30 })
      .backgroundColor('#fff')
      .justifyContent(FlexAlign.Center)
      
      // 积分明细标题
      Row() {
        Text('积分明细')
          .fontSize(16)
          .fontWeight(600)
          .fontColor('#333')
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 15, bottom: 10 })
      .backgroundColor('#f5f5f5')
      
      if (this.getUserPointRecords().length > 0) {
        // 积分明细列表
        List() {
          ForEach(this.getUserPointRecords(), (record: PointRecord) => {
            ListItem() {
              Row() {
                Column() {
                  Row() {
                    // 来源标签
                    Text(record.source)
                      .fontSize(12)
                      .fontColor('#fff')
                      .padding({ left: 8, right: 8, top: 3, bottom: 3 })
                      .backgroundColor(this.getSourceColor(record.source))
                      .borderRadius(4)
                      .margin({ right: 8 })
                    
                    Text(record.description)
                      .fontSize(14)
                      .fontColor('#333')
                      .fontWeight(500)
                  }
                  .width('100%')
                  .margin({ bottom: 5 })
                  
                  Text(this.formatTime(record.createTime))
                    .fontSize(12)
                    .fontColor('#999')
                  
                  if (record.orderId) {
                    Text(`订单号：${record.orderId}`)
                      .fontSize(11)
                      .fontColor('#999')
                      .margin({ top: 3 })
                  }
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
                
                // 积分数量
                Text(`+${record.points}`)
                  .fontSize(20)
                  .fontColor('#FFB930')
                  .fontWeight(600)
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#fff')
            }
          })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
        .divider({
          strokeWidth: 1,
          color: '#f0f0f0'
        })
      } else {
        // 空状态
        Column() {
          Image($r('app.media.convemptyCart'))
            .width(150)
            .height(150)
            .margin({ bottom: 20 })
          Text('暂无积分记录')
            .fontSize(16)
            .fontColor('#999')
          Text('购买商品即可获得积分')
            .fontSize(14)
            .fontColor('#ccc')
            .margin({ top: 8 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#f5f5f5')
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}
