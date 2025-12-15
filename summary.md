# 🛍️ 华为商城HarmonyOS项目 - 完整功能详解（代码小白版）

> **本文档专为代码小白编写**  
> **阅读时间**：约60分钟  
> **最后更新**：2025-11-28

---

## 📚 目录

[点击查看完整目录](#)

本文档分为3大部分：
1. **基础知识篇** - 什么是HarmonyOS、ArkTS、装饰器
2. **功能模块篇** - 每个页面的详细功能说明
3. **数据流转篇** - 数据如何在页面间传递

---

## 第一部分：基础知识篇

### 1.1 什么是HarmonyOS（鸿蒙系统）？

HarmonyOS是华为开发的操作系统，类似于Android和iOS。

**特点**：
- 🚀 万物互联（手机、手表、电视、汽车都能用）
- 🎨 流畅的UI动画
- 🔒 更安全的系统架构

### 1.2 什么是ArkTS？

ArkTS是HarmonyOS的开发语言，它是TypeScript的超集。

**简单理解**：
```
JavaScript → 网页开发语言
TypeScript → JavaScript + 类型检查
ArkTS → TypeScript + HarmonyOS专属功能
```

**代码对比**：

```typescript
// JavaScript（传统方式）
var name = "张三"  // 变量可以随意改类型
name = 123  // ✅ 可以

// TypeScript（加了类型）
let name: string = "张三"  // 声明name是字符串类型
name = 123  // ❌ 错误！类型不匹配

// ArkTS（HarmonyOS专用）
@State name: string = "张三"  // 带装饰器的状态变量
// name变化时，UI会自动更新
```

### 1.3 核心概念：装饰器

#### 什么是装饰器？

装饰器就像"标签贴纸"，告诉系统"这段代码有特殊用途"。

**常用装饰器**：

| 装饰器 | 作用 | 通俗解释 |
|--------|------|----------|
| `@Entry` | 标记页面入口 | 这是一扇"门"，用户可以直接打开 |
| `@Component` | 标记组件 | 这是一块"积木"，可以复用 |
| `@State` | 状态变量 | 这个变量会"自动刷新"UI |
| `@StorageLink` | 全局共享数据 | 这是"公共仓库"，所有页面都能访问 |
| `@Builder` | UI构建器 | 这是"模板"，可以重复使用 |

**代码示例**：

```typescript
@Entry  // 标记：这是一个页面
@Component  // 标记：这是一个组件
struct MyPage {
  @State count: number = 0  // 标记：这是会变化的数据
  
  build() {
    Column() {
      Text(`点击了 ${this.count} 次`)
      
      Button('点击我')
        .onClick(() => {
          this.count++  // count变化，Text会自动更新
        })
    }
  }
}
```

**运行效果**：
```
初始显示：点击了 0 次
点击按钮后：点击了 1 次
再点击：点击了 2 次
...UI自动更新
```

### 1.4 核心概念：组件

#### 什么是组件？

组件就是UI的"积木块"，可以自由组合。

**常用组件表**：

| 组件 | 作用 | 类比 | 代码示例 |
|------|------|------|----------|
| `Column` | 垂直布局 | 垂直的书架 | `Column() { ... }` |
| `Row` | 水平布局 | 水平的桌子 | `Row() { ... }` |
| `Text` | 文字 | 标签 | `Text('你好')` |
| `Image` | 图片 | 相框 | `Image('pic.png')` |
| `Button` | 按钮 | 按钮 | `Button('点击')` |
| `List` | 列表 | 滚动清单 | `List() { ... }` |
| `Grid` | 网格 | 九宫格 | `Grid() { ... }` |
| `Swiper` | 轮播图 | 相册 | `Swiper() { ... }` |

**组件嵌套示例**：

```typescript
Column() {  // 大积木（垂直容器）
  Text('标题')  // 小积木1
  Row() {  // 小积木2（水平容器）
    Image('icon.png')  // 更小的积木
    Text('副标题')  // 更小的积木
  }
  Button('按钮')  // 小积木3
}
```

**视觉效果**：
```
┌─────────────┐
│   标题      │  ← Text
├─────────────┤
│ [图] 副标题 │  ← Row (Image + Text)
├─────────────┤
│  [ 按钮 ]   │  ← Button
└─────────────┘
```

### 1.5 核心概念：状态管理

#### 什么是状态？

状态就是"会变化的数据"。当状态变化时，UI会自动刷新。

**状态类型**：

```typescript
// 1. 本地状态（只在当前页面使用）
@State username: string = ''

// 2. 全局状态（所有页面共享）
@StorageLink(CURRENT_USER) currentUser: string = ''
```

**工作原理图**：

```
用户输入文字
    ↓
@State username 改变
    ↓
系统检测到状态变化
    ↓
自动重新渲染UI
    ↓
屏幕显示新内容
```

**代码示例**：

```typescript
@Entry
@Component
struct LoginPage {
  @State username: string = ''  // 状态：用户名
  
  build() {
    Column() {
      // 输入框
      TextInput({ text: this.username })
        .onChange((value) => {
          this.username = value  // 输入时更新状态
        })
      
      // 显示文字（自动同步）
      Text(`你好，${this.username}`)
    }
  }
}
```

**运行效果**：
```
输入框输入："张"
显示：你好，张

继续输入："三"
显示：你好，张三  ← 自动更新
```

---

## 第二部分：功能模块详解

### 模块1：底部导航（Index.ets）

#### 1.1 功能说明

这是APP的"骨架"，实现5个Tab页面的切换。

**5个Tab**：
1. 首页 - 商品推荐
2. 分类 - 商品分类
3. 发现 - 新品活动
4. 购物车 - 购物车管理
5. 我的 - 个人中心

#### 1.2 工作流程

```
APP启动
    ↓
显示Index页面（默认首页 Tab）
    ↓
用户点击"分类"Tab
    ↓
currentIndex 从 0 变成 1
    ↓
系统检测到状态变化
    ↓
自动切换到分类页面
```

#### 1.3 核心代码详解

**步骤1：定义菜单数据**

```typescript
@State menus: MenuItemType[] = [
  { icon: 'ic_public_home_filled', text: '首页' },     // 索引0
  { icon: 'ic_public_view_grid', text: '分类' },       // 索引1
  { icon: 'ic_public_timer', text: '发现' },           // 索引2
  { icon: 'ic_public_appstore', text: '购物车' },      // 索引3
  { icon: 'ic_public_contacts', text: '我的' },        // 索引4
]
```

**解释**：
- `menus`是一个数组，包含5个菜单项
- 每个菜单项有`icon`（图标）和`text`（文字）
- 数组索引从0开始

**步骤2：记录当前Tab**

```typescript
@State currentIndex: number = 0  // 当前选中的Tab索引，默认0（首页）
```

**解释**：
- `currentIndex`记录当前显示哪个Tab
- 初始值是0，表示默认显示首页

**步骤3：构建Tab栏**

```typescript
Tabs({ index: this.currentIndex }) {  // Tabs组件，index指定当前显示的Tab
  ForEach(this.menus, (item, index) => {  // 循环创建5个Tab
    TabContent() {  // Tab内容容器
      this.TabEachBuilder(index)  // 根据索引显示对应页面
    }
    .tabBar(this.TabBarBuilder(item, index))  // 底部Tab按钮
  })
}
.onChange((index) => {  // Tab切换事件
  this.currentIndex = index  // 更新当前索引
})
```

**解释**：
- `Tabs`是标签页组件
- `ForEach`循环5次，创建5个Tab
- `onChange`监听Tab切换，更新`currentIndex`

**步骤4：显示对应页面**

```typescript
@Builder
TabEachBuilder(index: number) {
  if (index === 0) {
    Home()  // 首页组件
  } else if (index === 1) {
    Classify()  // 分类组件
  } else if (index === 2) {
    Activity()  // 发现组件
  } else if (index === 3) {
    ShoppingCart()  // 购物车组件
  } else {
    UserCenter()  // 个人中心组件
  }
}
```

**解释**：
- `@Builder`是UI构建器
- 根据`index`值，显示不同的页面组件
- `index=0`显示首页，`index=1`显示分类，以此类推

**步骤5：构建Tab按钮**

```typescript
@Builder
TabBarBuilder(item: MenuItemType, index: number) {
  Column() {
    // 图标
    Image($r(`app.media.${item.icon}`))
      .width(25)
      .fillColor(index === this.currentIndex ? '#ca141d' : '#808182')
    
    // 文字
    Text(item.text)
      .fontSize(12)
      .fontColor(index === this.currentIndex ? '#ca141d' : '#808182')
  }
}
```

**解释**：
- 显示图标和文字
- 如果是当前Tab（`index === this.currentIndex`），显示红色
- 否则显示灰色

**完整流程图**：

```
用户操作               系统状态                UI显示
   ↓                    ↓                      ↓
打开APP            currentIndex = 0        显示首页（红色）
   ↓                                        其他Tab（灰色）
点击"分类"         currentIndex = 1        显示分类页（红色）
   ↓                    ↓                   首页Tab（灰色）
系统检测状态变化   触发onChange事件        重新渲染UI
```

---

### 模块2：首页（Home.ets）

#### 2.1 页面结构

```
首页
├── 🔝 顶部导航栏
│   ├── Logo
│   ├── 🔍 搜索框
│   └── 📷 扫一扫 / 📧 消息
├── 📸 轮播图（Banner）
├── 🔲 分类入口（3×3网格）
├── 🎁 专区推荐
│   ├── 🆕 新品首发
│   ├── 🏠 华为智选
│   └── 🔥 热销爆款
└── ⭐ 好物精选（商品列表）
```

#### 2.2 功能1：轮播图

**是什么？**
- 自动滑动的图片展示
- 类似淘宝首页的广告图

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
    Image(banner.imageUrl)
      .width('100%')
      .height(200)
  })
}
.autoPlay(true)      // 自动播放
.interval(3000)      // 每3秒切换
.indicator(true)     // 显示圆点指示器
```

**工作流程**：

```
0秒：显示第1张图 ●○○
    ↓
