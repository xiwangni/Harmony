/**
 * 文件名：ShoppingCodePage.ets
 * 功能说明：优购码页面
 * 包含：优购码列表、兑换输入
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, SHOPPING_CODE_DATA } from '../../utils/constant'

/**
 * 优购码记录数据结构
 */
export interface ShoppingCodeRecord {
  id: string           // 优购码ID
  userId: string       // 用户手机号
  code: string         // 优购码
  amount: number       // 金额
  used: boolean        // 是否已使用
  createTime: number   // 创建时间戳
}

@Entry
@Component
struct ShoppingCodePage {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(SHOPPING_CODE_DATA) shoppingCodeData: ShoppingCodeRecord[] = []
  @State inputCode: string = ''  // 输入的优购码
  
  /**
   * 获取用户可用优购码
   */
  getAvailableCodes(): ShoppingCodeRecord[] {
    return this.shoppingCodeData
      .filter(code => code.userId === this.currentUser && !code.used)
      .sort((a, b) => b.createTime - a.createTime)
  }
  
  /**
   * 获取用户已使用优购码
   */
  getUsedCodes(): ShoppingCodeRecord[] {
    return this.shoppingCodeData
      .filter(code => code.userId === this.currentUser && code.used)
      .sort((a, b) => b.createTime - a.createTime)
  }
  
  /**
   * 格式化时间
   */
  formatTime(timestamp: number): string {
    const date = new Date(timestamp)
    const year = date.getFullYear()
    const month = String(date.getMonth() + 1).padStart(2, '0')
    const day = String(date.getDate()).padStart(2, '0')
    return `${year}.${month}.${day}`
  }
  
  /**
   * 兑换优购码
   */
  redeemCode() {
    if (!this.inputCode.trim()) {
      AlertDialog.show({
        title: '提示',
        message: '请输入优购码',
        confirm: { value: '确定', action: () => {} }
      })
      return
    }
    
    // 模拟兑换成功
    AlertDialog.show({
      title: '兑换成功',
      message: `恭喜您成功兑换优购码！\n优购码：${this.inputCode}`,
      confirm: {
        value: '确定',
        action: () => {
          this.inputCode = ''
        }
      }
    })
  }
  
  /**
   * 使用优购码
   */
  useCode(codeId: string) {
    AlertDialog.show({
      title: '使用优购码',
      message: '确认使用此优购码吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确认',
        action: () => {
          const index = this.shoppingCodeData.findIndex(c => c.id === codeId)
          if (index !== -1) {
            const oldCode = this.shoppingCodeData[index]
            const updatedCode: ShoppingCodeRecord = {
              id: oldCode.id,
              userId: oldCode.userId,
              code: oldCode.code,
              amount: oldCode.amount,
              used: true,
              createTime: oldCode.createTime
            }
            this.shoppingCodeData[index] = updatedCode
            
            AlertDialog.show({
              title: '使用成功',
              message: '优购码已使用',
              confirm: { value: '确定', action: () => {} }
            })
          }
        }
      }
    })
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
        Text('优购码')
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
      
      // 兑换区域
      Column() {
        Row() {
          TextInput({ placeholder: '请输入优购码', text: this.inputCode })
            .layoutWeight(1)
            .height(44)
            .fontSize(14)
            .borderRadius(22)
            .backgroundColor('#f5f5f5')
            .padding({ left: 15, right: 15 })
            .onChange((value: string) => {
              this.inputCode = value
            })
          
          Button('立即兑换')
            .fontSize(14)
            .height(44)
            .backgroundColor('#cf0a2c')
            .margin({ left: 10 })
            .onClick(() => {
              this.redeemCode()
            })
        }
        .width('100%')
        .margin({ bottom: 10 })
        
        Text('温馨提示：优购码仅限本人使用，不可转赠他人')
          .fontSize(12)
          .fontColor('#999')
      }
      .width('100%')
      .padding(15)
      .backgroundColor('#fff')
      .margin({ bottom: 10 })
      
