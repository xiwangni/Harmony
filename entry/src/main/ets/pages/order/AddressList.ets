/**
 * 文件名：AddressList.ets
 * 功能说明：收货地址列表页面
 * 用于：选择收货地址、管理地址
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ADDRESS_LIST } from '../../utils/constant'
import { AddressInfo } from './OrderConfirm'

@Entry
@Component
struct AddressList {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ADDRESS_LIST) addressList: AddressInfo[] = []
  @State selectMode: boolean = false  // 是否为选择模式
  
  aboutToAppear() {
    const params = router.getParams() as Record<string, Object>
    if (params && params['selectMode']) {
      this.selectMode = params['selectMode'] as boolean
    }
  }
  
  /**
   * 获取当前用户的地址列表
   */
  getUserAddresses(): AddressInfo[] {
    return this.addressList.filter(addr => addr.userId === this.currentUser)
  }
  
  /**
   * 选择地址
   */
  selectAddress(address: AddressInfo) {
    if (this.selectMode) {
      // TODO: 将选中的地址传回上一页
      router.back()
    }
  }
  
  /**
   * 删除地址
   */
  deleteAddress(addressId: string) {
    AlertDialog.show({
      title: '确认删除',
      message: '确定要删除该地址吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '删除',
        action: () => {
          const index = this.addressList.findIndex(addr => addr.id === addressId)
          if (index !== -1) {
            this.addressList.splice(index, 1)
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
        Text(this.selectMode ? '选择收货地址' : '我的地址')
          .fontSize(18)
          .fontWeight(600)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text().width(24)
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { bottom: 1 }, color: '#f0f0f0' })
      
      Scroll() {
        Column() {
          if (this.getUserAddresses().length === 0) {
            // 空状态
            Column() {
              Text('暂无收货地址')
                .fontSize(14)
                .fontColor('#999')
                .margin({ top: 100 })
            }
            .width('100%')
          } else {
            // 地址列表
            ForEach(this.getUserAddresses(), (address: AddressInfo) => {
              Column() {
                Row() {
                  Column() {
                    Row() {
                      Text(address.receiverName)
                        .fontSize(16)
                        .fontWeight(600)
                      Text(address.receiverPhone)
                        .fontSize(14)
                        .fontColor('#666')
                        .margin({ left: 15 })
                      if (address.isDefault) {
                        Text('默认')
                          .fontSize(12)
                          .fontColor('#cf0a2c')
                          .padding({ left: 5, right: 5, top: 2, bottom: 2 })
                          .border({ width: 1, color: '#cf0a2c', radius: 3 })
                          .margin({ left: 10 })
                      }
                    }
                    
                    Text(`${address.province} ${address.city} ${address.district} ${address.detailAddress}`)
                      .fontSize(14)
                      .fontColor('#666')
                      .margin({ top: 8 })
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                  
                  if (this.selectMode) {
                    Image($r('app.media.ic_public_arrow_right'))
                      .width(20)
                      .fillColor('#999')
                  }
                }
                .width('100%')
                .padding(15)
                .onClick(() => {
                  this.selectAddress(address)
                })
                
                if (!this.selectMode) {
                  Divider().color('#f0f0f0').margin({ left: 15, right: 15 })
                  
                  Row() {
                    Text('删除')
                      .fontSize(14)
                      .fontColor('#999')
                      .onClick(() => {
                        this.deleteAddress(address.id)
                      })
                  }
                  .width('100%')
                  .height(40)
                  .padding({ left: 15, right: 15 })
                }
              }
              .width('100%')
              .backgroundColor('#fff')
              .borderRadius(8)
              .margin({ bottom: 10 })
            })
          }
        }
        .width('100%')
        .padding(15)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
      
      // 底部新建按钮
      Row() {
        Button('新建收货地址')
          .width('100%')
          .backgroundColor('#cf0a2c')
          .fontSize(16)
          .onClick(() => {
            router.pushUrl({
              url: 'pages/order/AddressEdit',
              params: { mode: 'add' }
            })
          })
      }
      .width('100%')
      .padding(15)
      .backgroundColor('#fff')
      .border({ width: { top: 1 }, color: '#f0f0f0' })
    }
    .width('100%')
    .height('100%')
  }
}