3秒：自动切换到第2张 ○●○
    ↓
6秒：自动切换到第3张 ○○●
    ↓
9秒：循环回第1张 ●○○
```

**关键属性说明**：
- `autoPlay(true)` - 自动播放
- `interval(3000)` - 间隔3000毫秒（3秒）
- `indicator(true)` - 显示底部圆点

#### 2.3 功能2：分类入口（3×3网格）

**是什么？**
- 9个分类图标
- 点击跳转到对应分类页面

**代码实现**：

```typescript
// 分类数据
const classifyData = [
  { id: 1, name: '手机', icon: 'icon_phone' },
  { id: 2, name: '电脑', icon: 'icon_computer' },
  { id: 3, name: '穿戴', icon: 'icon_watch' },
  // ... 共9个
]

// UI代码
Grid() {
  ForEach(classifyData, (item) => {
    GridItem() {
      Column() {
        Image($r(`app.media.${item.icon}`))
          .width(40)
          .height(40)
        Text(item.name)
          .fontSize(12)
      }
      .onClick(() => {
        // 跳转到分类页面
        router.pushUrl({
          url: 'pages/category/CategoryPage',
          params: { category: item.name }  // 传递分类名称
        })
      })
    }
  })
}
.columnsTemplate('1fr 1fr 1fr')  // 3列
.rowsTemplate('1fr 1fr 1fr')     // 3行
```

**网格布局解析**：

```
columnsTemplate('1fr 1fr 1fr')
说明：把宽度平均分成3份，每份占1fr

rowsTemplate('1fr 1fr 1fr')
说明：把高度平均分成3份，每份占1fr

视觉效果：
┌─────┬─────┬─────┐
│手机 │电脑 │穿戴 │  第1行
├─────┼─────┼─────┤
│耳机 │平板 │音响 │  第2行
├─────┼─────┼─────┤
│智慧 │车品 │运动 │  第3行
└─────┴─────┴─────┘
  第1列 第2列 第3列
```

**点击跳转流程**：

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
显示手机分类商品列表
```

#### 2.4 功能3：好物精选（商品列表）

**是什么？**
- 随机显示20款商品
- 可以点击查看详情

**数据来源**：

```typescript
// productData.ets 文件中定义了100款商品
export const PRODUCT_LIST: ProductInfo[] = [
  {
    id: 'P001',
    name: 'Mate 60 Pro',
    description: '卫星通信|鸿蒙4.0|超光变镜头',
    price: 6999,
    imageUrl: 'product_phone_mate60pro',
    category: 'phone',
    stock: 100,
    brand: '华为',
    sales: 5280
  },
  // ... 共100款商品
]
```

