/**
 * 文件名：OrderTypes.ets
 * 功能说明：订单相关的数据类型定义
 */

import { CartItem } from '../product/ProductDetail'
import { AddressInfo } from './OrderConfirm'

/**
 * 订单状态枚举
 */
export enum OrderStatus {
  PENDING_PAYMENT = '待付款',    // 待付款
  PENDING_DELIVERY = '待收货',   // 待收货（已付款）
  PENDING_REVIEW = '待评价',     // 待评价（已收货）
  REFUNDING = '售后退款',        // 售后退款
  RECYCLING = '回收商品',        // 回收商品
  COMPLETED = '已完成'           // 已完成
}

/**
 * 订单信息接口
 */
export interface OrderInfo {
  orderId: string          // 订单ID
  userId: string           // 用户手机号
  items: CartItem[]        // 商品列表
  address: AddressInfo     // 收货地址
  totalPrice: number       // 总价
  status: OrderStatus      // 订单状态
  createTime: number       // 创建时间戳
  payTime?: number         // 付款时间戳
  deliveryTime?: number    // 发货时间戳
  receiveTime?: number     // 收货时间戳
  logisticsInfo?: string   // 物流信息
  paymentMethod?: string   // 支付方式
}

/**
 * 支付方式枚举
 */
export enum PaymentMethod {
  ALIPAY = '支付宝',
  WECHAT = '微信支付'
}
