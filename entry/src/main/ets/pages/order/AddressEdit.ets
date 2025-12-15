/**
 * 文件名：AddressEdit.ets
 * 功能说明：新建/编辑收货地址
 * 包含：省市区联动选择、表单验证
 */

import { router } from '@kit.ArkUI'
import { CURRENT_USER, ADDRESS_LIST } from '../../utils/constant'
import { AddressInfo } from './OrderConfirm'
import { chinaRegions, RegionData } from '../../utils/addressData'

/**
 * Select 组件选项接口
 */
interface SelectOption {
  value: string
}

@Entry
@Component
struct AddressEdit {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ADDRESS_LIST) addressList: AddressInfo[] = []
  
  @State receiverName: string = ''
  @State receiverPhone: string = ''
  @State province: string = ''
  @State city: string = ''
  @State district: string = ''
  @State detailAddress: string = ''
  @State isDefault: boolean = false
  
  @State selectedProvinceIndex: number = -1
  @State selectedCityIndex: number = -1
  @State selectedDistrictIndex: number = -1
  @State cityOptions: RegionData[] = []
  @State districtOptions: RegionData[] = []
  
  /**
   * 省份选择变化
   */
  onProvinceChange(index: number) {
    this.selectedProvinceIndex = index
    this.selectedCityIndex = -1
    this.selectedDistrictIndex = -1
    
    if (index >= 0 && index < chinaRegions.length) {
      this.province = chinaRegions[index].name
      this.cityOptions = chinaRegions[index].children || []
      this.districtOptions = []
      this.city = ''
      this.district = ''
    }
  }
  
  /**
   * 城市选择变化
   */
  onCityChange(index: number) {
    this.selectedCityIndex = index
    this.selectedDistrictIndex = -1
    
    if (index >= 0 && index < this.cityOptions.length) {
      this.city = this.cityOptions[index].name
      this.districtOptions = this.cityOptions[index].children || []
      this.district = ''
    }
  }
  
  /**
   * 区县选择变化
   */
  onDistrictChange(index: number) {
    this.selectedDistrictIndex = index
    
    if (index >= 0 && index < this.districtOptions.length) {
      this.district = this.districtOptions[index].name
    }
  }
  
  /**
   * 获取省份选项
   */
  getProvinceOptions(): SelectOption[] {
    const options: SelectOption[] = []
    chinaRegions.forEach(item => {
      options.push({ value: item.name })
    })
    return options
  }
  
  /**
   * 获取城市选项
   */
  getCitySelectOptions(): SelectOption[] {
    const options: SelectOption[] = []
    this.cityOptions.forEach(item => {
      options.push({ value: item.name })
    })
    return options
  }
  
  /**
   * 获取区县选项
   */
  getDistrictSelectOptions(): SelectOption[] {
    const options: SelectOption[] = []
    this.districtOptions.forEach(item => {
      options.push({ value: item.name })
    })
    return options
  }
  
  /**
   * 保存地址
   */
  saveAddress() {
    // 表单验证
    if (!this.receiverName) {
      AlertDialog.show({ message: '请输入收货人姓名' })
      return
    }
    if (!this.receiverPhone || !/^1[3-9]\d{9}$/.test(this.receiverPhone)) {
      AlertDialog.show({ message: '请输入正确的手机号' })
      return
    }
    if (!this.province || !this.city || !this.district) {
      AlertDialog.show({ message: '请选择省市区' })
      return
    }
    if (!this.detailAddress) {
      AlertDialog.show({ message: '请输入详细地址' })
      return
    }
    
    // 如果设置为默认地址，取消其他默认地址
    if (this.isDefault) {
      this.addressList.forEach(addr => {
        if (addr.userId === this.currentUser) {
          addr.isDefault = false
        }
      })
    }
    
    // 新增地址
    const newAddress: AddressInfo = {
      id: `addr_${Date.now()}`,
      receiverName: this.receiverName,
      receiverPhone: this.receiverPhone,
      province: this.province,
      city: this.city,
      district: this.district,
      street: '',
      detailAddress: this.detailAddress,
      isDefault: this.isDefault,
      userId: this.currentUser
    }
    
    this.addressList.push(newAddress)
    
    AlertDialog.show({
      message: '地址保存成功',
      confirm: {
        value: '确定',
        action: () => {
          router.back()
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
        Text('新建地址')
          .fontSize(18)
          .fontWeight(600)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text('保存')
          .fontSize(16)
          .fontColor('#cf0a2c')
          .onClick(() => {
            this.saveAddress()
          })
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .backgroundColor('#fff')
      .border({ width: { bottom: 1 }, color: '#f0f0f0' })
      
      Scroll() {
        Column() {
          // 收货人
          Row() {
            Text('收货人')
              .fontSize(15)
              .width(80)
            TextInput({ placeholder: '请输入收货人姓名' })
              .layoutWeight(1)
              .backgroundColor(Color.Transparent)
              .onChange((value: string) => {
                this.receiverName = value
              })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#fff')
          
          Divider().color('#f0f0f0')
          
          // 手机号
          Row() {
            Text('手机号')
              .fontSize(15)
              .width(80)
            TextInput({ placeholder: '请输入手机号' })
              .type(InputType.PhoneNumber)
              .maxLength(11)
              .layoutWeight(1)
              .backgroundColor(Color.Transparent)
              .onChange((value: string) => {
                this.receiverPhone = value
              })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#fff')
          
          Divider().color('#f0f0f0')
          
          // 省份选择
          Row() {
            Text('省份')
              .fontSize(15)
              .width(80)
            Select(this.getProvinceOptions())
              .selected(this.selectedProvinceIndex)
              .value(this.province || '请选择省份')
              .font({ size: 15 })
              .fontColor(this.province ? '#333' : '#999')
              .selectedOptionFont({ size: 15 })
              .optionFont({ size: 15 })
              .layoutWeight(1)
              .onSelect((index: number) => {
                this.onProvinceChange(index)
              })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#fff')
          
          Divider().color('#f0f0f0')
          
          // 城市选择
          Row() {
            Text('城市')
              .fontSize(15)
              .width(80)
            Select(this.getCitySelectOptions())
              .selected(this.selectedCityIndex)
              .value(this.city || '请选择城市')
              .font({ size: 15 })
              .fontColor(this.city ? '#333' : '#999')
              .selectedOptionFont({ size: 15 })
              .optionFont({ size: 15 })
              .layoutWeight(1)
              .enabled(this.cityOptions.length > 0)
              .onSelect((index: number) => {
                this.onCityChange(index)
              })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#fff')
          
          Divider().color('#f0f0f0')
          
          // 区县选择
          Row() {
            Text('区/县')
              .fontSize(15)
              .width(80)
            Select(this.getDistrictSelectOptions())
              .selected(this.selectedDistrictIndex)
              .value(this.district || '请选择区/县')
              .font({ size: 15 })
              .fontColor(this.district ? '#333' : '#999')
              .selectedOptionFont({ size: 15 })
              .optionFont({ size: 15 })
              .layoutWeight(1)
              .enabled(this.districtOptions.length > 0)
              .onSelect((index: number) => {
                this.onDistrictChange(index)
              })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#fff')
          
          Divider().color('#f0f0f0')
          
          // 详细地址
          Column() {
            TextArea({ placeholder: '请输入详细地址（如道路、门牌号、小区、楼栋号、单元等）' })
              .width('100%')
              .height(100)
              .backgroundColor(Color.Transparent)
              .onChange((value: string) => {
                this.detailAddress = value
              })
          }
          .width('100%')
          .padding({ left: 15, right: 15, top: 10, bottom: 10 })
          .backgroundColor('#fff')
          
          // 设为默认地址
          Row() {
            Text('设为默认地址')
              .fontSize(15)
              .layoutWeight(1)
            Toggle({ type: ToggleType.Switch, isOn: this.isDefault })
              .selectedColor('#cf0a2c')
              .onChange((isOn: boolean) => {
                this.isDefault = isOn
              })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#fff')
          .margin({ top: 10 })
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .backgroundColor('#f5f5f5')
    }
    .width('100%')
    .height('100%')
  }
}