**代码实现**：

```typescript
@State productList: ProductInfo[] = []  // 商品列表

aboutToAppear() {
  // 页面加载时，获取随机商品
  this.productList = getRandomProducts(20)
}

build() {
  List() {
    ForEach(this.productList, (product) => {
      ListItem() {
        // 商品卡片
        Row() {
          Image($r(`app.media.${product.imageUrl}`))
            .width(100)
            .height(100)
          
          Column() {
            Text(product.name)
            Text(product.description)
            Text(`¥${product.price}`)
          }
        }
        .onClick(() => {
          // 跳转到商品详情
          router.pushUrl({
            url: 'pages/product/ProductDetail',
            params: { productId: product.id }
          })
        })
      }
    })
  }
}
```

**getRandomProducts() 函数解析**：

```typescript
export function getRandomProducts(count: number = 20): ProductInfo[] {
  // 创建商品列表的副本
  const shuffled = [...PRODUCT_LIST]
  
  // 洗牌算法（随机打乱）
  for (let i = shuffled.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [shuffled[i], shuffled[j]] = [shuffled[j], shuffled[i]]
  }
  
  // 返回前count个商品
  return shuffled.slice(0, count)
}
```

**洗牌算法步骤说明**：

```
原数组：[A, B, C, D, E]

第1次：随机选1个与末尾E交换
      [A, B, C, E, D]  （假设选中D）

第2次：随机选1个与E交换
      [A, E, C, B, D]  （假设选中B）

第3次：随机选1个与C交换
      [A, E, A, B, D]  （假设选中A）
      
...

最终：[E, C, A, D, B]  （完全随机）

取前20个：[E, C, A, D, B...]
```

---

### 模块3：商品详情（ProductDetail.ets）

#### 3.1 页面结构

```
商品详情页
├── 🔝 顶部导航栏
│   ├── ← 返回按钮
│   └── 分享按钮
├── 📸 商品轮播图（3张）
├── 💰 价格信息
│   ├── 预估到手价
│   └── 官方价格
├── 📝 商品标题
│   ├── 商品名称
│   └── 商品描述
├── 📊 销量显示
├── 📋 商品详情
│   ├── 规格参数
│   ├── 包装清单
│   └── 产品亮点
└── 🔽 底部操作栏
    ├── 🛒 加入购物车
    └── 💳 立即购买
```

#### 3.2 核心流程：接收商品ID并加载数据

**流程图**：

```
首页点击商品卡片
    ↓
router.pushUrl({
  url: 'ProductDetail',
  params: { productId: 'P001' }
})
    ↓
ProductDetail 页面打开
    ↓
aboutToAppear() 执行
    ↓
获取路由参数
const params = router.getParams()
const productId = params.productId
    ↓
根据ID查找商品数据
const product = PRODUCT_LIST.find(p => p.id === productId)
    ↓
保存商品信息
this.productInfo = product
    ↓
生成轮播图
this.imageSwiper = [
  { ImageUrl: product.imageUrl },
  { ImageUrl: product.imageUrl },
  { ImageUrl: product.imageUrl }
]
    ↓
显示商品详情
```

**代码实现**：

```typescript
// 路由参数接口
interface RouteParams {
  productId: string
}

@Entry
@Component
struct ProductDetail {
  @State productInfo: ProductInfo | null = null  // 商品信息
  @State imageSwiper: imageSwiperType[] = []     // 轮播图数据
  
  aboutToAppear() {
    // 1. 获取路由参数
    const params = router.getParams() as RouteParams
    
    if (params && params.productId) {
      // 2. 根据ID查找商品
      const product = PRODUCT_LIST.find(p => p.id === params.productId)
      
      if (product) {
        // 3. 保存商品信息
        this.productInfo = product
        
        // 4. 生成轮播图（使用商品图片重复3次）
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
        // 加载中...
        Text('加载中...')
      } else {
        // 显示商品详情
        Column() {
          // 轮播图
          ImageSwiperPreview({ imageSwiper: this.imageSwiper })
          
          // 价格
          Text(`¥${this.productInfo.price}`)
          
          // 标题
          Text(this.productInfo.name)
          
          // 描述
          Text(this.productInfo.description)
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
// 如果params存在，返回params.productId
// 如果params是null或undefined，返回undefined（不报错）
```

3. **数组find()方法**：
```typescript
PRODUCT_LIST.find(p => p.id === params.productId)
// 查找第一个满足条件的元素
// 如果找到，返回该元素
// 如果找不到，返回undefined
```

#### 3.3 核心功能：加入购物车

**完整流程图**：

```
用户点击"加入购物车"
    ↓
检查登录状态
    ├── 未登录 →  显示提示框
    │              ↓
    │            "去登录" → 跳转登录页
    │              ↓
    │            "取消" → 关闭提示
    └── 已登录 ↓
检查商品信息是否存在
    ├── 不存在 → 显示错误提示
    └── 存在 ↓
检查购物车中是否已有该商品
    ├── 已有 → 数量+1
    │          ↓
    │        显示"商品数量已更新"
    └── 没有 → 创建新购物车项
               ↓
             添加到购物车数组
               ↓
             显示成功提示
               ├── "继续购物" → 关闭提示
               └── "去购物车" → 跳转购物车页
```

**代码实现（带详细注释）**：

```typescript
// 全局购物车数据
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []
// 当前登录用户
@StorageLink(CURRENT_USER) currentUser: string = ''

addToCart() {
  // ===== 步骤1：检查登录状态 =====
  if (!this.currentUser) {
    AlertDialog.show({
      title: '提示',
      message: '请先登录后再加入购物车',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '去登录',
        action: () => {
          router.pushUrl({
            url: 'pages/login/Login'
          })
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
  
  // ===== 步骤3：检查购物车中是否已有该商品 =====
  const existIndex = this.cartItems.findIndex(
    item => item.id === this.productInfo!.id &&  // 商品ID相同
            item.userId === this.currentUser      // 用户ID相同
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
    // 商品不存在，新增
    const newItem: CartItem = {
      id: this.productInfo!.id,
      title: this.productInfo!.name,
      desc: this.productInfo!.description,
      price: this.productInfo!.price,
      imageUrl: this.productInfo!.imageUrl,
      quantity: 1,         // 初始数量为1
      selected: true,      // 默认选中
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
          router.pushUrl({
            url: 'pages/Index',
            params: { index: 3 }  // 跳转到购物车Tab（索引3）
          })
        }
      }
    })
  }
}
```