      // 可用优购码
      if (this.getAvailableCodes().length > 0) {
        Column() {
          Row() {
            Text('可用优购码')
              .fontSize(16)
              .fontWeight(600)
              .fontColor('#333')
          }
          .width('100%')
          .padding({ left: 15, right: 15, top: 15, bottom: 10 })
          
          List() {
            ForEach(this.getAvailableCodes(), (codeRecord: ShoppingCodeRecord) => {
              ListItem() {
                Row() {
                  Column() {
                    // 优购码展示
                    Row() {
                      Text(codeRecord.code)
                        .fontSize(20)
                        .fontColor('#52C41A')
                        .fontWeight(700)
                        .letterSpacing(2)
                    }
                    .width('100%')
                    .margin({ bottom: 10 })
                    
                    Row() {
                      Text() {
                        Span('面值：¥').fontSize(13).fontColor('#666')
                        Span(codeRecord.amount.toString()).fontSize(16).fontColor('#cf0a2c').fontWeight(600)
                      }
                      
                      Blank()
                      
                      Text(`领取时间：${this.formatTime(codeRecord.createTime)}`)
                        .fontSize(12)
                        .fontColor('#999')
                    }
                    .width('100%')
                  }
                  .layoutWeight(1)
                  
                  Button('立即使用')
                    .fontSize(13)
                    .fontColor('#fff')
                    .backgroundColor('#52C41A')
                    .borderRadius(20)
                    .padding({ left: 15, right: 15, top: 6, bottom: 6 })
                    .onClick(() => {
                      this.useCode(codeRecord.id)
                    })
                }
                .width('100%')
                .padding(15)
                .backgroundColor('#f0f9ff')
                .borderRadius(8)
                .margin({ left: 15, right: 15, bottom: 10 })
                .border({ width: 1, color: '#52C41A' })
              }
            })
          }
          .scrollBar(BarState.Off)
        }
      }
      
      // 已使用优购码
      if (this.getUsedCodes().length > 0) {
        Column() {
          Row() {
            Text('已使用优购码')
              .fontSize(16)
              .fontWeight(600)
              .fontColor('#333')
          }
          .width('100%')
          .padding({ left: 15, right: 15, top: 15, bottom: 10 })
          
          List() {
            ForEach(this.getUsedCodes(), (codeRecord: ShoppingCodeRecord) => {
              ListItem() {
                Row() {
                  Column() {
                    // 优购码展示（灰色）
                    Row() {
                      Text(codeRecord.code)
                        .fontSize(20)
                        .fontColor('#999')
                        .fontWeight(700)
                        .letterSpacing(2)
                        .decoration({ type: TextDecorationType.LineThrough })
                    }
                    .width('100%')
                    .margin({ bottom: 10 })
                    
                    Row() {
                      Text() {
                        Span('面值：¥').fontSize(13).fontColor('#999')
                        Span(codeRecord.amount.toString()).fontSize(16).fontColor('#999')
                      }
                      
                      Blank()
                      
                      Text('已使用')
                        .fontSize(12)
                        .fontColor('#999')
                    }
                    .width('100%')
                  }
                  .layoutWeight(1)
                }
                .width('100%')
                .padding(15)
                .backgroundColor('#fafafa')
                .borderRadius(8)
                .margin({ left: 15, right: 15, bottom: 10 })
                .opacity(0.6)
              }
            })
          }
          .scrollBar(BarState.Off)
        }
      }
      
      if (this.getAvailableCodes().length === 0 && this.getUsedCodes().length === 0) {
        // 空状态
        Column() {
          Image($r('app.media.ic_shopping_code'))
            .width(100)
            .height(100)
            .margin({ bottom: 20 })
          Text('暂无优购码')
            .fontSize(16)
            .fontColor('#999')
          Text('快去兑换优购码吧')
            .fontSize(14)
            .fontColor('#ccc')
            .margin({ top: 8 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}
