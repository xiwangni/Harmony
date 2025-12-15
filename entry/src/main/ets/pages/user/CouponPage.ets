/**
 * 文件名：CouponPage.ets
 * 功能说明：优惠券页面
 * 包含：优惠券列表、优惠券使用说明
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, COUPON_DATA } from '../../utils/constant'

/**
 * 优惠券记录数据结构
 */
export interface CouponRecord {
  id: string           // 优惠券ID
  userId: string       // 用户手机号
  name: string         // 优惠券名称
  amount: number       // 优惠金额
  minSpend: number     // 最低消费金额
  expiryDate: number   // 过期时间戳
  used: boolean        // 是否已使用
}

@Entry
@Component
struct CouponPage {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(COUPON_DATA) couponData: CouponRecord[] = []
  @State currentTab: number = 0  // 0:未使用 1:已使用/已过期
  
  /**
   * 获取用户可用优惠券
   */
  getAvailableCoupons(): CouponRecord[] {
    const now = Date.now()
    return this.couponData.filter(coupon => 
      coupon.userId === this.currentUser && 
      !coupon.used && 
      coupon.expiryDate > now
    ).sort((a, b) => a.expiryDate - b.expiryDate)
  }
  
  /**
   * 获取用户已使用/已过期优惠券
   */
  getUsedCoupons(): CouponRecord[] {
    const now = Date.now()
    return this.couponData.filter(coupon => 
      coupon.userId === this.currentUser && 
      (coupon.used || coupon.expiryDate <= now)
    ).sort((a, b) => b.expiryDate - a.expiryDate)
  }
  
  /**
   * 格式化过期时间
   */
  formatExpiryDate(timestamp: number): string {
    const date = new Date(timestamp)
    const year = date.getFullYear()
    const month = String(date.getMonth() + 1).padStart(2, '0')
    const day = String(date.getDate()).padStart(2, '0')
    return `${year}.${month}.${day}`
  }
  
  /**
   * 判断优惠券是否过期
   */
  isExpired(expiryDate: number): boolean {
    return expiryDate <= Date.now()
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
        Text('我的优惠券')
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
      
      // Tab切换
      Row() {
        Text('未使用')
          .fontSize(15)
          .fontColor(this.currentTab === 0 ? '#cf0a2c' : '#666')
          .fontWeight(this.currentTab === 0 ? 600 : 400)
          .padding({ bottom: 8 })
          .border({ 
            width: { bottom: this.currentTab === 0 ? 2 : 0 }, 
            color: '#cf0a2c' 
          })
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            this.currentTab = 0
          })
        
        Text('已使用/已过期')
          .fontSize(15)
          .fontColor(this.currentTab === 1 ? '#cf0a2c' : '#666')
          .fontWeight(this.currentTab === 1 ? 600 : 400)
          .padding({ bottom: 8 })
          .border({ 
            width: { bottom: this.currentTab === 1 ? 2 : 0 }, 
            color: '#cf0a2c' 
          })
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            this.currentTab = 1
          })
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 10 })
      .backgroundColor('#fff')
      
      // 优惠券列表
      if (this.currentTab === 0) {
        // 未使用
        if (this.getAvailableCoupons().length > 0) {
          List() {
            ForEach(this.getAvailableCoupons(), (coupon: CouponRecord) => {
              ListItem() {
                Row() {
                  // 左侧金额区域
                  Column() {
                    Text() {
                      Span('¥').fontSize(20).fontColor('#cf0a2c')
                      Span(coupon.amount.toString()).fontSize(36).fontColor('#cf0a2c').fontWeight(700)
                    }
                    Text(`满${coupon.minSpend}元可用`)
                      .fontSize(12)
                      .fontColor('#cf0a2c')
                      .margin({ top: 5 })
                  }
                  .width(120)
                  .justifyContent(FlexAlign.Center)
                  
                  // 分隔线
                  Divider()
                    .vertical(true)
                    .height(80)
                    .color('#f0f0f0')
                    .margin({ left: 10, right: 15 })
                  
                  // 右侧信息区域
                  Column() {
                    Text(coupon.name)
                      .fontSize(15)
                      .fontColor('#333')
                      .fontWeight(600)
                      .margin({ bottom: 8 })
                    
                    Text(`有效期至：${this.formatExpiryDate(coupon.expiryDate)}`)
                      .fontSize(12)
                      .fontColor('#999')
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                  
                  // 立即使用按钮
                  Button('立即使用')
                    .fontSize(13)
                    .fontColor('#cf0a2c')
                    .backgroundColor('#fff')
                    .border({ width: 1, color: '#cf0a2c', radius: 20 })
                    .padding({ left: 15, right: 15, top: 6, bottom: 6 })
                }
                .width('100%')
                .padding(15)
                .backgroundColor('#fff')
                .borderRadius(8)
                .margin({ left: 15, right: 15, top: 10 })
              }
            })
          }
          .layoutWeight(1)
          .scrollBar(BarState.Off)
          .backgroundColor('#f5f5f5')
        } else {
          // 空状态
          Column() {
            Image($r('app.media.ic_coupon'))
              .width(100)
              .height(100)
              .margin({ bottom: 20 })
            Text('暂无可用优惠券')
              .fontSize(16)
              .fontColor('#999')
          }
          .width('100%')
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#f5f5f5')
        }
      } else {
        // 已使用/已过期
        if (this.getUsedCoupons().length > 0) {
          List() {
            ForEach(this.getUsedCoupons(), (coupon: CouponRecord) => {
              ListItem() {
                Row() {
                  // 左侧金额区域（灰色）
                  Column() {
                    Text() {
                      Span('¥').fontSize(20).fontColor('#999')
                      Span(coupon.amount.toString()).fontSize(36).fontColor('#999').fontWeight(700)
                    }
                    Text(`满${coupon.minSpend}元可用`)
                      .fontSize(12)
                      .fontColor('#999')
                      .margin({ top: 5 })
                  }
                  .width(120)
                  .justifyContent(FlexAlign.Center)
                  
                  // 分隔线
                  Divider()
                    .vertical(true)
                    .height(80)
                    .color('#f0f0f0')
                    .margin({ left: 10, right: 15 })
                  
                  // 右侧信息区域
                  Column() {
                    Text(coupon.name)
                      .fontSize(15)
                      .fontColor('#999')
                      .margin({ bottom: 8 })
                    
                    Text(coupon.used ? '已使用' : '已过期')
                      .fontSize(12)
                      .fontColor('#999')
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                }
                .width('100%')
                .padding(15)
                .backgroundColor('#fafafa')
                .borderRadius(8)
                .margin({ left: 15, right: 15, top: 10 })
                .opacity(0.6)
              }
            })
          }
          .layoutWeight(1)
          .scrollBar(BarState.Off)
          .backgroundColor('#f5f5f5')
        } else {
          // 空状态
          Column() {
            Image($r('app.media.ic_coupon'))
              .width(100)
              .height(100)
              .margin({ bottom: 20 })
            Text('暂无使用记录')
              .fontSize(16)
              .fontColor('#999')
          }
          .width('100%')
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#f5f5f5')
        }
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}