**关键知识点**：

1. **非空断言 `!`**：
```typescript
this.productInfo!.id
// 告诉TypeScript：我确定productInfo不是null
// 注意：使用前必须先检查是否为null，否则会报错
```

2. **findIndex() 方法**：
```typescript
const existIndex = this.cartItems.findIndex(
  item => item.id === this.productInfo!.id
)
// 查找符合条件的元素的索引
// 找到：返回索引（0, 1, 2...）
// 找不到：返回-1
```

3. **数组操作**：
```typescript
// 修改元素
this.cartItems[existIndex].quantity += 1

// 添加元素
this.cartItems.push(newItem)
```

**数据示例**：

```
假设购物车数据：
cartItems = [
  { id: 'P001', title: 'Mate 60 Pro', quantity: 1, userId: '138****8888' },
  { id: 'P002', title: 'MateBook X', quantity: 2, userId: '138****8888' }
]

场景1：添加已有商品P001
    ↓
findIndex找到P001，existIndex = 0
    ↓
cartItems[0].quantity += 1
    ↓
结果：
cartItems = [
  { id: 'P001', title: 'Mate 60 Pro', quantity: 2, ... },  ← 数量变成2
  { id: 'P002', title: 'MateBook X', quantity: 2, ... }
]

场景2：添加新商品P003
    ↓
findIndex找不到P003，existIndex = -1
    ↓
创建newItem并push到数组
    ↓
结果：
cartItems = [
  { id: 'P001', title: 'Mate 60 Pro', quantity: 1, ... },
  { id: 'P002', title: 'MateBook X', quantity: 2, ... },
  { id: 'P003', title: 'WATCH 4 Pro', quantity: 1, ... }  ← 新增
]
```

#### 3.4 核心功能：立即购买

**流程图**：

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
OrderConfirm 页面显示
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
      source: 'buyNow',  // 来源：立即购买
      items: [{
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

**关键点**：

1. **source参数**：
```
source: 'buyNow'  // 标记来源是"立即购买"
// 与购物车结算区分：source: 'cart'
```

2. **items数组**：
```
items: [...]  // 传递的是数组
// 立即购买：数组只有1个商品
// 购物车结算：数组有多个商品
```

---

### 模块4：购物车（ShoppingCart.ets）

#### 4.1 页面结构

```
购物车页
├── 🔝 顶部导航栏
│   └── 编辑/完成 按钮
├── 📦 商品列表
│   ├── ☑️ 勾选框
│   ├── 🖼️ 商品图片
│   ├── 📝 商品信息（名称、描述）
│   ├── 💰 价格
│   └── 🔢 数量调节器（- 数量 +）
└── 🔽 底部操作栏
    ├── ☑️ 全选
    ├── 💰 合计金额
    └── 💳 结算按钮
```

#### 4.2 核心功能1：全局购物车数据

**什么是全局数据？**

全局数据就像"公共仓库"，所有页面都可以访问和修改。

**定义全局数据**：

```typescript
// constant.ets 文件
export const CART_ITEMS = 'cartItems'  // 购物车数据的Key

// 使用全局数据
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []
```

**工作原理**：

```
商品详情页
    ↓
用户点击"加入购物车"
    ↓
this.cartItems.push(newItem)  // 修改全局数据
    ↓
       ┌─────────────────────┐
       │    全局仓库更新      │
       │  cartItems = [...]  │
       └─────────────────────┘
              ↓
    ┌─────────┴──────────┐
    ↓                    ↓
购物车页自动更新      订单页自动更新
显示新添加的商品      计算商品数量
```

**代码示例**：

```typescript
// 页面A：商品详情页
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []

addToCart() {
  this.cartItems.push(newItem)  // 修改
}

// 页面B：购物车页
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []  // 自动同步

build() {
  List() {
    ForEach(this.cartItems, (item) => {  // 自动显示最新数据
      ListItem() {
        Text(item.title)
      }
    })
  }
}
```

#### 4.3 核心功能2：全选/取消全选

**流程图**：

```
用户点击"全选"按钮
    ↓
检查当前是否已全选
    ├── 已全选 → 取消全选（所有商品selected = false）
    └── 未全选 → 全选（所有商品selected = true）
        ↓
      UI自动更新
```

**代码实现**：

```typescript
toggleSelectAll() {
  // 获取当前用户的购物车商品
  const userCartItems = this.cartItems.filter(
    item => item.userId === this.currentUser
  )
  
  // 检查是否全部选中
  const allSelected = userCartItems.every(item => item.selected)
  
  if (allSelected) {
    // 已全选 → 取消全选
    this.cartItems.forEach(item => {
      if (item.userId === this.currentUser) {
        item.selected = false
      }
    })
  } else {
    // 未全选 → 全选
    this.cartItems.forEach(item => {
      if (item.userId === this.currentUser) {
        item.selected = true
      }
    })
  }
}
```

**关键方法解析**：

1. **filter() 方法**：
```typescript
const userCartItems = this.cartItems.filter(
  item => item.userId === this.currentUser
)
// 筛选出当前用户的商品
// 例如：
// cartItems = [
//   { userId: '138', ... },  ← 当前用户
//   { userId: '139', ... },  ← 其他用户
//   { userId: '138', ... },  ← 当前用户
// ]
// 
// userCartItems = [
//   { userId: '138', ... },
//   { userId: '138', ... }
// ]
```

2. **every() 方法**：
```typescript
const allSelected = userCartItems.every(item => item.selected)
// 检查数组中所有元素是否都满足条件
// 例如：
// userCartItems = [
//   { selected: true },
//   { selected: true },
//   { selected: false }
// ]
// 
// allSelected = false（因为有一个是false）
```

3. **forEach() 方法**：
```typescript
this.cartItems.forEach(item => {
  item.selected = false
})
// 遍历数组，对每个元素执行操作
// 注意：forEach会修改原数组
```

**数据示例**：

```
购物车数据（当前用户：138****8888）：
cartItems = [
  { id: 'P001', selected: true, userId: '138****8888' },  ← 当前用户
  { id: 'P002', selected: false, userId: '138****8888' }, ← 当前用户
  { id: 'P003', selected: true, userId: '139****9999' }   ← 其他用户
]

步骤1：筛选当前用户的商品
userCartItems = [
  { id: 'P001', selected: true, userId: '138****8888' },
  { id: 'P002', selected: false, userId: '138****8888' }
]

步骤2：检查是否全选
allSelected = userCartItems.every(item => item.selected)
            = [true, false].every(...)
            = false（有一个是false）

步骤3：执行全选
cartItems.forEach(item => {
  if (item.userId === '138****8888') {
    item.selected = true
  }
})

结果：
cartItems = [
  { id: 'P001', selected: true, userId: '138****8888' },  ← 已选中
  { id: 'P002', selected: true, userId: '138****8888' },  ← 改为选中
  { id: 'P003', selected: true, userId: '139****9999' }   ← 不变
]
```

#### 4.4 核心功能3：数量调节

**UI界面**：

```
┌───────────────────────┐
│ [减] [  2  ] [加]     │
│  -     数量    +      │
└───────────────────────┘
```

**代码实现**：

```typescript
// 增加数量
increaseQuantity(itemId: string) {
  const item = this.cartItems.find(
    i => i.id === itemId && i.userId === this.currentUser
  )
  if (item) {
    item.quantity += 1  // 数量+1
  }
}

// 减少数量
decreaseQuantity(itemId: string) {
  const item = this.cartItems.find(
    i => i.id === itemId && i.userId === this.currentUser
  )
  if (item && item.quantity > 1) {  // 最小为1
    item.quantity -= 1  // 数量-1
  }
}

// UI代码
Row() {
  // 减少按钮
  Text('-')
    .width(30)
    .height(30)
    .textAlign(TextAlign.Center)
    .backgroundColor('#f0f0f0')
    .onClick(() => {
      this.decreaseQuantity(item.id)
    })
  
  // 数量显示
  Text(`${item.quantity}`)
    .width(40)
    .textAlign(TextAlign.Center)
  
  // 增加按钮
  Text('+')
    .width(30)
    .height(30)
    .textAlign(TextAlign.Center)
    .backgroundColor('#cf0a2c')
    .fontColor('#fff')
    .onClick(() => {
      this.increaseQuantity(item.id)
    })
}
```

**注意事项**：

```typescript
if (item && item.quantity > 1) {
  // 为什么要检查 quantity > 1？
  // 因为商品数量最少是1，不能减到0
}
```

**操作示例**：

```
初始：数量 = 2

用户点击"+"按钮
    ↓
increaseQuantity()
    ↓
quantity += 1
    ↓
quantity = 3  ← UI自动更新

用户点击"-"按钮
    ↓
decreaseQuantity()
    ↓
检查 quantity > 1（3 > 1，true）
    ↓
quantity -= 1
    ↓
quantity = 2  ← UI自动更新

用户再次点击"-"按钮
    ↓
quantity = 1

用户再次点击"-"按钮
    ↓
检查 quantity > 1（1 > 1，false）
    ↓
不执行减少操作（防止减到0）
```

#### 4.5 核心功能4：计算总价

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
      item.userId === this.currentUser &&  // 当前用户的商品
      item.selected                         // 已勾选的商品
    )
    .reduce((total, item) => 
      total + item.price * item.quantity,  // 累加价格×数量
      0  // 初始值为0
    )
}
```

**reduce() 方法详解**：

```typescript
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
cartItems = [
  { id: 'P001', price: 6999, quantity: 2, selected: true, userId: '138****8888' },
  { id: 'P002', price: 7999, quantity: 1, selected: false, userId: '138****8888' },
  { id: 'P003', price: 2999, quantity: 1, selected: true, userId: '138****8888' }
]

