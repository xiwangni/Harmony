/**
 * 文件名：constant.ets
 * 功能说明：全局常量定义文件
 * 
 * 这个文件集中定义了整个应用中使用的常量值：
 * 1. 数据持久化相关的键名
 * 2. 应用状态管理相关的键名
 * 
 * 优点：
 * - 集中管理，避免魔法字符串
 * - 便于维护和修改
 * - 防止拼写错误
 */

/**
 * PersistentStorage 持久化存储相关常量
 * 
 * 说明：PersistentStorage 是 HarmonyOS 提供的持久化存储机制
 * 数据存储后，即使应用关闭再打开，数据依然存在
 */

/**
 * RECENT_SEARCH_LIST：最近搜索记录的存储键名
 * 
 * 作用：用于保存用户的最近搜索记录
 * 数据类型：string[] （字符串数组）
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<string[]>(RECENT_SEARCH_LIST, [])
 * - 在搜索页面中使用：
 *   @StorageLink(RECENT_SEARCH_LIST) recentSearchList: string[] = []
 * 
 * 示例数据：['华为Mate 60', '耳机', '平板']
 */
export const RECENT_SEARCH_LIST: string = 'recent_search_list'

/**
 * USER_LIST：用户列表的存储键名
 * 
 * 作用：用于保存注册用户的账号和密码信息
 * 数据类型：UserInfo[] （用户信息对象数组）
 * 
 * UserInfo 结构：
 * - phone: string    手机号（登录账号）
 * - password: string 密码
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<UserInfo[]>(USER_LIST, [])
 * - 在登录/注册页面中使用：
 *   @StorageLink(USER_LIST) userList: UserInfo[] = []
 * 
 * 示例数据：[{ phone: '13800138000', password: 'Pass123@' }]
 */
export const USER_LIST: string = 'user_list'

/**
 * CURRENT_USER：当前登录用户的存储键名
 * 
 * 作用：用于保存当前登录用户的手机号
 * 数据类型：string（手机号字符串）
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<string>(CURRENT_USER, '')
 * - 在需要显示用户信息的页面中使用：
 *   @StorageLink(CURRENT_USER) currentUser: string = ''
 * 
 * 说明：
 * - 登录成功后设置此值
 * - 退出登录时清空此值
 * - 用于判断用户是否已登录
 * 
 * 示例数据：'13800138000'
 */
export const CURRENT_USER: string = 'current_user'

/**
 * CART_ITEMS：购物车商品列表的存储键名
 * 
 * 作用：用于保存用户添加到购物车的商品信息
 * 数据类型：CartItem[]（购物车商品对象数组）
 * 
 * CartItem 结构：
 * - id: string           商品唯一标识
 * - title: string        商品标题
 * - desc: string         商品描述
 * - price: number        商品价格
 * - imageUrl: string     商品图片URL
 * - quantity: number     数量
 * - selected: boolean    是否选中
 * - userId: string       所属用户手机号
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<CartItem[]>(CART_ITEMS, [])
 * - 在购物车页面中使用：
 *   @StorageLink(CART_ITEMS) cartItems: CartItem[] = []
 * 
 * 说明：
 * - 每个商品关联到用户手机号
 * - 退出登录不清空购物车（保留数据）
 * - 添加商品时自动关联当前登录用户
 * 
 * 示例数据：[{
 *   id: '26010105106',
 *   title: 'HUAWEI MatePad 11.5S',
 *   desc: '144Hz高刷全面屏',
 *   price: 2299,
 *   imageUrl: 'https://...',
 *   quantity: 1,
 *   selected: true,
 *   userId: '13800138000'
 * }]
 */
export const CART_ITEMS: string = 'cart_items'

/**
 * ADDRESS_LIST：收货地址列表的存储键名
 * 
 * 作用：用于保存用户的收货地址信息
 * 数据类型：AddressInfo[]（收货地址对象数组）
 * 
 * AddressInfo 结构：
 * - id: string           地址唯一标识
 * - receiverName: string 收货人姓名
 * - receiverPhone: string 收货人电话
 * - province: string     省份
 * - city: string         城市
 * - district: string     区/县
 * - street: string       街道/镇（可选）
 * - detailAddress: string 详细地址
 * - isDefault: boolean   是否默认地址
 * - userId: string       所属用户手机号
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<AddressInfo[]>(ADDRESS_LIST, [])
 * - 在订单确认页面中使用：
 *   @StorageLink(ADDRESS_LIST) addressList: AddressInfo[] = []
 * 
 * 说明：
 * - 每个地址关联到用户手机号
 * - 支持多个收货地址
 * - 只能有一个默认地址
 * - 退出登录不清空地址（保留数据）
 * 
 * 示例数据：[{
 *   id: 'addr_001',
 *   receiverName: '张三',
 *   receiverPhone: '13800138000',
 *   province: '广东省',
 *   city: '深圳市',
 *   district: '南山区',
 *   street: '',
 *   detailAddress: '科技园南区深圳湾科技生态园10栋',
 *   isDefault: true,
 *   userId: '13800138000'
 * }]
 */
