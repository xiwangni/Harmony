# 🛒 华为商城 HarmonyOS 项目完整总结

> **项目名称**：华为商城购物应用  
> **开发平台**：HarmonyOS（鸿蒙操作系统）  
> **开发语言**：ArkTS（TypeScript超集）  
> **适合人群**：零基础 HarmonyOS 开发小白  
> **文档更新**：2025-12-01

---

## 📚 目录

- [项目概述](#项目概述)
- [技术架构](#技术架构)
- [项目结构](#项目结构)
- [所有页面详细说明](#所有页面详细说明)
- [数据管理机制](#数据管理机制)
- [常见问题解答](#常见问题解答)

---

## 🎯 项目概述

### 这是什么项目？

这是一个**完整的在线购物商城应用**，类似于淘宝、京东等电商平台，专为 HarmonyOS（鸿蒙系统）开发。

### 核心功能

✅ **商品浏览**：首页推荐、分类浏览、搜索查找  
✅ **购物车管理**：加入购物车、修改数量、全选结算  
✅ **订单管理**：下单、支付、收货、评价  
✅ **用户系统**：登录注册、个人中心、地址管理  
✅ **商品详情**：图片轮播、规格选择、立即购买

### 应用截图说明

```
┌─────────────────────────┐
│       首页展示          │
│   - 轮播图              │
│   - 分类入口            │
│   - 商品推荐            │
└─────────────────────────┘
          ↓
┌─────────────────────────┐
│     商品详情页          │
│   - 商品图片轮播        │
│   - 价格信息            │
│   - 加入购物车/立即购买 │
└─────────────────────────┘
          ↓
┌─────────────────────────┐
│      购物车页           │
│   - 商品列表            │
│   - 数量调节            │
│   - 去结算              │
└─────────────────────────┘
          ↓
┌─────────────────────────┐
│     确认订单页          │
│   - 选择地址            │
│   - 确认商品            │
│   - 提交订单            │
└─────────────────────────┘
```

---

## 🏗️ 技术架构

### 开发语言：ArkTS

**什么是 ArkTS？**

ArkTS 是 TypeScript 的超集，专为 HarmonyOS 设计。

```
JavaScript → TypeScript → ArkTS
   ↓             ↓           ↓
动态类型      静态类型    HarmonyOS专用
```

**ArkTS 核心特点**：
- ✅ 基于 TypeScript，语法熟悉
- ✅ 使用装饰器（@State、@Component等）
- ✅ 声明式 UI，自动更新界面
- ✅ 类型安全，减少运行时错误

### 核心概念

#### 1. 装饰器（Decorator）

装饰器就像"标签"，以 `@` 开头，告诉系统这段代码的特殊用途。

| 装饰器 | 作用 | 使用场景 |
|--------|------|----------|
| `@Entry` | 标记页面入口 | 每个可独立打开的页面 |
| `@Component` | 标记组件 | 所有自定义UI组件 |
| `@State` | 本地状态变量 | 页面内部的可变数据 |
| `@StorageLink` | 全局共享状态 | 多页面共享的数据 |
| `@Builder` | UI构建器 | 可复用的UI模板 |

**代码示例**：
```typescript
@Entry              // 这是一个页面
@Component          // 这是一个组件
struct MyPage {
  @State count: number = 0  // 状态变量，变化时UI自动更新
  
  build() {
    Column() {
      Text(`点击了 ${this.count} 次`)
      Button('点击')
        .onClick(() => {
          this.count++  // 修改状态，UI自动刷新
        })
    }
  }
}
```

#### 2. 组件（Component）

组件是 UI 的"积木块"，可以自由组合。

**常用组件**：
- `Column` - 垂直布局（从上到下）
- `Row` - 水平布局（从左到右）
- `Text` - 显示文字
- `Image` - 显示图片
- `Button` - 按钮
- `List` - 列表（可滚动）
- `Grid` - 网格布局
- `Tabs` - 标签页

**组合示例**：
```typescript
Column() {          // 垂直容器
  Text('标题')      // 第1行：文字
  Row() {           // 第2行：水平容器
    Image('icon')   // 图片
    Text('描述')    // 文字
  }
  Button('按钮')    // 第3行：按钮
}
```

#### 3. 路由导航

页面跳转使用 `router` 模块：

```typescript
import { router } from '@kit.ArkUI'

// 打开新页面（保留当前页）
router.pushUrl({
  url: 'pages/product/ProductDetail',
  params: { productId: 'P001' }  // 传递参数
})

// 返回上一页
router.back()

// 获取参数
const params = router.getParams()
const productId = params.productId
```

#### 4. 状态管理

**本地状态 @State**（只在当前页面使用）：
```typescript
@State username: string = ''
```

**全局状态 @StorageLink**（所有页面共享）：
```typescript
// 定义 Key
export const CURRENT_USER = 'currentUser'

// 使用
@StorageLink(CURRENT_USER) currentUser: string = ''

// 修改后，所有页面自动同步
```

---

## 📁 项目结构

```
harmonyProject/
├── entry/                          # 主模块
│   └── src/main/
│       ├── ets/                    # 代码目录
│       │   ├── pages/              # 页面文件夹
│       │   │   ├── Index.ets                  # ⭐ 主入口（底部导航）
│       │   │   ├── home/Home.ets              # ⭐ 首页
│       │   │   ├── category/                  # 分类模块
│       │   │   ├── product/ProductDetail.ets  # ⭐ 商品详情
│       │   │   ├── shoppingCart/ShoppingCart.ets  # ⭐ 购物车
│       │   │   ├── order/                     # 订单模块
│       │   │   │   ├── OrderConfirm.ets       # ⭐ 确认订单
│       │   │   │   ├── Payment.ets            # 支付页面
│       │   │   │   ├── PendingPayment.ets     # 待付款
│       │   │   │   ├── PendingDelivery.ets    # 待收货
│       │   │   │   ├── PendingReview.ets      # 待评价
│       │   │   │   └── OrderList.ets          # 订单列表
│       │   │   ├── login/Login.ets            # ⭐ 登录页
│       │   │   ├── user/                      # 用户模块
│       │   │   └── userCenter/UserCenter.ets  # ⭐ 个人中心
│       │   ├── components/         # 公共组件
│       │   ├── utils/              # 工具文件
│       │   │   ├── constant.ets               # 常量定义
│       │   │   ├── productData.ets            # 商品数据（100款）
│       │   │   └── addressData.ets            # 地址数据
│       │   └── api/                # 网络请求
│       └── resources/              # 资源文件
│           └── base/
│               ├── element/        # 字符串、颜色等
│               ├── media/          # 图片资源
│               └── profile/        # 配置文件
└── README.md                       # 本文档
```

---

## 🎨 所有页面详细说明

### 页面 1：应用主入口（Index.ets）

#### 📌 功能说明

这是整个应用的"骨架"，实现底部 5 个 Tab 页的切换。

#### 📱 页面结构

```
┌─────────────────────────────┐
│                             │
│    当前Tab的内容显示区      │  ← 根据选中的Tab显示不同页面
│                             │
│                             │
├─────────────────────────────┤
│  🏠   📂   🔍   🛒   👤    │  ← 底部Tab导航栏
│ 首页  分类  发现 购物车 我的│
└─────────────────────────────┘
```

#### 💡 实现原理（小白版详解）

**第1步：定义 Tab 菜单数据**

```typescript
// 定义菜单项的数据结构
interface MenuItemType {
  icon: string,  // 图标名称
  text: string   // 显示文字
}

// 创建5个Tab的数据
@State menus: MenuItemType[] = [
  { icon: 'ic_public_home_filled', text: '首页' },     // 索引0
  { icon: 'ic_public_view_grid', text: '分类' },       // 索引1
  { icon: 'ic_public_timer', text: '发现' },           // 索引2
  { icon: 'ic_public_appstore', text: '购物车' },      // 索引3
  { icon: 'ic_public_contacts', text: '我的' },        // 索引4
]
```

**第2步：记录当前选中的 Tab**

```typescript
@State currentIndex: number = 0  // 默认显示首页（索引0）
// @State 表示这是一个"状态变量"
// 当 currentIndex 变化时，UI 会自动更新
```

**第3步：使用 Tabs 组件创建底部导航**

```typescript
build() {
  Column() {  // 垂直布局容器
    Tabs({ index: this.currentIndex }) {  // Tabs 组件
      // ForEach 循环创建5个Tab
      ForEach(this.menus, (item, index) => {
        TabContent() {  // Tab内容容器
          // 根据索引显示不同页面
          this.TabEachBuilder(index)
        }
        .tabBar(this.TabBarBuilder(item, index))  // 底部Tab按钮
      })
    }
    .onChange((index) => {  // Tab切换事件
      this.currentIndex = index  // 更新当前索引
    })
  }
}
```

**第4步：根据索引显示对应页面**

```typescript
@Builder
TabEachBuilder(index: number) {
  if (index === 0) {
    Home()           // 显示首页
  } else if (index === 1) {
    Classify()       // 显示分类页
  } else if (index === 2) {
    Activity()       // 显示发现页
  } else if (index === 3) {
    ShoppingCart()   // 显示购物车
  } else {
    UserCenter()     // 显示个人中心
  }
}
```

#### 🔄 工作流程

```
用户打开APP
    ↓
显示首页（currentIndex = 0）
    ↓
用户点击"购物车"Tab
    ↓
触发 onChange 事件
    ↓
currentIndex 变成 3
    ↓
系统检测到状态变化
    ↓
自动调用 TabEachBuilder(3)
    ↓
显示 ShoppingCart() 购物车页面
```

#### 🎓 知识点总结

1. **@State 状态管理**：
   - 变量值改变时，UI 自动更新
   - 不需要手动刷新界面

2. **ForEach 循环**：
   - 遍历数组，创建多个组件
   - `ForEach(数组, (元素, 索引) => { ... })`

3. **条件渲染**：
   - 使用 `if-else` 根据条件显示不同内容

---

### 页面 2：首页（Home.ets）

#### 📌 功能说明

展示商品推荐、轮播图、分类入口，是用户打开应用看到的第一个页面。

#### 📱 页面结构

```
首页
├── 🔝 顶部导航栏
│   ├── 华为 Logo
│   ├── 🔍 搜索框（点击跳转搜索页）
│   └── 📷 扫一扫 / 📧 消息图标
│
├── 🎠 轮播图（Banner）
│   ├── 图片1 ●○○（自动3秒切换）
│   ├── 图片2 ○●○
│   └── 图片3 ○○●
│
├── 🔲 分类入口（3×3网格）
│   ├── 📱 手机  💻 电脑  ⌚ 穿戴
│   ├── 🎧 音响  📱 平板  🏠 智能家居
│   └── 🚗 出行  🏋️ 运动  ⚙️ 配件
│
├── 🎁 专区推荐
│   ├── 🆕 新品首发
│   ├── 🏠 华为智选
│   └── 🔥 热销爆款
│
└── ⭐ 好物精选（商品列表）
    ├── 商品卡片1（点击跳转详情页）
    ├── 商品卡片2
    └── ...（显示20个随机商品）
```

#### 💡 核心功能实现

##### 功能1️⃣：轮播图（自动播放）

**是什么？**  
自动滑动的图片展示，用于展示活动、新品等重要信息。

**代码实现**：
```typescript
// 轮播图数据
@State banners: BannerType[] = [
  { imageUrl: 'banner1.jpg', title: '新品上市' },
  { imageUrl: 'banner2.jpg', title: '限时优惠' },
  { imageUrl: 'banner3.jpg', title: '热销推荐' }
]

// UI代码
Swiper() {  // 轮播组件
  ForEach(this.banners, (banner) => {
    Image(banner.imageUrl)  // 显示图片
      .width('100%')
      .height(200)
  })
}
.autoPlay(true)      // 开启自动播放
.interval(3000)      // 每3秒（3000毫秒）切换一次
.indicator(true)     // 显示底部圆点指示器
.loop(true)          // 循环播放
```

**效果演示**：
```
0秒：显示图片1  ●○○
3秒：显示图片2  ○●○  （自动切换）
6秒：显示图片3  ○○●
9秒：显示图片1  ●○○  （循环回第1张）
```

##### 功能2️⃣：分类入口（3×3网格）

**是什么？**  
9个分类图标，点击跳转到对应分类页面。

**代码实现**：
```typescript
// 分类数据（在 classifyData.ets 中定义）
const classifyData = [
  { id: 1, name: '手机', icon: 'icon_phone' },
  { id: 2, name: '电脑', icon: 'icon_computer' },
  { id: 3, name: '穿戴', icon: 'icon_watch' },
  { id: 4, name: '音响', icon: 'icon_audio' },
  { id: 5, name: '平板', icon: 'icon_tablet' },
  { id: 6, name: '智能家居', icon: 'icon_smart_home' },
  { id: 7, name: '出行', icon: 'icon_travel' },
  { id: 8, name: '运动', icon: 'icon_sport' },
  { id: 9, name: '配件', icon: 'icon_accessory' }
]

// UI代码
Grid() {  // 网格布局组件
  ForEach(classifyData, (item) => {
    GridItem() {  // 网格中的每一项
      Column() {
        // 分类图标
        Image($r(`app.media.${item.icon}`))
          .width(40)
          .height(40)
        // 分类名称
        Text(item.name)
          .fontSize(12)
      }
      .onClick(() => {
        // 点击跳转到分类页面
        router.pushUrl({
          url: 'pages/category/CategoryPage',
          params: { category: item.name }  // 传递分类名称
        })
      })
    }
  })
}
.columnsTemplate('1fr 1fr 1fr')  // 3列，每列宽度相等
.rowsTemplate('1fr 1fr 1fr')     // 3行，每行高度相等
```

**布局效果**：
```
┌────────┬────────┬────────┐
│  手机  │  电脑  │  穿戴  │  第1行
├────────┼────────┼────────┤
│  音响  │  平板  │  智能  │  第2行
├────────┼────────┼────────┤
│  出行  │  运动  │  配件  │  第3行
└────────┴────────┴────────┘
  第1列   第2列   第3列
```

**点击流程**：
```
用户点击"手机"图标
    ↓
触发 onClick 事件
    ↓
调用 router.pushUrl()
    ↓
跳转到 CategoryPage 页面
    ↓
传递参数 { category: '手机' }
    ↓
CategoryPage 接收参数
    ↓
显示手机分类的商品列表
```

##### 功能3️⃣：好物精选（商品列表）

**是什么？**  
随机显示 20 款商品，点击可查看详情。

**数据来源（100款商品）**：
```typescript
// productData.ets 文件中定义
export const PRODUCT_LIST: ProductInfo[] = [
  {
    id: 'P001',                           // 商品ID
    name: 'Mate 60 Pro',                  // 商品名称
    description: '卫星通信|鸿蒙4.0',      // 商品描述
    price: 6999,                          // 价格
    imageUrl: 'product_phone_mate60pro',  // 图片资源名称
    category: 'phone',                    // 分类
    stock: 100,                           // 库存
    brand: '华为',                        // 品牌
    sales: 5280                           // 销量
  },
  // ... 共100款商品
]
```

**代码实现**：
```typescript
@State productList: ProductInfo[] = []  // 商品列表

// 页面加载时执行
aboutToAppear() {
  // 获取随机20个商品
  this.productList = getRandomProducts(20)
}

build() {
  List() {  // 列表组件
    ForEach(this.productList, (product) => {
      ListItem() {  // 列表项
        // 商品卡片
        Row() {
          // 商品图片
          Image($r(`app.media.${product.imageUrl}`))
            .width(100)
            .height(100)
            .borderRadius(8)
          
          // 商品信息
          Column() {
            Text(product.name)          // 商品名称
              .fontSize(16)
              .fontWeight(600)
            Text(product.description)   // 商品描述
              .fontSize(12)
              .fontColor('#666')
            Text(`¥${product.price}`)   // 价格
              .fontSize(18)
              .fontColor('#cf0a2c')
          }
        }
        .onClick(() => {
          // 点击跳转到商品详情页
          router.pushUrl({
            url: 'pages/product/ProductDetail',
            params: { productId: product.id }  // 传递商品ID
          })
        })
      }
    })
  }
}
```

**随机算法（洗牌算法）**：
```typescript
export function getRandomProducts(count: number): ProductInfo[] {
  // 复制数组，避免修改原数组
  const shuffled = [...PRODUCT_LIST]
  
  // Fisher-Yates 洗牌算法
  for (let i = shuffled.length - 1; i > 0; i--) {
    // 生成随机索引
    const j = Math.floor(Math.random() * (i + 1))
    // 交换位置
    [shuffled[i], shuffled[j]] = [shuffled[j], shuffled[i]]
  }
  
  // 返回前 count 个商品
  return shuffled.slice(0, count)
}
```

**洗牌过程示例**：
```
原数组：[A, B, C, D, E]

第1次：随机选一个与末尾E交换
      [A, B, C, E, D]  （假设选中D）

第2次：随机选一个与E交换
      [A, E, C, B, D]  （假设选中B）

...继续打乱

最终：[E, C, A, D, B]  （完全随机）

取前20个 → 随机20款商品
```

#### 🎓 知识点总结

1. **Swiper 轮播组件**：
   - `autoPlay(true)` - 自动播放
   - `interval(3000)` - 间隔时间（毫秒）
   - `indicator(true)` - 显示指示器

2. **Grid 网格布局**：
   - `columnsTemplate('1fr 1fr 1fr')` - 定义列
   - `rowsTemplate('1fr 1fr 1fr')` - 定义行
   - `1fr` 表示平均分配空间

3. **数组操作**：
   - `[...array]` - 复制数组
   - `.slice(0, count)` - 截取前count个元素
   - 交换元素 `[a, b] = [b, a]`

---

### 页面 3：商品详情页（ProductDetail.ets）

#### 📌 功能说明

显示商品的详细信息，支持加入购物车和立即购买。

#### 📱 页面结构

```
商品详情页
├── 🔝 顶部导航栏
│   ├── ← 返回按钮
│   ├── 分享按钮
│   └── 购物车图标
│
├── 📸 商品轮播图（3张）
│   ├── 图片1  1/3
│   ├── 图片2  2/3
│   └── 图片3  3/3（可左右滑动）
│
├── 💰 价格信息
│   ├── 预估到手价：¥6999
│   ├── 官方价格：¥7999
│   └── 已售 5280 件
│
├── 📝 商品信息
│   ├── 商品名称：Mate 60 Pro
│   └── 商品描述：卫星通信|鸿蒙4.0|超光变镜头
│
├── 🏆 排行榜
│   └── 排行榜 手机热卖榜 第3名
│
├── 📋 商品详情
│   ├── 规格参数
│   ├── 包装清单
│   └── 产品亮点
│
└── 🔽 底部操作栏
    ├── 🛒 加入购物车
    └── 💳 立即购买
```

#### 💡 核心功能实现

##### 功能1️⃣：接收商品ID并加载数据

**完整流程图**：
```
首页点击商品卡片
    ↓
router.pushUrl({
  url: 'ProductDetail',
  params: { productId: 'P001' }  ← 传递商品ID
})
    ↓
ProductDetail 页面打开
    ↓
aboutToAppear() 生命周期执行
    ↓
获取路由参数
const params = router.getParams()
const productId = params.productId  ← 得到 'P001'
    ↓
根据ID查找商品数据
const product = PRODUCT_LIST.find(p => p.id === productId)
    ↓
保存商品信息到状态变量
this.productInfo = product
    ↓
生成轮播图（使用商品图片重复3次）
this.imageSwiper = [
  { ImageUrl: product.imageUrl },
  { ImageUrl: product.imageUrl },
  { ImageUrl: product.imageUrl }
]
    ↓
显示商品详情
UI自动更新显示商品信息
```

**代码实现**：
```typescript
// 定义路由参数的类型
interface RouteParams {
  productId: string
}

@Entry
@Component
struct ProductDetail {
  // 商品信息（初始为null，加载后赋值）
  @State productInfo: ProductInfo | null = null
  // 轮播图数据
  @State imageSwiper: imageSwiperType[] = []
  
  // 页面即将显示时执行
  aboutToAppear() {
    // 步骤1：获取路由参数
    const params = router.getParams() as RouteParams
    
    if (params && params.productId) {
      // 步骤2：根据ID查找商品
      const product = PRODUCT_LIST.find(p => p.id === params.productId)
      
      if (product) {
        // 步骤3：保存商品信息
        this.productInfo = product
        
        // 步骤4：生成轮播图（重复3次）
        this.imageSwiper = [
          { ImageUrl: product.imageUrl },
          { ImageUrl: product.imageUrl },
          { ImageUrl: product.imageUrl }
        ]
      }
    }
  }
  
  build() {
    Column() {
      if (!this.productInfo) {
        // 商品信息还没加载，显示加载提示
        Text('加载中...')
          .fontSize(16)
          .fontColor('#999')
      } else {
        // 商品信息已加载，显示详情
        Column() {
          // 轮播图
          ImageSwiperPreview({ imageSwiper: this.imageSwiper })
          
          // 价格
          Text(`¥${this.productInfo.price}`)
            .fontSize(24)
            .fontColor('#cf0a2c')
          
          // 商品名称
          Text(this.productInfo.name)
            .fontSize(16)
            .fontWeight(600)
          
          // 商品描述
          Text(this.productInfo.description)
            .fontSize(12)
            .fontColor('#666')
        }
      }
    }
  }
}
```

**关键知识点**：

1. **类型断言 `as`**：
```typescript
const params = router.getParams() as RouteParams
// 告诉TypeScript：params的类型是RouteParams
```

2. **可选链 `?.`**：
```typescript
params?.productId
// 如果 params 存在，返回 params.productId
// 如果 params 是 null，返回 undefined（不报错）
```

3. **数组 find() 方法**：
```typescript
PRODUCT_LIST.find(p => p.id === 'P001')
// 查找第一个满足条件的元素
// 找到：返回该元素
// 找不到：返回 undefined
```

##### 功能2️⃣：加入购物车

**完整流程图**：
```
用户点击"加入购物车"
    ↓
检查登录状态
    ├── 未登录 → 显示提示框
    │              ├── "去登录" → 跳转登录页
    │              └── "取消" → 关闭提示
    └── 已登录 ↓
检查商品信息是否存在
    ├── 不存在 → 显示错误提示
    └── 存在 ↓
检查购物车中是否已有该商品
    ├── 已有 → 数量+1
    │          ↓
    │        显示"商品数量已更新为X"
    └── 没有 → 创建新购物车项
               ↓
             添加到全局购物车数组
             cartItems.push(newItem)
               ↓
             显示成功提示
               ├── "继续购物" → 关闭提示
               └── "去购物车" → 跳转购物车页（Tab索引3）
```

**代码实现（带详细注释）**：
```typescript
// 全局购物车数据（所有页面共享）
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []
// 当前登录用户（所有页面共享）
@StorageLink(CURRENT_USER) currentUser: string = ''

addToCart() {
  // ===== 步骤1：检查登录状态 =====
  if (!this.currentUser) {
    AlertDialog.show({
      title: '提示',
      message: '请先登录后再加入购物车',
      primaryButton: {
        value: '取消',
        action: () => {}  // 点击取消，什么都不做
      },
      secondaryButton: {
        value: '去登录',
        action: () => {
          // 跳转到登录页
          router.pushUrl({ url: 'pages/login/Login' })
        }
      }
    })
    return  // 终止执行
  }
  
  // ===== 步骤2：检查商品信息 =====
  if (!this.productInfo) {
    AlertDialog.show({
      title: '错误',
      message: '商品信息加载失败',
      confirm: { value: '确定', action: () => {} }
    })
    return  // 终止执行
  }
  
  // ===== 步骤3：检查购物车中是否已有 =====
  const existIndex = this.cartItems.findIndex(
    item => item.id === this.productInfo!.id &&      // 商品ID相同
            item.userId === this.currentUser         // 用户ID相同
  )
  
  // ===== 步骤4：更新购物车 =====
  if (existIndex !== -1) {
    // 商品已存在，数量+1
    this.cartItems[existIndex].quantity += 1
    
    AlertDialog.show({
      title: '添加成功',
      message: `商品数量已更新为 ${this.cartItems[existIndex].quantity}`,
      confirm: { value: '确定', action: () => {} }
    })
  } else {
    // 商品不存在，新增到购物车
    const newItem: CartItem = {
      id: this.productInfo!.id,
      title: this.productInfo!.name,
      desc: this.productInfo!.description,
      price: this.productInfo!.price,
      imageUrl: this.productInfo!.imageUrl,  // ⭐ 传递商品图片
      quantity: 1,                            // 初始数量为1
      selected: true,                         // 默认选中
      userId: this.currentUser
    }
    this.cartItems.push(newItem)  // 添加到购物车数组
    
    AlertDialog.show({
      title: '添加成功',
      message: '已加入购物车',
      primaryButton: {
        value: '继续购物',
        action: () => {}
      },
      secondaryButton: {
        value: '去购物车',
        action: () => {
          // 跳转到购物车Tab（主页Index，索引3）
          router.pushUrl({
            url: 'pages/Index',
            params: { index: 3 }
          })
        }
      }
    })
  }
}
```

**关键知识点**：

1. **findIndex() 方法**：
```typescript
const existIndex = this.cartItems.findIndex(
  item => item.id === productId
)
// 查找符合条件的元素索引
// 找到：返回索引（0, 1, 2...）
// 找不到：返回 -1
```

2. **非空断言 `!`**：
```typescript
this.productInfo!.id
// 告诉TypeScript：我确定productInfo不是null
// ⚠️ 使用前必须先检查是否为null
```

3. **数组操作**：
```typescript
// 修改数组元素
this.cartItems[existIndex].quantity += 1

// 添加元素到数组末尾
this.cartItems.push(newItem)
```

**数据示例**：
```
假设购物车数据：
cartItems = [
  { id: 'P001', title: 'Mate 60 Pro', quantity: 1, userId: '138****8888' },
  { id: 'P002', title: 'MateBook X', quantity: 2, userId: '138****8888' }
]

场景1：添加已有商品 P001
    ↓
findIndex 找到 P001，existIndex = 0
    ↓
cartItems[0].quantity += 1
    ↓
结果：
cartItems = [
  { id: 'P001', quantity: 2, ... },  ← 数量从1变成2
  { id: 'P002', quantity: 2, ... }
]

场景2：添加新商品 P003
    ↓
findIndex 找不到 P003，existIndex = -1
    ↓
创建 newItem 并 push 到数组
    ↓
结果：
cartItems = [
  { id: 'P001', quantity: 1, ... },
  { id: 'P002', quantity: 2, ... },
  { id: 'P003', quantity: 1, ... }  ← 新增
]
```

##### 功能3️⃣：立即购买

**流程**：
```
用户点击"立即购买"
    ↓
检查登录状态
    ├── 未登录 → 提示登录
    └── 已登录 ↓
检查商品信息
    ├── 不存在 → 显示错误
    └── 存在 ↓
跳转到确认订单页
传递商品信息
    ↓
OrderConfirm 页面显示订单确认界面
```

**代码实现**：
```typescript
buyNow() {
  // 检查登录
  if (!this.currentUser) {
    AlertDialog.show({
      title: '提示',
      message: '请先登录后再购买',
      secondaryButton: {
        value: '去登录',
        action: () => {
          router.pushUrl({ url: 'pages/login/Login' })
        }
      }
    })
    return
  }
  
  // 检查商品信息
  if (!this.productInfo) {
    AlertDialog.show({
      title: '错误',
      message: '商品信息加载失败',
      confirm: { value: '确定', action: () => {} }
    })
    return
  }
  
  // 跳转到确认订单页
  router.pushUrl({
    url: 'pages/order/OrderConfirm',
    params: {
      source: 'buyNow',  // 来源标记：立即购买
      items: [{          // 商品数组（只有1个商品）
        id: this.productInfo.id,
        title: this.productInfo.name,
        desc: this.productInfo.description,
        price: this.productInfo.price,
        imageUrl: this.productInfo.imageUrl,
        quantity: 1,
        selected: true,
        userId: this.currentUser
      }]
    }
  })
}
```

#### 🎓 知识点总结

1. **生命周期 aboutToAppear()**：
   - 在页面显示前执行
   - 适合做初始化工作（加载数据等）

2. **条件渲染**：
   ```typescript
   if (!this.productInfo) {
     Text('加载中...')  // 数据未加载
   } else {
     Column() { ... }   // 数据已加载，显示详情
   }
   ```

3. **全局状态 @StorageLink**：
   - 所有页面共享同一份数据
   - 一处修改，处处同步

---

### 页面 4：购物车（ShoppingCart.ets）

#### 📌 功能说明

管理购物车商品，支持勾选、修改数量、删除、结算。

#### 📱 页面结构

```
购物车页
├── 🔝 标题栏
│   ├── "购物车"
│   └── 用户：138****8888
│
├── 📦 商品列表
│   ├── 商品1
│   │   ├── ☑️ 勾选框
│   │   ├── 🖼️ 商品图片
│   │   ├── 📝 商品信息（名称、描述）
│   │   ├── 💰 价格：¥6999
│   │   └── 🔢 数量调节：[ - ] 2 [ + ]
│   ├── 商品2
│   └── ...
│
└── 🔽 底部操作栏
    ├── ☑️ 全选
    ├── 💰 合计：¥13998
    │   └── 共 2 件
    └── 💳 [去结算] 按钮
```

#### 💡 核心功能实现

##### 功能1️⃣：全局购物车数据

**什么是全局数据？**  
全局数据就像"公共仓库"，所有页面都可以访问和修改同一份数据。

**定义方式**：
```typescript
// 在 constant.ets 中定义 Key
export const CART_ITEMS = 'cartItems'

// 在 ShoppingCart.ets 中使用
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []
```

**工作原理图**：
```
商品详情页
    ↓
用户点击"加入购物车"
    ↓
this.cartItems.push(newItem)  ← 修改全局数据
    ↓
       ┌─────────────────────┐
       │   全局仓库更新       │
       │ cartItems = [...]   │
       └──────────┬──────────┘
                  │
      ┌───────────┼───────────┐
      ↓           ↓           ↓
  购物车页     订单页     其他页面
自动显示新商品  自动更新   自动同步
```

##### 功能2️⃣：显示商品图片（智能判断）

**问题**：商品图片可能是网络 URL 或本地资源名称，需要区别对待。

**解决方案**：
```typescript
// 循环显示商品列表
ForEach(this.getUserCartItems(), (item: CartItem) => {
  Row() {
    // ⭐ 商品图片：智能判断
    Image(item.imageUrl.startsWith('http') 
      ? item.imageUrl                      // 网络图片，直接使用
      : $r(`app.media.${item.imageUrl}`)  // 本地资源，使用$r()引用
    )
    .width(80)              // 图片宽度80vp
    .height(80)             // 图片高度80vp
    .objectFit(ImageFit.Cover)  // 填充方式：覆盖
    .borderRadius(8)        // 圆角8vp
    .margin({ right: 10 })  // 右边距10vp
    
    // 商品信息
    Column() {
      Text(item.title)      // 商品名称
      Text(item.desc)       // 商品描述
      Text(`¥${item.price}`)  // 价格
    }
  }
})
```

**判断逻辑详解**：
```
情况1：网络图片
item.imageUrl = "http://example.com/pic.jpg"
    ↓
startsWith('http') = true
    ↓
直接使用：Image("http://example.com/pic.jpg")

情况2：本地资源
item.imageUrl = "product_phone_mate60pro"
    ↓
startsWith('http') = false
    ↓
使用资源引用：Image($r('app.media.product_phone_mate60pro'))
    ↓
引用文件：entry/src/main/resources/base/media/product_phone_mate60pro.png
```

##### 功能3️⃣：全选/取消全选

**流程**：
```
用户点击"全选"按钮
    ↓
检查当前是否全部选中
    ├── 已全选 → 取消全选（所有商品 selected = false）
    └── 未全选 → 全选（所有商品 selected = true）
        ↓
      UI 自动更新显示
```

**代码实现**：
```typescript
@State selectAll: boolean = false  // 全选状态

toggleSelectAll() {
  // 切换全选状态
  this.selectAll = !this.selectAll
  
  // 更新所有商品的选中状态
  this.cartItems.forEach(item => {
    if (item.userId === this.currentUser) {
      item.selected = this.selectAll  // 设置为全选状态
    }
  })
}
```

**forEach 方法详解**：
```typescript
// forEach 遍历数组，对每个元素执行操作
this.cartItems.forEach(item => {
  // item 是当前遍历到的元素
  item.selected = true  // 修改每个元素
})
```

##### 功能4️⃣：数量调节

**UI 效果**：
```
┌─────────────────────────┐
│  [ - ]  [  2  ]  [ + ]  │
│  减少    数量    增加    │
└─────────────────────────┘
```

**代码实现**：
```typescript
// 增加数量
increaseQuantity(itemId: string) {
  // 查找商品
  const index = this.cartItems.findIndex(
    i => i.id === itemId && i.userId === this.currentUser
  )
  
  if (index !== -1) {
    const oldItem = this.cartItems[index]
    // 创建新对象（保留所有属性，只改数量）
    const newItem: CartItem = {
      ...oldItem,  // 扩展运算符：复制所有属性
      quantity: oldItem.quantity + 1  // 数量+1
    }
    this.cartItems[index] = newItem  // 替换
  }
}

// 减少数量
decreaseQuantity(itemId: string) {
  const index = this.cartItems.findIndex(
    i => i.id === itemId && i.userId === this.currentUser
  )
  
  if (index !== -1) {
    const oldItem = this.cartItems[index]
    
    if (oldItem.quantity > 1) {
      // 数量大于1，可以减少
      const newItem: CartItem = {
        ...oldItem,
        quantity: oldItem.quantity - 1  // 数量-1
      }
      this.cartItems[index] = newItem
    } else {
      // 数量为1，提示删除
      AlertDialog.show({
        title: '提示',
        message: '确定要删除该商品吗？',
        secondaryButton: {
          value: '删除',
          action: () => {
            this.deleteItem(itemId)  // 删除商品
          }
        }
      })
    }
  }
}

// UI代码
Row() {
  // 减少按钮
  Text('-')
    .width(24)
    .height(24)
    .textAlign(TextAlign.Center)
    .border({ width: 1, color: '#ddd' })
    .onClick(() => {
      this.decreaseQuantity(item.id)
    })
  
  // 数量显示
  Text(item.quantity.toString())
    .fontSize(14)
    .width(30)
    .textAlign(TextAlign.Center)
  
  // 增加按钮
  Text('+')
    .width(24)
    .height(24)
    .textAlign(TextAlign.Center)
    .border({ width: 1, color: '#cf0a2c' })
    .fontColor('#cf0a2c')
    .onClick(() => {
      this.increaseQuantity(item.id)
    })
}
```

**对象扩展运算符 `...` 详解**：
```typescript
const oldItem = {
  id: 'P001',
  title: 'Mate 60 Pro',
  quantity: 2,
  price: 6999
}

const newItem = {
  ...oldItem,  // 展开oldItem的所有属性
  quantity: 3  // 覆盖quantity属性
}

// 等价于：
const newItem = {
  id: 'P001',
  title: 'Mate 60 Pro',
  quantity: 3,      // 被覆盖
  price: 6999
}
```

##### 功能5️⃣：计算总价

**公式**：
```
总价 = 商品1价格×数量 + 商品2价格×数量 + ...
（只计算选中的商品）
```

**代码实现**：
```typescript
getTotalPrice(): number {
  return this.cartItems
    .filter(item => 
      item.userId === this.currentUser &&  // 条件1：当前用户
      item.selected                         // 条件2：已选中
    )
    .reduce((total, item) => 
      total + item.price * item.quantity,  // 累加价格×数量
      0  // 初始值为0
    )
}
```

**reduce() 方法详解**：
```typescript
// reduce 累加器
array.reduce((累加器, 当前元素) => 累加逻辑, 初始值)

// 例子：计算数组总和
[1, 2, 3].reduce((total, num) => total + num, 0)

// 执行过程：
第1次：total = 0, num = 1 → 返回 0 + 1 = 1
第2次：total = 1, num = 2 → 返回 1 + 2 = 3
第3次：total = 3, num = 3 → 返回 3 + 3 = 6
// 最终结果：6
```

**完整示例**：
```
购物车数据：
[
  { price: 6999, quantity: 2, selected: true, userId: '138' },   // 13998
  { price: 7999, quantity: 1, selected: false, userId: '138' },  // 跳过
  { price: 2999, quantity: 1, selected: true, userId: '138' }    // 2999
]

步骤1：filter 筛选（当前用户 + 已选中）
→ [
    { price: 6999, quantity: 2 },
    { price: 2999, quantity: 1 }
  ]

步骤2：reduce 累加
→ 第1次：0 + 6999*2 = 13998
  第2次：13998 + 2999*1 = 16997

结果：¥16997
```

##### 功能6️⃣：去结算

**流程**：
```
用户点击"去结算"
    ↓
获取选中的商品
    ├── 没选中 → 提示"请先选择要结算的商品"
    └── 已选中 ↓
跳转到确认订单页
传递商品列表
    ↓
OrderConfirm 页面显示订单确认界面
```

**代码实现**：
```typescript
goToCheckout() {
  // 获取选中的商品
  const selectedItems = this.getUserCartItems()
    .filter(item => item.selected)
  
  // 检查是否选中了商品
  if (selectedItems.length === 0) {
    AlertDialog.show({
      title: '提示',
      message: '请先选择要结算的商品',
      confirm: { value: '确定', action: () => {} }
    })
    return
  }
  
  // 跳转到确认订单页
  router.pushUrl({
    url: 'pages/order/OrderConfirm',
    params: {
      source: 'cart',  // 来源：购物车
      items: selectedItems  // 传递选中的商品
    }
  })
}
```

#### 🎓 知识点总结

1. **@StorageLink 全局状态**：
   - 所有页面共享同一份数据
   - 一处修改，处处自动同步

2. **数组方法**：
   - `.filter()` - 筛选符合条件的元素
   - `.reduce()` - 累加计算
   - `.forEach()` - 遍历执行操作
   - `.findIndex()` - 查找元素索引

3. **扩展运算符 `...`**：
   - 复制对象所有属性
   - 可以覆盖指定属性

---

### 页面 5：确认订单页（OrderConfirm.ets）

#### 📌 功能说明

展示订单详情，选择收货地址，提交订单。

#### 📱 页面结构

```
确认订单页
├── 🔝 导航栏
│   └── ← 确认订单
│
├── 📍 收货地址
│   ├── 🏠 当前地址（默认地址）
│   │   ├── 张三  138****8888
│   │   └── 深圳市南山区科技园中路XX号
│   └── > 选择其他地址
│
├── 📦 商品清单
│   ├── 商品1
│   │   ├── 商品图片
│   │   ├── 商品名称 + 描述
│   │   ├── ¥6999  × 2
│   │   └── 小计：¥13998
│   └── 商品2
│
├── 💰 价格明细
│   ├── 商品金额：¥16997
│   ├── 运费：¥0
│   └── 优惠券：-¥100
│
└── 🔽 底部提交栏
    ├── 实付款：¥16897
    └── [提交订单] 按钮
```

#### 💡 核心功能实现

##### 功能1️⃣：接收订单商品

**两种来源**：
1. **购物车结算**：多个商品，从购物车选中
2. **立即购买**：单个商品，从商品详情页

**代码实现**：
```typescript
interface RouteParams {
  source: 'cart' | 'buyNow',  // 来源标识
  items: CartItem[]            // 商品列表
}

@Entry
@Component
struct OrderConfirm {
  @State orderItems: CartItem[] = []  // 订单商品
  
  aboutToAppear() {
    // 获取路由参数
    const params = router.getParams() as RouteParams
    
    if (params && params.items) {
      this.orderItems = params.items  // 保存商品列表
      
      // 日志输出（开发调试用）
      console.log('订单来源：', params.source)
      console.log('商品数量：', this.orderItems.length)
    }
  }
}
```

**数据流图**：
```
购物车页面                        商品详情页
    ↓                                ↓
 router.pushUrl({              router.pushUrl({
   source: 'cart',               source: 'buyNow',
   items: [商品1, 商品2]         items: [商品1]
 })                            })
    ↓                                ↓
         ┌──────────────────────────┐
         │   OrderConfirm 页面      │
         │ aboutToAppear() 接收参数 │
         └───────────┬──────────────┘
                     ↓
             this.orderItems = params.items
                     ↓
              显示商品清单
```

##### 功能2️⃣：选择收货地址

**数据结构**：
```typescript
export interface AddressInfo {
  id: string,             // 地址ID
  name: string,           // 收货人姓名
  phone: string,          // 电话
  province: string,       // 省份
  city: string,           // 城市
  district: string,       // 区县
  detail: string,         // 详细地址
  isDefault: boolean,     // 是否默认地址
  userId: string          // 用户ID
}
```

**选择流程**：
```
确认订单页
    ↓
显示当前地址（默认地址或上次选择的）
    ↓
用户点击"选择其他地址"
    ↓
AlertDialog.show({  // 弹出地址选择对话框
  title: '选择收货地址',
  content: 地址列表
})
    ↓
用户选择一个地址
    ↓
this.selectedAddress = 选中的地址
    ↓
UI 自动更新显示新地址
```

**代码实现**：
```typescript
@State selectedAddress: AddressInfo | null = null  // 选中的地址
@StorageLink(ADDRESS_LIST) addressList: AddressInfo[] = []  // 地址列表

aboutToAppear() {
  // ... 接收商品数据 ...
  
  // 选择默认地址
  this.selectedAddress = this.getUserAddresses()
    .find(addr => addr.isDefault) || null
}

// 获取当前用户的地址
getUserAddresses(): AddressInfo[] {
  return this.addressList.filter(
    addr => addr.userId === this.currentUser
  )
}

// 选择地址
selectAddress() {
  const addresses = this.getUserAddresses()
  
  if (addresses.length === 0) {
    AlertDialog.show({
      title: '提示',
      message: '您还没有收货地址，请先添加',
      secondaryButton: {
        value: '去添加',
        action: () => {
          router.pushUrl({ url: 'pages/user/AddressManage' })
        }
      }
    })
    return
  }
  
  // 显示地址选择对话框
  // （实际项目中可能跳转到地址列表页）
  AlertDialog.show({
    title: '选择收货地址',
    message: addresses.map((addr, idx) => 
      `${idx + 1}. ${addr.name} ${addr.phone}\n` +
      `   ${addr.province}${addr.city}${addr.district}${addr.detail}`
    ).join('\n\n'),
    confirm: {
      value: '确定',
      action: () => {}
    }
  })
}

// UI 显示地址
if (this.selectedAddress) {
  Column() {
    Row() {
      Text(this.selectedAddress.name)  // 收货人
      Text(this.selectedAddress.phone) // 电话
    }
    Text(  // 完整地址
      `${this.selectedAddress.province}` +
      `${this.selectedAddress.city}` +
      `${this.selectedAddress.district}` +
      `${this.selectedAddress.detail}`
    )
  }
  .onClick(() => this.selectAddress())  // 点击选择地址
} else {
  Text('请选择收货地址')
    .onClick(() => this.selectAddress())
}
```

##### 功能3️⃣：计算订单金额

**计算公式**：
```
商品金额 = Σ(商品价格 × 数量)
运费 = 0（满额免运费）
优惠券 = -100（示例）
实付款 = 商品金额 + 运费 - 优惠券
```

**代码实现**：
```typescript
// 计算商品总额
getProductTotal(): number {
  return this.orderItems.reduce(
    (sum, item) => sum + item.price * item.quantity,
    0
  )
}

// 运费（满99免运费）
getShippingFee(): number {
  return this.getProductTotal() >= 99 ? 0 : 10
}

// 优惠券金额（示例：固定100）
getCouponDiscount(): number {
  return 100
}

// 实付款
getFinalAmount(): number {
  return this.getProductTotal() + 
         this.getShippingFee() - 
         this.getCouponDiscount()
}

// UI 显示
Column() {
  Row() {
    Text('商品金额')
    Text(`¥${this.getProductTotal()}`)
  }
  Row() {
    Text('运费')
    Text(this.getShippingFee() === 0 
      ? '免运费' 
      : `¥${this.getShippingFee()}`)
  }
  Row() {
    Text('优惠券')
    Text(`-¥${this.getCouponDiscount()}`)
      .fontColor('#cf0a2c')
  }
  Divider()  // 分割线
  Row() {
    Text('实付款')
      .fontWeight(600)
    Text(`¥${this.getFinalAmount()}`)
      .fontSize(20)
      .fontColor('#cf0a2c')
  }
}
```

##### 功能4️⃣：提交订单

**完整流程**：
```
用户点击"提交订单"
    ↓
检查收货地址
    ├── 未选择 → 提示"请先选择收货地址"
    └── 已选择 ↓
生成订单号（时间戳 + 随机数）
    ↓
创建订单对象
    ↓
保存到全局订单列表
    ↓
清空购物车中已下单的商品（如果来自购物车）
    ↓
跳转到支付页面
```

**代码实现**：
```typescript
@StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []

// 提交订单
submitOrder() {
  // 步骤1：检查地址
  if (!this.selectedAddress) {
    AlertDialog.show({
      title: '提示',
      message: '请先选择收货地址',
      confirm: { value: '确定', action: () => {} }
    })
    return
  }
  
  // 步骤2：生成订单号
  const orderId = `ORD${Date.now()}${Math.floor(Math.random() * 1000)}`
  // 示例：ORD170123456789123
  
  // 步骤3：创建订单对象
  const newOrder: OrderInfo = {
    orderId: orderId,
    userId: this.currentUser,
    items: this.orderItems,                  // 订单商品
    totalAmount: this.getFinalAmount(),      // 总金额
    shippingAddress: this.selectedAddress,   // 收货地址
    orderStatus: 'pending_payment',          // 订单状态：待付款
    createTime: new Date().toISOString(),    // 创建时间
    paymentTime: '',                         // 支付时间（未支付）
    deliveryTime: '',                        // 发货时间
    receiveTime: ''                          // 收货时间
  }
  
  // 步骤4：保存订单
  this.orderList.push(newOrder)
  
  // 步骤5：清空购物车（如果来自购物车）
  const params = router.getParams() as RouteParams
  if (params.source === 'cart') {
    // 删除已下单的商品
    const itemIds = this.orderItems.map(item => item.id)
    this.cartItems = this.cartItems.filter(
      item => !(item.userId === this.currentUser && 
                itemIds.includes(item.id))
    )
  }
  
  // 步骤6：跳转到支付页
  router.replaceUrl({  // 使用 replaceUrl，返回不会回到确认订单页
    url: 'pages/order/Payment',
    params: { orderId: orderId }
  })
}
```

**关键知识点**：

1. **生成订单号**：
```typescript
const orderId = `ORD${Date.now()}${Math.floor(Math.random() * 1000)}`

// Date.now() 当前时间戳（毫秒）
// 1701234567890

// Math.floor(Math.random() * 1000) 随机数 0-999
// 假设生成 456

// 最终订单号：ORD1701234567890456
```

2. **router.replaceUrl() vs router.pushUrl()**：
```typescript
// pushUrl：保留当前页，可以返回
首页 → 商品详情 → 确认订单 → 支付
                  ↑ 可以返回

// replaceUrl：替换当前页，不能返回
首页 → 商品详情 → 支付
                  ↑ 返回到商品详情（确认订单被替换）
```

3. **过滤数组删除元素**：
```typescript
const itemIds = ['P001', 'P002']

this.cartItems = this.cartItems.filter(
  item => !itemIds.includes(item.id)
)

// 保留 ID 不在 itemIds 中的商品
// 相当于删除 ID 在 itemIds 中的商品
```

#### 🎓 知识点总结

1. **对象默认值处理**：
   ```typescript
   this.selectedAddress = addresses.find(a => a.isDefault) || null
   // 找到默认地址 → 返回地址对象
   // 找不到 → 返回 null
   ```

2. **字符串模板拼接**：
   ```typescript
   `${addr.province}${addr.city}${addr.district}${addr.detail}`
   // 直接拼接多个变量
   ```

3. **数组 map 方法**：
   ```typescript
   this.orderItems.map(item => item.id)
   // 提取每个元素的 id 属性，生成新数组
   // [{ id: 'P001', ... }, { id: 'P002', ... }] 
   // → ['P001', 'P002']
   ```

---

### 页面 6：支付页面（Payment.ets）

#### 📌 功能说明

模拟支付流程，选择支付方式，完成支付。

#### 📱 页面结构

```
支付页面
├── 🔝 导航栏
│   └── 订单支付
│
├── 💰 支付金额
│   └── ¥16897
│
├── 💳 支付方式选择
│   ├── ○ 华为钱包
│   ├── ● 支付宝（选中）
│   └── ○ 微信支付
│
├── ⏰ 倒计时
│   └── 请在 14:59 内完成支付
│
└── 🔽 底部按钮
    └── [确认支付 ¥16897]
```

#### 💡 核心功能实现

##### 功能1️⃣：倒计时（15分钟）

**原理**：使用定时器每秒更新剩余时间。

**代码实现**：
```typescript
@State remainingTime: number = 15 * 60  // 15分钟 = 900秒
private timer: number = -1  // 定时器ID

aboutToAppear() {
  // 启动定时器
  this.timer = setInterval(() => {
    if (this.remainingTime > 0) {
      this.remainingTime--  // 每秒减1
    } else {
      // 倒计时结束
      clearInterval(this.timer)  // 清除定时器
      this.handleTimeout()       // 处理超时
    }
  }, 1000)  // 每1000毫秒（1秒）执行一次
}

aboutToDisappear() {
  // 页面销毁时清除定时器（防止内存泄漏）
  if (this.timer !== -1) {
    clearInterval(this.timer)
  }
}

// 格式化显示时间
formatTime(): string {
  const minutes = Math.floor(this.remainingTime / 60)  // 分钟
  const seconds = this.remainingTime % 60              // 秒
  return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`
  // 示例：14:59
}

// 超时处理
handleTimeout() {
  AlertDialog.show({
    title: '支付超时',
    message: '订单已取消，请重新下单',
    confirm: {
      value: '确定',
      action: () => {
        router.back()  // 返回上一页
      }
    }
  })
}

// UI 显示
Text(`请在 ${this.formatTime()} 内完成支付`)
  .fontSize(14)
  .fontColor('#999')
```

**时间格式化详解**：
```typescript
// 假设 remainingTime = 899 秒

// 计算分钟
const minutes = Math.floor(899 / 60) = 14

// 计算秒
const seconds = 899 % 60 = 59

// padStart(2, '0') 补齐到2位，不足用0填充
minutes.toString().padStart(2, '0')  // '14'
seconds.toString().padStart(2, '0')  // '59'

// 最终：'14:59'
```

**定时器工作流程**：
```
页面加载（aboutToAppear）
    ↓
remainingTime = 900 秒
    ↓
启动定时器（每秒执行）
    ↓
第1秒：remainingTime = 899  → 显示 14:59
第2秒：remainingTime = 898  → 显示 14:58
第3秒：remainingTime = 897  → 显示 14:57
...
第900秒：remainingTime = 0  → 触发 handleTimeout()
    ↓
清除定时器
    ↓
显示超时提示
```

##### 功能2️⃣：选择支付方式

**数据结构**：
```typescript
interface PaymentMethod {
  id: string,
  name: string,
  icon: string
}

@State paymentMethods: PaymentMethod[] = [
  { id: 'huawei', name: '华为钱包', icon: 'ic_huawei_pay' },
  { id: 'alipay', name: '支付宝', icon: 'ic_alipay' },
  { id: 'wechat', name: '微信支付', icon: 'ic_wechat_pay' }
]

@State selectedPaymentId: string = 'alipay'  // 默认选中支付宝
```

**代码实现**：
```typescript
Column() {
  ForEach(this.paymentMethods, (method) => {
    Row() {
      // 支付方式图标
      Image($r(`app.media.${method.icon}`))
        .width(30)
        .height(30)
      
      // 支付方式名称
      Text(method.name)
        .fontSize(16)
        .layoutWeight(1)  // 占据剩余空间
      
      // 单选按钮
      Radio({ value: method.id, group: 'paymentGroup' })
        .checked(this.selectedPaymentId === method.id)
        .onChange((isChecked) => {
          if (isChecked) {
            this.selectedPaymentId = method.id
          }
        })
    }
    .width('100%')
    .padding(15)
    .onClick(() => {
      // 点击整行也能选中
      this.selectedPaymentId = method.id
    })
  })
}
```

**Radio 单选框详解**：
```typescript
Radio({ value: 'alipay', group: 'paymentGroup' })
  .checked(this.selectedPaymentId === 'alipay')
  .onChange((isChecked) => {
    if (isChecked) {
      this.selectedPaymentId = 'alipay'
    }
  })

// value: 单选框的值
// group: 单选组名称（同组内只能选一个）
// checked: 是否选中（布尔值）
// onChange: 选中状态改变时触发
```

##### 功能3️⃣：确认支付

**流程**：
```
用户点击"确认支付"
    ↓
显示支付密码输入框（模拟）
    ↓
用户输入密码
    ↓
验证密码（示例：固定密码123456）
    ├── 密码错误 → 提示重新输入
    └── 密码正确 ↓
更新订单状态为"待发货"
    ↓
显示支付成功提示
    ↓
跳转到"待发货"订单列表
```

**代码实现**：
```typescript
// 确认支付
confirmPayment() {
  // 清除倒计时
  if (this.timer !== -1) {
    clearInterval(this.timer)
  }
  
  // 显示密码输入对话框
  AlertDialog.show({
    title: '请输入支付密码',
    message: '（测试密码：123456）',
    // 注意：实际项目应使用安全的密码输入组件
    confirm: {
      value: '支付',
      action: () => {
        this.processPayment('123456')  // 模拟输入密码
      }
    },
    cancel: () => {
      // 取消支付，重新启动倒计时
      this.startTimer()
    }
  })
}

// 处理支付
processPayment(password: string) {
  // 模拟密码验证
  if (password !== '123456') {
    AlertDialog.show({
      title: '支付失败',
      message: '支付密码错误',
      confirm: { value: '确定', action: () => {} }
    })
    return
  }
  
  // 更新订单状态
  const params = router.getParams() as { orderId: string }
  const orderIndex = this.orderList.findIndex(
    order => order.orderId === params.orderId
  )
  
  if (orderIndex !== -1) {
    // 创建新订单对象（更新状态和支付时间）
    const updatedOrder = {
      ...this.orderList[orderIndex],
      orderStatus: 'pending_delivery',           // 待发货
      paymentTime: new Date().toISOString(),     // 支付时间
      paymentMethod: this.selectedPaymentId      // 支付方式
    }
    this.orderList[orderIndex] = updatedOrder
  }
  
  // 显示成功提示
  AlertDialog.show({
    title: '支付成功',
    message: '您的订单正在处理中',
    confirm: {
      value: '查看订单',
      action: () => {
        // 跳转到待发货订单列表
        router.replaceUrl({
          url: 'pages/order/PendingDelivery'
        })
      }
    }
  })
}
```

**订单状态流转**：
```
pending_payment（待付款）
    ↓ 支付成功
pending_delivery（待发货）
    ↓ 商家发货
pending_receive（待收货）
    ↓ 确认收货
pending_review（待评价）
    ↓ 评价完成
completed（已完成）
```

#### 🎓 知识点总结

1. **定时器**：
   - `setInterval(回调, 间隔)` - 启动定时器
   - `clearInterval(定时器ID)` - 清除定时器
   - 页面销毁时必须清除定时器

2. **生命周期**：
   - `aboutToAppear()` - 页面即将显示
   - `aboutToDisappear()` - 页面即将销毁

3. **字符串方法**：
   - `.toString()` - 转为字符串
   - `.padStart(长度, 填充字符)` - 左侧填充

---

### 页面 7：订单列表（待付款/待发货/待收货/待评价）

#### 📌 功能说明

展示不同状态的订单，支持查看详情、取消订单、确认收货等操作。

#### 📱 页面结构（以待发货为例）

```
待发货订单
├── 🔝 导航栏
│   └── 待发货
│
├── 📋 订单列表
│   ├── 订单1
│   │   ├── 订单号：ORD170123456789
│   │   ├── 创建时间：2025-12-01 10:30
│   │   ├── 📦 商品列表
│   │   │   ├── 商品1（图片 + 名称 + 价格×数量）
│   │   │   └── 商品2
│   │   ├── 💰 合计：¥16897
│   │   └── 🔽 操作按钮
│   │       ├── [查看详情]
│   │       └── [联系客服]
│   └── 订单2
│
└── 💬 空状态
    └── "暂无待发货订单"（列表为空时显示）
```

#### 💡 核心功能实现

##### 功能1️⃣：过滤订单状态

**不同页面的过滤条件**：
- **待付款**：`orderStatus === 'pending_payment'`
- **待发货**：`orderStatus === 'pending_delivery'`
- **待收货**：`orderStatus === 'pending_receive'`
- **待评价**：`orderStatus === 'pending_review'`

**代码实现（以待发货为例）**：
```typescript
@Entry
@Component
struct PendingDelivery {
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @StorageLink(CURRENT_USER) currentUser: string = ''
  
  // 获取待发货订单
  getPendingDeliveryOrders(): OrderInfo[] {
    return this.orderList.filter(
      order => order.userId === this.currentUser &&     // 当前用户
               order.orderStatus === 'pending_delivery' // 待发货状态
    )
  }
  
  build() {
    Column() {
      // 判断是否有订单
      if (this.getPendingDeliveryOrders().length === 0) {
        // 空状态
        Column() {
          Image($r('app.media.ic_empty_order'))
            .width(100)
            .height(100)
          Text('暂无待发货订单')
            .fontSize(14)
            .fontColor('#999')
            .margin({ top: 10 })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
      } else {
        // 订单列表
        List() {
          ForEach(this.getPendingDeliveryOrders(), (order) => {
            ListItem() {
              this.OrderCard(order)  // 订单卡片
            }
          })
        }
      }
    }
  }
}
```

##### 功能2️⃣：订单卡片组件

**UI 结构**：
```
订单卡片
├── 订单头部
│   ├── 订单号：ORD170123456789
│   └── 状态标签：待发货
├── 商品列表
│   ├── 商品1 [图片] [名称] [¥6999×2]
│   └── 商品2 [图片] [名称] [¥2999×1]
├── 订单金额
│   └── 合计：¥16897
└── 操作按钮
    ├── [查看详情]
    └── [联系客服]
```

**代码实现**：
```typescript
@Builder
OrderCard(order: OrderInfo) {
  Column() {
    // ===== 订单头部 =====
    Row() {
      Text(`订单号：${order.orderId}`)
        .fontSize(12)
        .fontColor('#666')
      Blank()  // 占据剩余空间
      Text(this.getStatusText(order.orderStatus))
        .fontSize(12)
        .fontColor('#cf0a2c')
    }
    .width('100%')
    .padding(10)
    
    Divider()  // 分割线
    
    // ===== 商品列表 =====
    Column() {
      ForEach(order.items, (item) => {
        Row() {
          // 商品图片
          Image(item.imageUrl.startsWith('http')
            ? item.imageUrl
            : $r(`app.media.${item.imageUrl}`))
            .width(60)
            .height(60)
            .borderRadius(4)
          
          // 商品信息
          Column() {
            Text(item.title)
              .fontSize(14)
              .maxLines(1)  // 最多1行
              .textOverflow({ overflow: TextOverflow.Ellipsis })  // 超出显示...
            Text(item.desc)
              .fontSize(12)
              .fontColor('#999')
              .maxLines(1)
          }
          .alignItems(HorizontalAlign.Start)
          .margin({ left: 10 })
          .layoutWeight(1)
          
          // 价格×数量
          Text(`¥${item.price} × ${item.quantity}`)
            .fontSize(14)
            .fontColor('#666')
        }
        .width('100%')
        .padding({ top: 5, bottom: 5 })
      })
    }
    .padding(10)
    
    Divider()
    
    // ===== 订单金额 =====
    Row() {
      Blank()
      Text('合计：')
        .fontSize(14)
      Text(`¥${order.totalAmount}`)
        .fontSize(16)
        .fontColor('#cf0a2c')
        .fontWeight(600)
    }
    .width('100%')
    .padding(10)
    
    // ===== 操作按钮 =====
    Row() {
      Button('查看详情')
        .fontSize(14)
        .backgroundColor('#f5f5f5')
        .fontColor('#333')
        .onClick(() => {
          this.viewOrderDetail(order.orderId)
        })
      
      Button('联系客服')
        .fontSize(14)
        .backgroundColor('#f5f5f5')
        .fontColor('#333')
        .margin({ left: 10 })
        .onClick(() => {
          this.contactService()
        })
    }
    .width('100%')
    .padding(10)
    .justifyContent(FlexAlign.End)
  }
  .width('100%')
  .backgroundColor(Color.White)
  .borderRadius(8)
  .margin({ top: 10, left: 10, right: 10 })
}

// 获取状态文本
getStatusText(status: string): string {
  const statusMap = {
    'pending_payment': '待付款',
    'pending_delivery': '待发货',
    'pending_receive': '待收货',
    'pending_review': '待评价',
    'completed': '已完成'
  }
  return statusMap[status] || '未知状态'
}
```

##### 功能3️⃣：订单操作（待收货特有）

**确认收货流程**：
```
用户点击"确认收货"
    ↓
显示确认对话框
"确定已收到商品吗？"
    ├── 取消 → 关闭对话框
    └── 确认 ↓
更新订单状态为"待评价"
    ↓
显示成功提示
    ↓
刷新订单列表（移除该订单）
```

**代码实现（PendingReceive.ets）**：
```typescript
// 确认收货
confirmReceive(orderId: string) {
  AlertDialog.show({
    title: '确认收货',
    message: '确定已收到商品吗？',
    primaryButton: {
      value: '取消',
      action: () => {}
    },
    secondaryButton: {
      value: '确认收货',
      action: () => {
        // 查找订单
        const orderIndex = this.orderList.findIndex(
          order => order.orderId === orderId
        )
        
        if (orderIndex !== -1) {
          // 更新订单状态
          const updatedOrder = {
            ...this.orderList[orderIndex],
            orderStatus: 'pending_review',         // 待评价
            receiveTime: new Date().toISOString()  // 收货时间
          }
          this.orderList[orderIndex] = updatedOrder
          
          // 成功提示
          AlertDialog.show({
            title: '确认成功',
            message: '感谢您的购买，期待您的评价',
            confirm: {
              value: '去评价',
              action: () => {
                router.pushUrl({
                  url: 'pages/order/ReviewOrder',
                  params: { orderId: orderId }
                })
              }
            }
          })
        }
      }
    }
  })
}

// 操作按钮（待收货页面）
Row() {
  Button('查看物流')
    .onClick(() => {
      this.viewLogistics(order.orderId)
    })
  
  Button('确认收货')
    .backgroundColor('#cf0a2c')
    .fontColor(Color.White)
    .margin({ left: 10 })
    .onClick(() => {
      this.confirmReceive(order.orderId)
    })
}
```

#### 🎓 知识点总结

1. **空状态处理**：
   ```typescript
   if (list.length === 0) {
     // 显示空状态提示
   } else {
     // 显示列表
   }
   ```

2. **文本溢出**：
   ```typescript
   Text('很长的文本...')
     .maxLines(1)  // 最多显示1行
     .textOverflow({ overflow: TextOverflow.Ellipsis })  // 超出显示...
   ```

3. **对象映射**：
   ```typescript
   const statusMap = {
     'pending_payment': '待付款',
     'pending_delivery': '待发货'
   }
   const text = statusMap[status]  // 根据key获取value
   ```

---

### 页面 8：用户登录（Login.ets）

#### 📌 功能说明

用户登录，保存登录状态。

#### 📱 页面结构

```
登录页面
├── 🔝 Logo
│   └── 华为 Logo
│
├── 📱 手机号输入
│   └── [ 请输入手机号 ]
│
├── 🔐 密码输入
│   └── [ 请输入密码 ]
│
├── 💳 登录按钮
│   └── [登录]
│
└── 📝 提示
    └── 测试账号：138****8888
        密码：123456
```

#### 💡 核心功能实现

**登录流程**：
```
用户输入手机号和密码
    ↓
点击"登录"按钮
    ↓
验证手机号格式（11位数字）
    ├── 格式错误 → 提示"请输入正确的手机号"
    └── 格式正确 ↓
验证密码（示例：固定密码123456）
    ├── 密码错误 → 提示"密码错误"
    └── 密码正确 ↓
保存登录状态到全局变量
    ↓
显示登录成功提示
    ↓
返回上一页或跳转到首页
```

**代码实现**：
```typescript
@Entry
@Component
struct Login {
  @State phone: string = ''      // 手机号
  @State password: string = ''   // 密码
  @StorageLink(CURRENT_USER) currentUser: string = ''  // 全局登录状态
  
  build() {
    Column() {
      // Logo
      Image($r('app.media.ic_huawei_logo'))
        .width(80)
        .height(80)
        .margin({ top: 60, bottom: 40 })
      
      // 手机号输入
      TextInput({ placeholder: '请输入手机号' })
        .type(InputType.Number)  // 数字键盘
        .maxLength(11)           // 最多11位
        .onChange((value) => {
          this.phone = value
        })
        .margin({ bottom: 15 })
      
      // 密码输入
      TextInput({ placeholder: '请输入密码' })
        .type(InputType.Password)  // 密码类型（显示为****）
        .onChange((value) => {
          this.password = value
        })
        .margin({ bottom: 30 })
      
      // 登录按钮
      Button('登录')
        .width('100%')
        .height(44)
        .backgroundColor('#cf0a2c')
        .onClick(() => {
          this.login()
        })
      
      // 提示信息
      Text('测试账号：138****8888\n密码：123456')
        .fontSize(12)
        .fontColor('#999')
        .textAlign(TextAlign.Center)
        .margin({ top: 20 })
    }
    .padding(20)
    .width('100%')
    .height('100%')
  }
  
  // 登录方法
  login() {
    // 步骤1：验证手机号
    if (!this.validatePhone(this.phone)) {
      AlertDialog.show({
        title: '提示',
        message: '请输入正确的手机号',
        confirm: { value: '确定', action: () => {} }
      })
      return
    }
    
    // 步骤2：验证密码（模拟，实际应调用后端API）
    if (this.password !== '123456') {
      AlertDialog.show({
        title: '提示',
        message: '密码错误',
        confirm: { value: '确定', action: () => {} }
      })
      return
    }
    
    // 步骤3：保存登录状态
    this.currentUser = this.phone  // 全局状态，所有页面同步
    
    // 步骤4：跳转
    AlertDialog.show({
      title: '登录成功',
      message: `欢迎您，${this.maskPhone(this.phone)}`,
      confirm: {
        value: '确定',
        action: () => {
          router.back()  // 返回上一页
        }
      }
    })
  }
  
  // 验证手机号格式
  validatePhone(phone: string): boolean {
    // 正则表达式：1开头，第二位3-9，后面9位数字
    const regex = /^1[3-9]\d{9}$/
    return regex.test(phone)
  }
  
  // 手机号脱敏（中间4位显示****）
  maskPhone(phone: string): string {
    if (phone.length !== 11) return phone
    return phone.substring(0, 3) + '****' + phone.substring(7)
    // 13812345678 → 138****5678
  }
}
```

**TextInput 详解**：
```typescript
TextInput({ placeholder: '请输入手机号' })
  .type(InputType.Number)     // 输入类型
  .maxLength(11)              // 最大长度
  .onChange((value) => {      // 输入变化事件
    this.phone = value        // 保存到状态变量
  })

// InputType 类型：
// - Normal：普通文本
// - Number：数字键盘
// - Password：密码（显示****）
// - Email：邮箱键盘（有@符号）
```

**正则表达式详解**：
```typescript
const regex = /^1[3-9]\d{9}$/

// 分解说明：
// ^        开头
// 1        第1位必须是1
// [3-9]    第2位是3-9中的任意一个
// \d{9}    后面9位数字（\d表示数字，{9}表示重复9次）
// $        结尾

// 测试：
regex.test('13812345678')  // true  ✅ 符合格式
regex.test('12812345678')  // false ❌ 第2位是2
regex.test('138123456')    // false ❌ 只有9位
```

#### 🎓 知识点总结

1. **TextInput 组件**：
   - `type` - 输入类型（数字/密码/邮箱等）
   - `maxLength` - 最大长度
   - `onChange` - 输入变化监听

2. **正则表达式**：
   - `/^...$/` - 匹配整个字符串
   - `\d` - 匹配数字
   - `[3-9]` - 匹配3到9中的任意字符
   - `.test(str)` - 测试字符串是否匹配

3. **字符串截取**：
   - `.substring(start, end)` - 截取子字符串
   - 例：`'13812345678'.substring(0, 3)` → `'138'`

---

### 页面 9：个人中心（UserCenter.ets）

#### 📌 功能说明

显示用户信息，提供订单管理、地址管理等入口。

#### 📱 页面结构

```
个人中心
├── 👤 用户信息区
│   ├── 头像
│   ├── 138****8888
│   └── [编辑资料]
│
├── 📦 我的订单
│   ├── 全部订单 >
│   ├── 待付款 >
│   ├── 待发货 >
│   ├── 待收货 >
│   └── 待评价 >
│
├── 🛠️ 常用功能
│   ├── 📍 收货地址管理
│   ├── 🎫 优惠券
│   ├── ❤️ 我的收藏
│   └── ⚙️ 设置
│
└── 🚪 退出登录
```

#### 💡 核心功能实现

**订单统计**：
```typescript
@StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
@StorageLink(CURRENT_USER) currentUser: string = ''

// 获取各状态订单数量
getOrderCount(status: string): number {
  return this.orderList.filter(
    order => order.userId === this.currentUser &&
             order.orderStatus === status
  ).length
}

// UI 显示
Row() {
  Column() {
    Text(this.getOrderCount('pending_payment').toString())
      .fontSize(16)
      .fontColor('#cf0a2c')
    Text('待付款')
      .fontSize(12)
  }
  .onClick(() => {
    router.pushUrl({ url: 'pages/order/PendingPayment' })
  })
  
  Column() {
    Text(this.getOrderCount('pending_delivery').toString())
    Text('待发货')
  }
  .onClick(() => {
    router.pushUrl({ url: 'pages/order/PendingDelivery' })
  })
  
  // ... 其他状态
}
```

**退出登录**：
```typescript
logout() {
  AlertDialog.show({
    title: '提示',
    message: '确定要退出登录吗？',
    primaryButton: {
      value: '取消',
      action: () => {}
    },
    secondaryButton: {
      value: '退出',
      action: () => {
        // 清空登录状态
        this.currentUser = ''
        
        // 跳转到登录页
        router.pushUrl({ url: 'pages/login/Login' })
      }
    }
  })
}
```

---

## 📊 数据管理机制

### 全局状态管理

**所有全局变量（在 constant.ets 中定义）**：

```typescript
// 用户登录状态
export const CURRENT_USER = 'currentUser'

// 购物车数据
export const CART_ITEMS = 'cartItems'

// 订单列表
export const ORDER_LIST = 'orderList'

// 收货地址列表
export const ADDRESS_LIST = 'addressList'
```

**使用方式**：
```typescript
// 在任何页面中使用
@StorageLink(CURRENT_USER) currentUser: string = ''

// 修改数据（所有页面自动同步）
this.currentUser = '13812345678'
```

### 商品数据（productData.ets）

**100款商品分类**：
- 手机类：20款（Mate系列、P系列、nova系列等）
- 电脑类：15款（MateBook系列）
- 穿戴类：15款（Watch、Band等）
- 音响类：10款（Sound、FreeBuds等）
- 平板类：10款（MatePad系列）
- 智能家居：10款
- 出行类：10款
- 运动类：5款
- 配件类：5款

**数据结构**：
```typescript
export interface ProductInfo {
  id: string,             // 'P001'
  name: string,           // 'Mate 60 Pro'
  description: string,    // '卫星通信|鸿蒙4.0'
  price: number,          // 6999
  imageUrl: string,       // 'product_phone_mate60pro'
  category: string,       // 'phone'
  stock: number,          // 100
  brand: string,          // '华为'
  sales: number           // 5280
}
```

---

## ❓ 常见问题解答

### Q1：@State 和 @StorageLink 有什么区别？

**@State**（本地状态）：
- ✅ 只在当前页面使用
- ✅ 页面关闭后数据丢失
- ✅ 适合：临时数据、UI状态

**@StorageLink**（全局状态）：
- ✅ 所有页面共享同一份数据
- ✅ 应用关闭前数据一直存在
- ✅ 适合：用户信息、购物车、订单列表

### Q2：为什么图片要用 `$r('app.media.xxx')` 引用？

**本地资源必须使用 `$r()` 引用**：
```typescript
// ✅ 正确
Image($r('app.media.product_phone_mate60pro'))

// ❌ 错误（无法找到资源）
Image('product_phone_mate60pro')

// ✅ 网络图片可以直接用URL
Image('http://example.com/pic.jpg')
```

### Q3：router.pushUrl() 和 router.replaceUrl() 的区别？

```typescript
// pushUrl：保留当前页，可以返回
router.pushUrl({ url: 'pages/ProductDetail' })
// 返回键：ProductDetail → 上一页

// replaceUrl：替换当前页，不能返回
router.replaceUrl({ url: 'pages/ProductDetail' })
// 返回键：ProductDetail → 上上一页
```

### Q4：如何传递数据到下一个页面？

**传递数据**：
```typescript
router.pushUrl({
  url: 'pages/ProductDetail',
  params: {  // 参数对象
    productId: 'P001',
    from: 'home'
  }
})
```

**接收数据**：
```typescript
aboutToAppear() {
  const params = router.getParams()
  const productId = params.productId  // 'P001'
  const from = params.from            // 'home'
}
```

### Q5：为什么要用扩展运算符 `...` 更新数组元素？

**HarmonyOS 的状态更新机制**：只有创建新对象才会触发 UI 更新。

```typescript
// ❌ 错误：直接修改属性，UI可能不更新
this.cartItems[0].quantity = 5

// ✅ 正确：创建新对象替换
const newItem = { ...this.cartItems[0], quantity: 5 }
this.cartItems[0] = newItem
```

### Q6：如何调试代码？

**使用 console.log() 输出日志**：
```typescript
console.log('商品ID：', productId)
console.log('购物车数量：', this.cartItems.length)
```

**在 DevEco Studio 中查看日志**：
- 底部 → Log 标签页
- 筛选 "console" 查看输出

---

## 🎉 总结

### 你已经学到了什么？

#### 1. HarmonyOS 核心概念
- ✅ ArkTS 语言（TypeScript 超集）
- ✅ 装饰器（@Entry、@Component、@State、@StorageLink）
- ✅ 组件化开发（Column、Row、List、Grid 等）
- ✅ 路由导航（router.pushUrl、router.back）
- ✅ 状态管理（本地状态、全局状态）

#### 2. 常用组件
- ✅ 布局：Column、Row、Stack
- ✅ 列表：List、Grid、Swiper
- ✅ 展示：Text、Image、Button
- ✅ 输入：TextInput、Radio、Checkbox
- ✅ 导航：Tabs、Navigation

#### 3. 编程技巧
- ✅ 数组方法：filter、map、reduce、find、forEach
- ✅ 对象操作：扩展运算符 `...`
- ✅ 条件渲染：if-else、三元运算符
- ✅ 循环渲染：ForEach
- ✅ 事件处理：onClick、onChange

#### 4. 实战功能
- ✅ 商品浏览与搜索
- ✅ 购物车管理（增删改查）
- ✅ 订单流程（下单→支付→收货→评价）
- ✅ 用户登录与状态管理
- ✅ 地址管理

### 下一步学习建议

1. **实践项目**：
   - 修改现有功能（如改变商品价格、添加新分类）
   - 添加新功能（如商品搜索、订单筛选）

2. **深入学习**：
   - [HarmonyOS 官方文档](https://developer.harmonyos.com/)
   - [ArkTS 语法详解](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/arkts-get-started-0000001504769321-V3)
   - [组件参考手册](https://developer.harmonyos.com/cn/docs/documentation/doc-references-V3/ts-components-summary-0000001478181369-V3)

3. **进阶主题**：
   - 网络请求（HTTP API 调用）
   - 数据持久化（Preferences、关系型数据库）
   - 动画效果（属性动画、转场动画）
   - 性能优化（懒加载、虚拟滚动）

---

## 📞 联系与支持

如果您在学习过程中遇到问题：
1. 查看本文档的常见问题解答部分
2. 查阅 HarmonyOS 官方文档
3. 在开发者社区提问

---

**祝您学习愉快，早日成为 HarmonyOS 开发高手！** 🚀