步骤1：筛选商品（当前用户 + 已选中）
.filter() → [
  { id: 'P001', price: 6999, quantity: 2, selected: true },
  { id: 'P003', price: 2999, quantity: 1, selected: true }
]
// P002被过滤掉（未选中）

步骤2：计算总价
.reduce((total, item) => total + item.price * item.quantity, 0)

第1次：
  total = 0（初始值）
  item = { id: 'P001', price: 6999, quantity: 2 }
  返回：0 + 6999 * 2 = 13998

第2次：
  total = 13998
  item = { id: 'P003', price: 2999, quantity: 1 }
  返回：13998 + 2999 * 1 = 16997

最终结果：¥16997
```

**UI显示**：

```typescript
Row() {
  Text('合计：')
  Text() {
    Span('¥').fontSize(14).fontColor('#cf0a2c')
    Span(this.getTotalPrice().toFixed(2))
      .fontSize(18)
      .fontColor('#cf0a2c')
      .fontWeight(600)
  }
}
// 显示：合计：¥16997.00
```

---

## 第三部分：订单系统详解

### 模块5.1：确认订单页（OrderConfirm.ets）

#### 页面结构

```
确认订单页
├── 🔝 导航栏
├── 📍 收货地址
│   ├── 已有地址：显示地址信息 + 更换按钮
│   └── 无地址：新建地址按钮
├── 📦 商品信息列表
│   ├── 商品图片（智能判断网络/本地）
│   ├── 商品名称和描述
│   └── 价格和数量
├── 💰 价格明细
│   ├── 商品金额
│   ├── 运费（免运费）
│   └── 实付款
└── 🔽 底部操作栏
    └── 提交订单按钮
```

#### 关键功能1：商品图片智能显示

**问题背景**：

商品图片可能来自两种来源：
1. 网络图片：`http://example.com/pic.jpg`
2. 本地资源：`product_phone_mate60pro`

**解决方案**：智能判断图片类型

**代码实现**：

```typescript
Image(item.imageUrl.startsWith('http') 
  ? item.imageUrl                      // 网络图片，直接使用
  : $r(`app.media.${item.imageUrl}`)   // 本地资源，使用$r()引用
)
.width(80)
.height(80)
.objectFit(ImageFit.Cover)
.borderRadius(8)
```

**判断逻辑**：

```
item.imageUrl = "http://example.com/pic.jpg"
    ↓
startsWith('http') = true
    ↓
使用：item.imageUrl
    ↓
结果：Image("http://example.com/pic.jpg")

---

item.imageUrl = "product_phone_mate60pro"
    ↓
startsWith('http') = false
    ↓
使用：$r(`app.media.${item.imageUrl}`)
    ↓
结果：Image($r('app.media.product_phone_mate60pro'))
    ↓
引用：entry/src/main/resources/base/media/product_phone_mate60pro.png
```

