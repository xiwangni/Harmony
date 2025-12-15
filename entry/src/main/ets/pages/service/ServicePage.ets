/**
 * 文件名：ServicePage.ets
 * 功能说明：服务功能通用页面
 * 支持：官方售后、服务商店、保值换新、我要维修、价保申请
 */

import { router } from '@kit.ArkUI'

/**
 * 路由参数类型
 */
interface RouteParams {
  serviceType: string  // 服务类型
  title: string        // 页面标题
}

@Entry
@Component
struct ServicePage {
  @State serviceType: string = ''
  @State pageTitle: string = '服务中心'
  
  /**
   * 页面显示时触发
   */
  aboutToAppear() {
    const params = router.getParams() as RouteParams
    if (params) {
      this.serviceType = params.serviceType || ''
      this.pageTitle = params.title || '服务中心'
    }
  }
  
  /**
   * 获取服务内容
   */
  getServiceContent(): string {
    switch (this.serviceType) {
      case 'official':
        return '官方售后服务\n\n我们提供以下售后服务：\n\n1. 7天无理由退货\n2. 15天换货保障\n3. 1年质保服务\n4. 终身免费维修咨询\n\n如需帮助，请联系客服：400-xxx-xxxx'
      
      case 'store':
        return '服务商店\n\n查找附近的服务门店：\n\n1. 华为授权服务中心\n2. 华为体验店\n3. 华为客户服务中心\n\n输入您的城市或地址，我们将为您推荐最近的服务门店。'
      
      case 'trade':
        return '保值换新\n\n以旧换新，让您的设备保值增值：\n\n1. 免费评估旧设备价值\n2. 高价回收，抵扣新机\n3. 数据安全迁移\n4. 专业回收，环保处理\n\n点击"立即评估"开始换新之旅！'
      
      case 'repair':
        return '我要维修\n\n快速维修服务：\n\n1. 在线预约维修\n2. 上门取送服务\n3. 原厂配件保障\n4. 维修进度实时查询\n\n请描述您的设备问题，我们将为您提供最优解决方案。'
      
      case 'price':
        return '价保申请\n\n价格保护政策：\n\n1. 购买后7天内降价补差\n2. 活动价格自动保护\n3. 快速审核，48小时内返还差价\n4. 支持在线申请\n\n如果您购买的商品在保价期内降价，我们将退还差价。'
      
      default:
        return '服务功能开发中，敬请期待...'
    }
  }
  
  /**
   * 联系客服
   */
  contactService() {
    AlertDialog.show({
      title: '联系客服',
      message: '客服热线：400-xxx-xxxx\n工作时间：9:00-21:00\n\n或通过在线客服咨询',
      primaryButton: {
        value: '在线客服',
        action: () => {
          // 跳转到在线客服
        }
      },
      secondaryButton: {
        value: '关闭',
        action: () => {}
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
        Text(this.pageTitle)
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
      
      Scroll() {
        Column() {
          // 服务图标
          Column() {
            Image(this.getServiceIcon())
              .width(80)
              .height(80)
              .margin({ bottom: 15 })
            
            Text(this.pageTitle)
              .fontSize(20)
              .fontWeight(600)
              .margin({ bottom: 10 })
            
            Text('为您提供专业贴心的服务')
              .fontSize(14)
              .fontColor('#999')
          }
          .width('100%')
          .padding(30)
          .backgroundColor('#fff')
          .margin({ bottom: 10 })
          
          // 服务内容
          Column() {
            Text(this.getServiceContent())
              .fontSize(15)
              .lineHeight(24)
              .fontColor('#333')
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#fff')
          .alignItems(HorizontalAlign.Start)
          .margin({ bottom: 10 })
          
          // 常见问题
          Column() {
            Text('常见问题')
              .fontSize(16)
              .fontWeight(600)
              .margin({ bottom: 15 })
            
            Column() {
              Text('Q: 如何申请服务？')
                .fontSize(14)
                .fontWeight(500)
                .margin({ bottom: 5 })
              Text('A: 点击下方按钮即可申请相关服务。')
                .fontSize(13)
                .fontColor('#666')
                .margin({ bottom: 15 })
              
              Text('Q: 服务费用如何计算？')
                .fontSize(14)
                .fontWeight(500)
                .margin({ bottom: 5 })
              Text('A: 不同服务项目收费标准不同，具体请咨询客服。')
                .fontSize(13)
                .fontColor('#666')
                .margin({ bottom: 15 })
              
              Text('Q: 服务时效是多久？')
                .fontSize(14)
                .fontWeight(500)
                .margin({ bottom: 5 })
              Text('A: 我们承诺在48小时内响应您的服务请求。')
                .fontSize(13)
                .fontColor('#666')
            }
            .alignItems(HorizontalAlign.Start)
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#fff')
          .alignItems(HorizontalAlign.Start)
          .margin({ bottom: 80 })
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
      
      // 底部操作栏
      Row() {
        Button('联系客服')
          .fontSize(16)
          .backgroundColor('#fff')
          .fontColor('#cf0a2c')
          .border({ width: 1, color: '#cf0a2c' })
          .layoutWeight(1)
          .onClick(() => {
            this.contactService()
          })
        
        Button(this.getActionButtonText())
          .fontSize(16)
          .backgroundColor('#cf0a2c')
          .layoutWeight(1)
          .margin({ left: 10 })
          .onClick(() => {
            this.handleServiceAction()
          })
      }
      .width('100%')
      .padding({ left: 15, right: 15, top: 10, bottom: 10 })
      .backgroundColor('#fff')
      .border({ width: { top: 1 }, color: '#f0f0f0' })
    }
    .width('100%')
    .height('100%')
  }
  
  /**
   * 获取服务图标
   */
  getServiceIcon(): Resource {
    switch (this.serviceType) {
      case 'official':
        return $r('app.media.ic_service_official')
      case 'store':
        return $r('app.media.ic_service_store')
      case 'trade':
        return $r('app.media.ic_service_trade')
      case 'repair':
        return $r('app.media.ic_service_repair')
      case 'price':
        return $r('app.media.ic_service_price')
      default:
        return $r('app.media.ic_public_settings')
    }
  }
  
  /**
   * 获取操作按钮文本
   */
  getActionButtonText(): string {
    switch (this.serviceType) {
      case 'official':
        return '申请售后'
      case 'store':
        return '查找门店'
      case 'trade':
        return '立即评估'
      case 'repair':
        return '预约维修'
      case 'price':
        return '申请价保'
      default:
        return '了解更多'
    }
  }
  
  /**
   * 处理服务操作
   */
  handleServiceAction() {
    AlertDialog.show({
      title: '提示',
      message: `您正在申请${this.pageTitle}服务\n\n该功能正在开发中，敬请期待！`,
      confirm: {
        value: '我知道了',
        action: () => {}
      }
    })
  }
}