export const ADDRESS_LIST: string = 'address_list'

/**
 * AppStorage 应用内存储相关常量
 * 
 * 说明：AppStorage 是 HarmonyOS 提供的应用级状态管理
 * 数据只在应用运行期间存在，应用关闭后数据丢失
 */

/**
 * SEARCH_TIP：当前搜索提示的存储键名
 * 
 * 作用：用于保存当前显示的搜索提示关键词
 * 数据类型：string （字符串）
 * 
 * 使用场景：
 * - 在搜索页面中使用：
 *   @StorageLink(SEARCH_TIP) searchTip: string = ''
 * - 用于在不同组件间传递搜索关键词
 * 
 * 示例数据：'华为Mate 60 Pro'
 */
export const SEARCH_TIP: string = 'search_tip'

/**
 * ORDER_LIST：订单列表的存储键名
 * 
 * 作用：用于保存用户的订单信息
 * 数据类型：OrderInfo[]（订单对象数组）
 * 
 * OrderInfo 结构：
 * - orderId: string          订单ID
 * - userId: string           用户手机号
 * - items: CartItem[]        商品列表
 * - address: AddressInfo     收货地址
 * - totalPrice: number       总价
 * - status: string           订单状态（待付款、待收货、待评价、售后退款、已完成）
 * - createTime: number       创建时间戳
 * - payTime?: number         付款时间戳
 * - deliveryTime?: number    发货时间戳
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<OrderInfo[]>(ORDER_LIST, [])
 * - 在订单相关页面中使用：
 *   @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
 */
export const ORDER_LIST: string = 'order_list'

/**
 * POINTS_DATA: 积分数据的存储键名
 * 
 * 作用：用于保存用户的积分信息
 * 数据类型：PointRecord[]（积分记录对象数组）
 * 
 * PointRecord 结构：
 * - id: string           记录ID
 * - userId: string       用户手机号
 * - points: number       积分数量
 * - source: string       来源（购买、签到、活动等）
 * - orderId?: string     关联订单ID（如果是购买获得）
 * - createTime: number   创建时间戳
 * - description: string  描述
 */
export const POINTS_DATA: string = 'points_data'

/**
 * COUPON_DATA: 优惠券数据的存储键名
 * 
 * 作用：用于保存用户的优惠券信息
 * 数据类型：CouponRecord[]（优惠券记录对象数组）
 * 
 * CouponRecord 结构：
 * - id: string           优惠券ID
 * - userId: string       用户手机号
 * - name: string         优惠券名称
 * - amount: number       优惠金额
 * - minSpend: number     最低消费金额
 * - expiryDate: number   过期时间戳
 * - used: boolean        是否已使用
 */
export const COUPON_DATA: string = 'coupon_data'

/**
 * SHOPPING_CODE_DATA: 优购码数据的存储键名
 * 
 * 作用：用于保存用户的优购码信息
 * 数据类型：ShoppingCodeRecord[]（优购码记录对象数组）
 * 
 * ShoppingCodeRecord 结构：
 * - id: string           优购码ID
 * - userId: string       用户手机号
 * - code: string         优购码
 * - amount: number       金额
 * - used: boolean        是否已使用
 * - createTime: number   创建时间戳
 */
export const SHOPPING_CODE_DATA: string = 'shopping_code_data'

/**
 * USER_AVATAR: 用户头像的存储键名
 * 
 * 作用：用于保存用户选择的头像 URL
 * 数据类型：{ [userId: string]: string }（用户ID 到头像 URL 的映射）
 * 
 * 使用场景：
 * - 在 EntryAbility 中初始化：
 *   PersistentStorage.persistProp<Record<string, string>>(USER_AVATAR, {})
 * - 在用户中心页面中使用：
 *   @StorageLink(USER_AVATAR) userAvatar: Record<string, string> = {}
 * 
 * 示例数据：{ '13800138000': 'https://example.com/avatar1.jpg' }
 */
export const USER_AVATAR: string = 'user_avatar'