**为什么需要这样做？**

```
// ❌ 错误方式
Image(item.imageUrl)  // 如果是"product_phone_mate60pro"，会找不到图片

// ✅ 正确方式
Image($r('app.media.product_phone_mate60pro'))  // 正确引用资源
```

#### 关键功能2：收货地址处理

**流程图**：

```
页面加载（aboutToAppear）
    ↓
加载默认地址
    ↓
查找当前用户的地址列表
    ↓
有默认地址？
    ├── 是 → 使用默认地址
    └── 否 → 使用第一个地址
        ↓
      没有地址？
        ├── 是 → selectedAddress = null
        └── 否 → selectedAddress = 第一个地址
```

**代码实现**：

```typescript
@State selectedAddress: AddressInfo | null = null  // 选中的地址

loadDefaultAddress() {
  // 1. 获取当前用户的所有地址
  const userAddresses = this.addressList.filter(
    addr => addr.userId === this.currentUser
  )
  
  // 2. 查找默认地址
  const defaultAddr = userAddresses.find(addr => addr.isDefault)
  
  // 3. 设置选中的地址
  this.selectedAddress = defaultAddr ||  // 有默认地址用默认
                          (userAddresses.length > 0 ? userAddresses[0] : null)
                          // 否则用第一个，如果没有地址则为null
}
```

**UI显示逻辑**：

```typescript
if (this.selectedAddress) {
  // 已有地址 → 显示地址卡片
  Column() {
    Row() {
      Column() {
        Row() {
          Text(this.selectedAddress.receiverName)  // 收货人
          Text(this.selectedAddress.receiverPhone) // 电话
        }
        
        Text(`${this.selectedAddress.province} ${this.selectedAddress.city}...`)
      }
      
      Image($r('app.media.ic_public_arrow_right'))  // 右箭头
    }
    .onClick(() => {
      this.selectAddress()  // 点击选择其他地址
    })
  }
} else {
  // 无地址 → 显示新建按钮
  Row() {
    Text('+ 新建收货地址')
      .fontColor('#cf0a2c')
  }
  .onClick(() => {
    this.addNewAddress()
  })
}
```

#### 关键功能3：提交订单

**流程图**：

```
用户点击"提交订单"
    ↓
检查收货地址
    ├── 无地址 → 提示"请先选择收货地址"
    └── 有地址 ↓
生成订单ID
ORDER_时间戳_随机字符串
    ↓
创建订单对象
{
  orderId: 'ORDER_...',
  userId: '138****8888',
  items: [...],
  address: {...},
  totalPrice: 6999,
  status: '待付款',
  createTime: 1701234567890
}
    ↓
添加到全局订单列表
orderList.push(newOrder)
    ↓
跳转到支付页面
params: { orderId: 'ORDER_...' }
```

**代码实现**：

```typescript
submitOrder() {
  // 1. 检查地址
  if (!this.selectedAddress) {
    AlertDialog.show({
      title: '提示',
      message: '请先选择收货地址',
      confirm: { value: '确定', action: () => {} }
    })
    return
  }
  
  // 2. 生成订单ID
  const orderId = `ORDER_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
  
  // 3. 创建订单对象
  const newOrder: OrderInfo = {
    orderId: orderId,
    userId: this.currentUser,
    items: this.orderItems,
    address: this.selectedAddress,
    totalPrice: this.getTotalPrice(),
    status: OrderStatus.PENDING_PAYMENT,  // 待付款
    createTime: Date.now()
  }
  
  // 4. 添加到订单列表
  this.orderList.push(newOrder)
  
  // 5. 跳转到支付页
  router.pushUrl({
    url: 'pages/order/Payment',
    params: { orderId: orderId }
  })
}
```

**订单ID生成详解**：

```typescript
`ORDER_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`

// 分解说明：

// 第1部分：固定前缀
'ORDER_'

// 第2部分：时间戳
Date.now()  // 当前时间的毫秒数，如：1701234567890

// 第3部分：随机字符串
Math.random()           // 生成0-1之间的随机数，如：0.abc123xyz456
.toString(36)           // 转为36进制（0-9a-z），如："0.abc123xyz"
.substr(2, 9)          // 截取第2-9位，如："abc123xyz"

// 最终结果示例：
"ORDER_1701234567890_abc123xyz"
```

**为什么要这样生成ID？**

1. **唯一性**：时间戳保证基本唯一
2. **可读性**：前缀"ORDER_"一眼就知道是订单
3. **随机性**：后面的随机字符串防止冲突
4. **可排序**：时间戳在前，可以按时间排序

---

### 模块5.2：待付款页（PendingPayment.ets）

#### 核心功能：筛选订单

**需求**：只显示当前用户的待付款订单

**代码实现**：

```typescript
getPendingOrders(): OrderInfo[] {
  return this.orderList
    .filter(order => 
      order.userId === this.currentUser &&           // 条件1：当前用户
      order.status === OrderStatus.PENDING_PAYMENT   // 条件2：待付款状态
    )
    .sort((a, b) => b.createTime - a.createTime)     // 按时间倒序
}
```

**filter() 多条件筛选**：

```
原数组（orderList）：
[
  { userId: '138', status: '待付款', createTime: 1000 },  ← 满足条件
  { userId: '138', status: '待收货', createTime: 2000 },  ← 不满足（状态不对）
  { userId: '139', status: '待付款', createTime: 3000 },  ← 不满足（用户不对）
  { userId: '138', status: '待付款', createTime: 4000 }   ← 满足条件
]

筛选条件：
order.userId === '138' && order.status === '待付款'

筛选后：
[
  { userId: '138', status: '待付款', createTime: 1000 },
  { userId: '138', status: '待付款', createTime: 4000 }
]
```

**sort() 排序详解**：

```typescript
.sort((a, b) => b.createTime - a.createTime)
// 降序排列（最新的在前）

// 排序规则：
// 如果 b - a > 0，b排在a前面
// 如果 b - a < 0，a排在b前面
// 如果 b - a = 0，顺序不变

// 示例：
a.createTime = 1000, b.createTime = 4000
b - a = 4000 - 1000 = 3000 > 0
→ b排在a前面

结果：
[
  { createTime: 4000 },  ← 最新的在前
  { createTime: 1000 }
]
```

#### 核心功能：多选删除

**流程**：

```
用户勾选订单A和订单C
    ↓
