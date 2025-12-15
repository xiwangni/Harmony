/**
 * 文件名：CustomerServicePage.ets
 * 功能说明：客服页面
 * 包含：在线客服、常见问题、联系方式
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER } from '../../utils/constant'

/**
 * 消息数据结构
 */
interface MessageRecord {
  type: 'user' | 'service'
  content: string
  time: string
}

@Entry
@Component
struct CustomerServicePage {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @State messageInput: string = ''  // 消息输入框
  @State messages: MessageRecord[] = []
  
  aboutToAppear() {
    // 添加欢迎消息
    const welcomeMessage: MessageRecord = {
      type: 'service',
      content: '您好，我是华为商城客服，很高兴为您服务！请问有什么可以帮助您的？',
      time: this.getCurrentTime()
    }
    this.messages.push(welcomeMessage)
  }
  
  /**
   * 获取当前时间
   */
  getCurrentTime(): string {
    const now = new Date()
    const hours = String(now.getHours()).padStart(2, '0')
    const minutes = String(now.getMinutes()).padStart(2, '0')
    return `${hours}:${minutes}`
  }
  
  /**
   * 发送消息
   */
  sendMessage() {
    if (!this.messageInput.trim()) {
      return
    }
    
    // 添加用户消息
    const userMsg: MessageRecord = {
      type: 'user',
      content: this.messageInput,
      time: this.getCurrentTime()
    }
    this.messages.push(userMsg)
    
    // 清空输入框
    const userMessage = this.messageInput
    this.messageInput = ''
    
    // 模拟客服回复
    setTimeout(() => {
      let reply = '感谢您的咨询，我们会尽快为您处理。'
      
      // 根据关键词自动回复
      if (userMessage.includes('退货') || userMessage.includes('退款')) {
        reply = '关于退货退款，您可以在订单详情页面申请售后服务，我们将在1-3个工作日内处理。'
      } else if (userMessage.includes('物流') || userMessage.includes('快递')) {
        reply = '您可以在"我的订单"中查看物流信息，或提供订单号，我来帮您查询。'
      } else if (userMessage.includes('发票')) {
        reply = '电子发票会在订单完成后自动发送到您的邮箱，如需纸质发票请在下单时备注。'
      } else if (userMessage.includes('积分')) {
        reply = '购买商品后会自动获得积分，积分金额等于商品实付金额。您可以在"我的"-"积分"中查看详情。'
      } else if (userMessage.includes('优惠券')) {
        reply = '优惠券可在"我的"-"优惠券"中查看和使用，下单时系统会自动匹配可用优惠券。'
      }
      
      const replyMsg: MessageRecord = {
        type: 'service',
        content: reply,
        time: this.getCurrentTime()
      }
      this.messages.push(replyMsg)
    }, 1000)
  }
  
  /**
   * 快捷回复
   */
  quickReply(message: string) {
    this.messageInput = message
    this.sendMessage()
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
        Text('在线客服')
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
      
      // 客服信息卡片
      Row() {
        Image($r('app.media.ic_public_comments'))
          .width(40)
          .height(40)
          .margin({ right: 12 })
        
        Column() {
          Text('华为商城客服')
            .fontSize(15)
            .fontWeight(600)
            .fontColor('#333')
          Text('在线')
            .fontSize(12)
            .fontColor('#52C41A')
            .margin({ top: 3 })
        }
        .alignItems(HorizontalAlign.Start)
        
        Blank()
        
        Text('工作时间：9:00-21:00')
          .fontSize(12)
          .fontColor('#999')
      }
      .width('100%')
      .padding(15)
      .backgroundColor('#fff')
      .margin({ bottom: 10 })
      
      // 消息列表
      List() {
        ForEach(this.messages, (message: MessageRecord, index: number) => {
          ListItem() {
            if (message.type === 'service') {
              // 客服消息（左侧）
              Row() {
                Image($r('app.media.ic_public_comments'))
                  .width(36)
                  .height(36)
                  .margin({ right: 10 })
                  .alignSelf(ItemAlign.Start)
                
                Column() {
                  Text(message.content)
                    .fontSize(14)
                    .fontColor('#333')
                    .padding(12)
                    .backgroundColor('#fff')
                    .borderRadius(8)
                    .maxLines(20)
                  
                  Text(message.time)
                    .fontSize(11)
                    .fontColor('#999')
                    .margin({ top: 5 })
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
              }
              .width('100%')
              .padding({ left: 15, right: 60, top: 10, bottom: 10 })
              .justifyContent(FlexAlign.Start)
            } else {
              // 用户消息（右侧）
              Row() {
                Column() {
                  Text(message.content)
                    .fontSize(14)
                    .fontColor('#fff')
                    .padding(12)
                    .backgroundColor('#cf0a2c')
                    .borderRadius(8)
                    .maxLines(20)
                  
                  Text(message.time)
                    .fontSize(11)
                    .fontColor('#999')
                    .margin({ top: 5 })
                }
                .alignItems(HorizontalAlign.End)
                .layoutWeight(1)
                
                Image($r('app.media.ic_header_logo'))
                  .width(36)
                  .height(36)
                  .borderRadius(18)
                  .margin({ left: 10 })
                  .alignSelf(ItemAlign.Start)
              }
              .width('100%')
              .padding({ left: 60, right: 15, top: 10, bottom: 10 })
              .justifyContent(FlexAlign.End)
            }
          }
        })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
      
      // 快捷回复
      Row({ space: 8 }) {
        Text('退货退款')
          .fontSize(12)
          .fontColor('#666')
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .backgroundColor('#fff')
          .borderRadius(15)
          .border({ width: 1, color: '#e0e0e0' })
          .onClick(() => {
            this.quickReply('我想咨询退货退款')
          })
        
        Text('查询物流')
          .fontSize(12)
          .fontColor('#666')
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .backgroundColor('#fff')
          .borderRadius(15)
          .border({ width: 1, color: '#e0e0e0' })
          .onClick(() => {
            this.quickReply('帮我查询物流信息')
          })
        
        Text('发票问题')
          .fontSize(12)
          .fontColor('#666')
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .backgroundColor('#fff')
          .borderRadius(15)
          .border({ width: 1, color: '#e0e0e0' })
          .onClick(() => {
            this.quickReply('如何获取发票')
          })
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 8, bottom: 8 })
      .backgroundColor('#f5f5f5')
      
      // 输入框
      Row() {
        TextInput({ 
          placeholder: '请输入您的问题...', 
          text: this.messageInput 
        })
          .layoutWeight(1)
          .height(40)
          .fontSize(14)
          .borderRadius(20)
          .backgroundColor('#f5f5f5')
          .padding({ left: 15, right: 15 })
          .onChange((value: string) => {
            this.messageInput = value
          })
        
        Button('发送')
          .fontSize(14)
          .height(40)
          .backgroundColor(this.messageInput.trim() ? '#cf0a2c' : '#ccc')
          .margin({ left: 10 })
          .onClick(() => {
            this.sendMessage()
          })
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 10, bottom: 10 })
      .backgroundColor('#fff')
      .border({ width: { top: 1 }, color: '#f0f0f0' })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}