selectedOrderIds = ['A', 'C']
    ↓
用户点击"删除"
    ↓
显示确认对话框
"确定要删除选中的 2 个订单吗？"
    ├── 取消 → 关闭对话框
    └── 删除 ↓
过滤掉选中的订单
orderList = orderList.filter(
  order => !selectedOrderIds.includes(order.orderId)
)
    ↓
清空选中列表
selectedOrderIds = []
    ↓
UI自动更新，订单消失
```

**代码实现**：

```typescript
@State selectedOrderIds: string[] = []  // 选中的订单ID列表

deleteSelected() {
  // 检查是否选中了订单
  if (this.selectedOrderIds.length === 0) {
    AlertDialog.show({
      title: '提示',
      message: '请先选择要删除的订单'
    })
    return
  }
  
  // 确认对话框
  AlertDialog.show({
    title: '确认删除',
    message: `确定要删除选中的 ${this.selectedOrderIds.length} 个订单吗？`,
    secondaryButton: {
      value: '删除',
      action: () => {
        // 删除订单
        this.orderList = this.orderList.filter(order => 
          !this.selectedOrderIds.includes(order.orderId)
        )
        // 清空选中列表
        this.selectedOrderIds = []
      }
    }
  })
}
```

**filter() 删除逻辑**：

```
原数组：
orderList = [
  { orderId: 'A', ... },
  { orderId: 'B', ... },
  { orderId: 'C', ... },
  { orderId: 'D', ... }
]

选中的订单：
selectedOrderIds = ['A', 'C']

过滤条件：
!selectedOrderIds.includes(order.orderId)
// 保留那些不在selectedOrderIds中的订单

对每个订单判断：
A：selectedOrderIds.includes('A') = true  → !true = false  → 删除
B：selectedOrderIds.includes('B') = false → !false = true  → 保留
C：selectedOrderIds.includes('C') = true  → !true = false  → 删除
D：selectedOrderIds.includes('D') = false → !false = true  → 保留

结果：
orderList = [
  { orderId: 'B', ... },
  { orderId: 'D', ... }
]
```

---

### 模块5.3：待收货页（PendingDelivery.ets）

#### 核心功能：确认收货

**流程**：

```
用户点击"确认收货"
    ↓
显示确认对话框
"确认已收到商品吗？"
    ├── 取消 → 关闭对话框
    └── 确认 ↓
查找订单
    ↓
更新订单状态
status: '待收货' → '待评价'
receiveTime: Date.now()
    ↓
显示成功提示
"收货成功，感谢您的购买"
    ↓
订单从待收货列表消失
出现在待评价列表中
```

**代码实现**：

```typescript
confirmReceipt(orderId: string) {
  AlertDialog.show({
    title: '确认收货',
    message: '确认已收到商品吗？',
    secondaryButton: {
      value: '确认',
      action: () => {
        // 查找订单
        const orderIndex = this.orderList.findIndex(o => o.orderId === orderId)
        
        if (orderIndex !== -1) {
          // 更新订单
          const oldOrder = this.orderList[orderIndex]
          const updatedOrder: OrderInfo = {
            ...oldOrder,  // 复制所有属性
            status: OrderStatus.PENDING_REVIEW,  // 更新状态
            receiveTime: Date.now()  // 设置收货时间
          }
          this.orderList[orderIndex] = updatedOrder
          
          AlertDialog.show({
            title: '收货成功',
            message: '感谢您的购买，期待您的评价'
          })
        }
      }
    }
  })
}
```

**对象扩展运算符 `...` 详解**：

```typescript
const oldOrder = {
  orderId: 'ORDER_123',
  userId: '138****8888',
  status: 'PENDING_DELIVERY',
  totalPrice: 6999,
  createTime: 1000,
  payTime: 2000
}

const updatedOrder = {
  ...oldOrder,  // 展开oldOrder的所有属性
  status: 'PENDING_REVIEW',  // 覆盖status
  receiveTime: Date.now()    // 添加新属性
}

// 等价于：
const updatedOrder = {
  orderId: 'ORDER_123',       // 来自oldOrder
  userId: '138****8888',      // 来自oldOrder
  status: 'PENDING_REVIEW',   // 覆盖
  totalPrice: 6999,           // 来自oldOrder
  createTime: 1000,           // 来自oldOrder
  payTime: 2000,              // 来自oldOrder
  receiveTime: 1701234567890  // 新增
}
```

**为什么要这样做？**

```
// ❌ 错误方式（会丢失其他属性）
this.orderList[orderIndex] = {
  status: 'PENDING_REVIEW',
  receiveTime: Date.now()
}
// 问题：orderId、userId等属性都丢失了

// ✅ 正确方式（保留所有属性）
this.orderList[orderIndex] = {
  ...oldOrder,  // 保留所有原属性
  status: 'PENDING_REVIEW',  // 只更新需要改的
  receiveTime: Date.now()
}
```

---

### 模块5.4：待评价页（PendingReview.ets）

#### 核心功能：星级评分

**UI效果**：

```
评分：★★★☆☆ （3星）
```

**代码实现**：

```typescript
@State rating: number = 5  // 当前评分

Row({ space: 5 }) {
  ForEach([1, 2, 3, 4, 5], (star: number) => {
    Text(this.rating >= star ? '★' : '☆')  // 实心/空心星星
      .fontSize(24)
      .fontColor(this.rating >= star ? '#FFB930' : '#ccc')
      .onClick(() => {
        this.rating = star  // 点击设置评分
      })
  })
}
```

**逻辑解析**：

```
当前 rating = 3

循环5次，star依次为 1, 2, 3, 4, 5

star = 1：rating(3) >= 1 ? '★' : '☆'  →  ★ （黄色）
star = 2：rating(3) >= 2 ? '★' : '☆'  →  ★ （黄色）
star = 3：rating(3) >= 3 ? '★' : '☆'  →  ★ （黄色）
star = 4：rating(3) >= 4 ? '★' : '☆'  →  ☆ （灰色）
star = 5：rating(3) >= 5 ? '★' : '☆'  →  ☆ （灰色）

显示：★★★☆☆
```

**点击交互**：

```
用户点击第4颗星
    ↓
onClick(() => { this.rating = 4 })
    ↓
rating 变成 4
    ↓
UI自动重新渲染
    ↓
显示：★★★★☆
```

---

## 第四部分：数据流转全解析

### 4.1 全局数据管理

#### 什么是全局数据？

全局数据就像"公共仓库"，所有页面都可以访问和修改。

**定义全局数据**：

```typescript
// constant.ets - 定义Key
export const CURRENT_USER = 'currentUser'
export const CART_ITEMS = 'cartItems'
export const ORDER_LIST = 'orderList'
export const ADDRESS_LIST = 'addressList'

// 使用全局数据
@StorageLink(CURRENT_USER) currentUser: string = ''
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []
```

**全局数据表**：

| Key | 类型 | 说明 | 使用场景 |
|-----|------|------|----------|
| `CURRENT_USER` | string | 当前登录用户手机号 | 登录、订单、购物车 |
| `CART_ITEMS` | CartItem[] | 购物车商品列表 | 购物车、商品详情 |
| `ADDRESS_LIST` | AddressInfo[] | 收货地址列表 | 地址管理、订单 |
| `ORDER_LIST` | OrderInfo[] | 订单列表 | 所有订单页面 |

**工作原理**：

```
          ┌───────────────┐
          │  全局仓库     │
          │ currentUser  │
          │ cartItems    │
          │ orderList    │
          └───────┬───────┘
                  │
      ┌───────────┼───────────┐
      ↓           ↓           ↓
  登录页       购物车页     订单页
修改用户     修改购物车   修改订单
      ↓           ↓           ↓
  全局数据自动同步到所有页面
      ↓           ↓           ↓
  其他页面自动显示最新数据
```

### 4.2 完整业务流程

#### 场景：从浏览商品到完成评价

```
步骤1：用户浏览商品
首页 → 显示商品列表（从PRODUCT_LIST获取）
    ↓
用户点击商品
    ↓

步骤2：查看商品详情
router.pushUrl({
  url: 'ProductDetail',
  params: { productId: 'P001' }
})
    ↓
ProductDetail 接收参数
    ↓
查找商品数据
const product = PRODUCT_LIST.find(p => p.id === 'P001')
    ↓
显示商品详情
    ↓

步骤3：加入购物车
用户点击"加入购物车"
    ↓
检查登录（currentUser 全局数据）
    ├── 未登录 → 跳转登录页
    └── 已登录 ↓
修改购物车全局数据
cartItems.push(newItem)
    ↓

步骤4：购物车结算
用户打开购物车页
    ↓
自动显示购物车商品（从cartItems全局数据）
    ↓
用户勾选商品，点击"结算"
    ↓
跳转确认订单页
router.pushUrl({
  url: 'OrderConfirm',
  params: { items: selectedItems }  // 路由参数传递
})
    ↓

步骤5：提交订单
OrderConfirm 接收商品数据
    ↓
用户选择收货地址（从addressList全局数据）
    ↓
用户点击"提交订单"
    ↓
创建订单对象
const newOrder = { ... }
    ↓
添加到全局订单列表
orderList.push(newOrder)
    ↓
跳转支付页
router.pushUrl({
  url: 'Payment',
  params: { orderId: 'ORDER_...' }
})
    ↓

步骤6：支付
Payment 页面模拟支付
    ↓
更新订单状态
order.status = '待收货'
order.payTime = Date.now()
    ↓
全局orderList自动更新
    ↓

步骤7：确认收货
用户打开"待收货"页面
    ↓
自动显示待收货订单（筛选orderList）
    ↓
用户点击"确认收货"
    ↓
更新订单状态
order.status = '待评价'
order.receiveTime = Date.now()
    ↓

步骤8：提交评价
用户打开"待评价"页面
    ↓
输入评价内容，选择星级
    ↓
点击"提交评价"
    ↓
更新订单状态
order.status = '已完成'
    ↓
订单流程结束
```

### 4.3 数据传递方式对比

| 方式 | 使用场景 | 优点 | 缺点 | 示例 |
|------|----------|------|------|------|
| **路由参数** | 页面间传递临时数据 | 简单直接 | 只能在跳转时传递 | `router.pushUrl({ params: {...} })` |
| **全局存储** | 多页面共享数据 | 自动同步 | 占用内存 | `@StorageLink(KEY)` |
| **本地持久化** | 需要长期保存的数据 | 永久保存 | 读写较慢 | `preferences.put()` |

**选择建议**：

```
需要传递商品ID → 路由参数
需要共享购物车 → 全局存储
需要记住登录状态 → 本地持久化（未实现）
```

---

## 🎓 总结

### 对于代码小白

恭喜你读完这份文档！现在你应该了解了：

1. **基础概念**：
   - ✅ 装饰器是什么
   - ✅ 组件如何组合
   - ✅ 状态如何管理

2. **核心功能**：
   - ✅ 底部导航如何切换
   - ✅ 商品如何显示
   - ✅ 购物车如何工作
   - ✅ 订单如何流转

3. **数据流转**：
   - ✅ 路由参数如何传递
   - ✅ 全局数据如何共享
   - ✅ 业务流程如何串联

### 下一步学习建议

1. **动手实践**：
   - 修改文字和颜色
   - 添加简单的按钮
   - 实现简单的点击效果

2. **深入学习**：
   - 阅读HarmonyOS官方文档
   - 学习ArkTS语法
   - 了解更多组件

3. **扩展功能**：
   - 添加商品搜索
   - 实现商品收藏
   - 完善订单详情

---

## 📚 附录：常用术语表

| 术语 | 英文 | 解释 | 示例 |
|------|------|------|------|
| 组件 | Component | UI的"积木块" | `Button`, `Text` |
| 装饰器 | Decorator | 给代码添加特殊功能的"标签" | `@State`, `@Entry` |
| 状态 | State | 会变化的数据 | `@State count: number` |
| 路由 | Router | 页面跳转和导航 | `router.pushUrl()` |
| 回调 | Callback | 事件发生时执行的函数 | `.onClick(() => {})` |
| 遍历 | Iteration | 循环处理数组 | `ForEach()`, `.map()` |
| 筛选 | Filter | 从数组中挑选符合条件的元素 | `.filter()` |
| 累加 | Reduce | 将数组元素合并成一个值 | `.reduce()` |

---

**文档版本**：v1.0  
**最后更新**：2025-11-28  
**作者**：AI助手  
**适用项目**：华为商城HarmonyOS项目

---

💡 **提示**：本文档会持续更新，如有疑问欢迎提出！
