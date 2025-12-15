# 华为商城HarmonyOS项目 - 完整技术文档

> 📅 生成时间：2025年12月11日  
> 🏗️ 项目类型：HarmonyOS 电商应用  
> 💻 开发语言：ArkTS (TypeScript的超集)  
> 🎨 UI框架：ArkUI (声明式UI)  

---

## 📋 目录

1. [项目概述](#项目概述)
2. [技术栈](#技术栈)
3. [项目结构](#项目结构)
4. [核心页面详解](#核心页面详解)
5. [组件系统](#组件系统)
6. [数据管理](#数据管理)
7. [资源管理](#资源管理)
8. [可修改配置项](#可修改配置项)

---

## 项目概述

### 项目简介

这是一个基于HarmonyOS开发的**华为商城应用**，模拟了真实电商平台的核心功能，包括商品浏览、购物车管理、订单处理、用户系统等完整业务流程。

### 主要功能模块

| 模块 | 功能说明 | 对应文件 |
|------|---------|---------|
| 🏠 **首页** | 轮播图、分类菜单、商品推荐 | Home.ets |
| 📂 **分类** | 商品分类浏览、品牌筛选 | Classify.ets |
| 🎯 **发现** | 新品活动、促销专区 | Activity.ets |
| 🛒 **购物车** | 商品管理、结算功能 | ShoppingCart.ets |
| 👤 **我的** | 用户中心、订单管理、设置 | UserCenter.ets |
| 📦 **商品详情** | 商品图片、参数、购买 | ProductDetail.ets |
| 💳 **订单** | 订单确认、支付、列表 | OrderConfirm.ets等 |
| 🔐 **登录注册** | 账号管理、密码登录 | Login.ets, Register.ets |

---

## 技术栈

### 核心技术

```typescript
// 1. ArkTS语言 - HarmonyOS专用开发语言
@Entry
@Component
struct MyComponent {
  @State message: string = 'Hello HarmonyOS'
  build() {
    Text(this.message)
  }
}
```

### 装饰器系统

| 装饰器 | 用途 | 示例 |
|--------|------|------|
| `@Entry` | 标记入口页面 | 页面组件必备 |
| `@Component` | 定义自定义组件 | 所有UI组件 |
| `@State` | 组件内状态 | 局部数据管理 |
| `@StorageLink` | 全局共享状态 | 用户、购物车数据 |
| `@Prop` | 父子组件传参 | 组件间通信 |
| `@Builder` | 自定义构建函数 | UI复用 |
| `@Extend` | 扩展组件样式 | 样式复用 |

### 状态管理

```typescript
// PersistentStorage - 持久化存储
PersistentStorage.persistProp(CURRENT_USER, '')  // 当前用户
PersistentStorage.persistProp(CART_ITEMS, [])   // 购物车
PersistentStorage.persistProp(ORDER_LIST, [])   // 订单列表

// StorageLink - 跨组件共享
@StorageLink(CURRENT_USER) currentUser: string = ''
```

---

## 项目结构

```
harmonyProject-master/
├── entry/src/main/
│   ├── ets/                        # TypeScript源码
│   │   ├── api/                    # 网络请求API
│   │   │   ├── home/index.ets      # 首页API
│   │   │   ├── search/index.ets    # 搜索API
│   │   │   └── httpRequest.ets     # HTTP请求封装
│   │   ├── components/             # 公共组件
│   │   │   ├── common/
│   │   │   │   ├── Navigate.ets    # 导航栏组件
│   │   │   │   ├── GoodPick.ets    # 好物精选组件
│   │   │   │   ├── VideoModule.ets # 视频播放组件
│   │   │   │   └── Drawer.ets      # 抽屉组件
│   │   │   └── image/
│   │   │       └── ImageSwiperPreview.ets  # 图片轮播
│   │   ├── pages/                  # 页面文件
│   │   │   ├── Index.ets           # 主入口(Tab导航)
│   │   │   ├── home/               # 首页模块
│   │   │   ├── category/           # 分类模块
│   │   │   ├── product/            # 商品模块
│   │   │   ├── shoppingCart/       # 购物车模块
│   │   │   ├── order/              # 订单模块
│   │   │   ├── login/              # 登录注册模块
│   │   │   ├── userCenter/         # 用户中心模块
│   │   │   ├── activity/           # 活动模块
│   │   │   ├── search/             # 搜索模块
│   │   │   ├── service/            # 客服服务模块
│   │   │   └── user/               # 用户相关页面
│   │   ├── utils/                  # 工具类
│   │   │   ├── constant.ets        # 常量定义
│   │   │   ├── productData.ets     # 商品数据(100条)
│   │   │   ├── addressData.ets     # 地址数据
│   │   │   └── font/              # 自定义字体
│   │   ├── viewModal/              # 视图模型
│   │   │   ├── classifyData.ets    # 分类数据
│   │   │   └── orderByLetterData.ets  # 字母排序数据
│   │   └── entryability/
│   │       └── EntryAbility.ets    # 应用入口能力
│   └── resources/                  # 资源文件
│       ├── base/
│       │   ├── element/            # 元素资源
│       │   │   ├── color.json      # 颜色定义
│       │   │   └── string.json     # 字符串资源
│       │   ├── media/              # 图片资源(93个文件)
│       │   └── profile/            # 配置文件
│       ├── en_US/                  # 英文资源
│       └── zh_CN/                  # 中文资源
├── AppScope/                       # 应用级配置
│   └── app.json5                   # 应用配置
├── build-profile.json5             # 构建配置
├── hvigorfile.ts                   # 构建脚本
└── oh-package.json5                # 依赖配置
```

---

## 核心页面详解

### 1. Index.ets - 主入口页面 🏠

**文件路径**: `pages/Index.ets`

#### 功能说明
应用的根页面，实现底部Tab导航栏，管理5个主要功能模块的切换。

#### 核心代码结构

```typescript
@Entry
@Component
struct Index {
  @State currentIndex: number = 0  // 当前Tab索引
  @State menus: MenuItemType[] = [
    { icon: 'ic_public_home_filled', text: '首页' },     // 索引0
    { icon: 'ic_public_view_grid', text: '分类' },       // 索引1
    { icon: 'ic_public_timer', text: '发现' },           // 索引2
    { icon: 'ic_public_appstore', text: '购物车' },      // 索引3
    { icon: 'ic_public_contacts', text: '我的' },        // 索引4
  ]
  
  // 注册自定义字体
  aboutToAppear(): void {
    font.registerFont({
      familyName: 'sysFont',
      familySrc: '/utils/font/iconfont.ttf'
    })
    
    // 支持从其他页面直接跳转到指定Tab
    this.currentIndex = (router.getParams() as ParamsType)?.index || 0
  }
  
  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {
        ForEach(this.menus, (item: MenuItemType, index: number) => {
          TabContent() {
            this.TabEachBuilder(index)  // 加载对应页面
          }
          .tabBar(this.TabBarBuilder(item, index))  // 自定义Tab栏
        })
      }
      .onChange((index: number) => {
        this.currentIndex = index  // 更新选中状态
      })
    }
  }
}
```

#### 使用的组件
- **Tabs**: 标签页容器，管理多个TabContent
- **TabContent**: 单个Tab页内容
- **Column**: 垂直布局容器
- **Image**: 显示Tab图标
- **Text**: 显示Tab文字
- **ForEach**: 循环渲染列表

#### 使用的方法
| 方法名 | 功能 | 参数 |
|--------|------|------|
| `aboutToAppear()` | 生命周期-组件即将显示 | 无 |
| `font.registerFont()` | 注册自定义字体 | 字体配置对象 |
| `router.getParams()` | 获取路由参数 | 无 |
| `TabBarBuilder()` | 构建Tab栏UI | item, index |
| `TabEachBuilder()` | 加载页面组件 | index |

#### 可修改项
✏️ **Tab菜单配置** (第73-79行):
```typescript
@State menus: MenuItemType[] = [
  { icon: 'ic_public_home_filled', text: '首页' },
  // 可以修改图标和文字
  // icon: media文件夹中的图标名称
  // text: Tab显示的文字
]
```

✏️ **Tab栏颜色** (第161行):
```typescript
.fillColor(index === this.currentIndex ? '#ca141d' : '#808182')
// #ca141d: 选中时的红色（华为主题色）
// #808182: 未选中时的灰色
```

---

### 2. Home.ets - 首页 🏠

**文件路径**: `pages/home/Home.ets`

#### 功能说明
商城首页，展示轮播图、分类菜单、商品推荐等内容，支持滚动和"返回顶部"功能。

#### 核心代码结构

```typescript
@Component
struct Home {
  private scroller: Scroller = new Scroller()  // 滚动控制器
  @State showBackToTop: boolean = false  // 是否显示返回顶部按钮
  
  build() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      // 主内容区域
      Scroll(this.scroller) {
        Column() {
          HomeHeader()       // 顶部搜索栏
          HomeBanner()       // 轮播图
          HomeClassify()     // 分类菜单
          HomeRecommend()    // 甄选推荐
          HomeSubarea({ title: '手机专区', category: 'phone' })
          HomeSubarea({ title: '穿戴专区', category: 'wearable' })
          HomeSubarea({ title: '平板专区', category: 'tablet' })
          HomeSubarea({ title: '笔记本专区', category: 'laptop' })
          HomeSubarea({ title: '耳机音响专区', category: 'audio' })
          HomeSubarea({ title: '智能家居专区', category: 'smart_home' })
          HomeSubarea({ title: '出行车品专区', category: 'travel' })
          GoodPick()         // 好物精选
        }
      }
      .onScroll(() => {
        this.showBackToTop = this.scroller.currentOffset().yOffset > 300
      })
      
      // 返回顶部按钮
      if (this.showBackToTop) {
        Button() {
          Image($r('app.media.ic_public_backtotop'))
        }
        .onClick(() => {
          this.scroller.scrollEdge(Edge.Top)  // 滚动到顶部
        })
      }
    }
  }
}
```

#### 子组件说明

##### 2.1 HomeHeader.ets - 顶部搜索栏
```typescript
// 功能：搜索框 + Logo
Image($r('app.media.logo_red'))  // 华为Logo
TextInput({ placeholder: '搜索商品' })
  .onClick(() => {
    router.pushUrl({ url: 'pages/search/SearchPage' })
  })
```

##### 2.2 HomeBanner.ets - 轮播图
```typescript
Swiper() {
  Image($r('app.media.banner01'))  // 轮播图1
  Image($r('app.media.banner02'))  // 轮播图2
  Image($r('app.media.banner03'))  // 轮播图3
  Image($r('app.media.banner04'))  // 轮播图4
  Image($r('app.media.banner05'))  // 轮播图5
}
.autoPlay(true)  // 自动播放
.interval(3000)  // 3秒切换
```

**可修改项**:
- 修改轮播图图片：替换 `banner01.png` ~ `banner05.png`
- 调整轮播速度：修改 `.interval(3000)` 的值(毫秒)

##### 2.3 HomeClassify.ets - 分类菜单
```typescript
// 横向滚动的2行10列分类菜单
Grid() {
  ForEach(this.classifyList, (item, index) => {
    GridItem() {
      Image($r(`app.media.classify0${index+1}`))  // 动态拼接图标
      Text(item.text)
    }
    .onClick(() => {
      router.pushUrl({
        url: 'pages/category/CategoryProductList',
        params: { category: item.category }
      })
    })
  })
}
.columnsTemplate('1fr 1fr 1fr 1fr 1fr 1fr 1fr 1fr 1fr 1fr')  // 10列
.rowsTemplate('1fr 1fr')  // 2行
```

**可修改项**:
```typescript
@State classifyList: ClassifyListType[] = [
  {text:'手机', category: 'phone'},
  {text:'穿戴', category: 'wearable'},
  // ... 可以添加、删除、修改分类项
]
```

##### 2.4 HomeRecommend.ets - 甄选推荐
```typescript
Swiper() {
  ForEach(Array.from({ length: 5 }), () => {
    Column() {
      Image($r('app.media.recommend01'))  // 商品图片
      Text('HUAWEI FreeBuds 6i')  // 商品名称
      Text('旗舰级降噪深度 | 智慧动态降噪 3.0')  // 商品描述
      Text('￥5499起')  // 价格
      Text('立即购买')  // 购买按钮
    }
    .onClick(() => {
      router.pushUrl({ url: 'pages/product/ProductDetail' })
    })
  })
}
```

##### 2.5 HomeSubarea.ets - 商品专区
```typescript
@Component
export struct HomeSubarea {
  @Prop title: string = '手机专区'
  @Prop category: string = 'phone'
  @State productList: ProductInfo[] = []
  
  aboutToAppear() {
    // 从productData.ets获取对应分类的商品，只取前2个
    this.productList = getProductsByCategory(this.category).slice(0, 2)
  }
  
  build() {
    Column() {
      // 标题 + "更多"按钮
      Row() {
        Text(this.title)
        Text('更多').onClick(() => {
          router.pushUrl({
            url: 'pages/category/CategoryProductList',
            params: { category: this.category }
          })
        })
      }
      
      // 2列商品展示
      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.productList, (product: ProductInfo) => {
          Column() {
            Image($r(`app.media.${product.imageUrl}`))
            Text(product.name)
            Text(`￥${product.price}`)
          }
          .width('50%')
        })
      }
    }
  }
}
```

#### 使用的方法
| 方法名 | 功能 | 说明 |
|--------|------|------|
| `scroller.scrollEdge(Edge.Top)` | 滚动到顶部 | 返回顶部功能 |
| `scroller.currentOffset()` | 获取滚动偏移量 | 判断是否显示返回顶部按钮 |
| `getProductsByCategory()` | 按分类获取商品 | 从productData.ets导入 |

---

### 3. ProductDetail.ets - 商品详情页 📦

**文件路径**: `pages/product/ProductDetail.ets`

#### 功能说明
展示商品详细信息，包括轮播图、价格、描述、购买功能。支持加入购物车和立即购买。

#### 核心代码结构

```typescript
@Entry
@Component
struct ProductDetail {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(CART_ITEMS) cartItems: CartItem[] = []
  @State productInfo: ProductInfo | null = null
  
  aboutToAppear() {
    // 从路由参数获取商品ID
    const params = router.getParams() as RouteParams
    const product = PRODUCT_LIST.find(p => p.id === params.productId)
    this.productInfo = product
  }
  
  // 加入购物车
  addToCart() {
    if (!this.currentUser) {
      // 提示登录
      AlertDialog.show({
        title: '提示',
        message: '请先登录后再加入购物车',
        secondaryButton: {
          value: '去登录',
          action: () => {
            router.pushUrl({ url: 'pages/login/Login' })
          }
        }
      })
      return
    }
    
    // 检查商品是否已在购物车
    const existIndex = this.cartItems.findIndex(
      item => item.id === this.productInfo!.id && 
              item.userId === this.currentUser
    )
    
    if (existIndex !== -1) {
      // 数量+1
      this.cartItems[existIndex].quantity += 1
    } else {
      // 新增商品
      const newItem: CartItem = {
        id: this.productInfo!.id,
        title: this.productInfo!.name,
        price: this.productInfo!.price,
        imageUrl: this.productInfo!.imageUrl,
        quantity: 1,
        selected: true,
        userId: this.currentUser
      }
      this.cartItems.push(newItem)
    }
  }
  
  build() {
    Column() {
      // 顶部导航栏
      PageTopNavBox()
      
      Scroll() {
        Column() {
          // 商品轮播图
          ImageSwiperPreview({ imageSwiper: this.imageSwiper })
          
          // 商品信息
          Column() {
            Text(`￥${this.productInfo?.price}`)  // 价格
            Text(this.productInfo?.name)  // 名称
            Text(this.productInfo?.description)  // 描述
          }
        }
      }
      
      // 底部操作栏
      PageBottomNavBox({
        addToCart: () => { this.addToCart() },
        buyNow: () => { this.buyNow() }
      })
    }
  }
}
```

#### 使用的组件
- **ImageSwiperPreview**: 图片轮播组件
- **PageTopNavBox**: 顶部导航栏
- **PageBottomNavBox**: 底部操作栏（加入购物车、立即购买）
- **AlertDialog**: 提示对话框

#### 数据流程
```
1. 从路由参数获取productId
   ↓
2. 从PRODUCT_LIST查找商品信息
   ↓
3. 显示商品详情
   ↓
4. 点击"加入购物车" → 检查登录 → 添加到cartItems
   ↓
5. 点击"立即购买" → 检查登录 → 跳转到订单确认页
```

---

### 4. ShoppingCart.ets - 购物车页 🛒

**文件路径**: `pages/shoppingCart/ShoppingCart.ets`

#### 功能说明
显示用户购物车商品，支持勾选、数量调整、删除、结算功能。未登录时显示空购物车提示。

#### 核心代码结构

```typescript
@Component
struct ShoppingCart {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(CART_ITEMS) cartItems: CartItem[] = []
  @State selectAll: boolean = false
  
  // 获取当前用户的购物车商品
  getUserCartItems(): CartItem[] {
    return this.cartItems.filter(item => item.userId === this.currentUser)
  }
  
  // 计算选中商品总价
  getTotalPrice(): number {
    return this.getUserCartItems()
      .filter(item => item.selected)
      .reduce((total, item) => total + item.price * item.quantity, 0)
  }
  
  // 全选/取消全选
  toggleSelectAll() {
    this.selectAll = !this.selectAll
    this.cartItems.forEach(item => {
      if (item.userId === this.currentUser) {
        item.selected = this.selectAll
      }
    })
  }
  
  // 增加数量
  increaseQuantity(itemId: string) {
    const index = this.cartItems.findIndex(i => i.id === itemId)
    if (index !== -1) {
      const newItem = { ...this.cartItems[index], quantity: quantity + 1 }
      this.cartItems[index] = newItem
    }
  }
  
  // 去结算
  goToCheckout() {
    const selectedItems = this.getUserCartItems().filter(item => item.selected)
    if (selectedItems.length === 0) {
      AlertDialog.show({ message: '请先选择要结算的商品' })
      return
    }
    
    router.pushUrl({
      url: 'pages/order/OrderConfirm',
      params: { source: 'cart', items: selectedItems }
    })
  }
  
  build() {
    Column() {
      // 未登录时显示提示
      if (!this.currentUser) {
        Column() {
          Image($r('app.media.convemptyCart'))
          Text('购物车空空的，去逛逛吧~')
          Button('去登录')
        }
      } else if (this.getUserCartItems().length === 0) {
        // 已登录但购物车为空
        Column() {
          Image($r('app.media.convemptyCart'))
          Text('购物车空空的，去逛逛吧~')
        }
      } else {
        // 显示购物车商品列表
        List() {
          ForEach(this.getUserCartItems(), (item: CartItem) => {
            ListItem() {
              Row() {
                // 勾选框
                Checkbox({ name: item.id })
                  .select(item.selected)
                  .onChange(() => { this.toggleItemSelect(item.id) })
                
                // 商品图片
                Image($r(`app.media.${item.imageUrl}`))
                
                // 商品信息
                Column() {
                  Text(item.title)
                  Text(`￥${item.price}`)
                }
                
                // 数量调整
                Row() {
                  Button('-').onClick(() => { this.decreaseQuantity(item.id) })
                  Text(item.quantity.toString())
                  Button('+').onClick(() => { this.increaseQuantity(item.id) })
                }
              }
            }
          })
        }
        
        // 底部结算栏
        Row() {
          Checkbox({ name: 'selectAll' })
            .select(this.selectAll)
            .onChange(() => { this.toggleSelectAll() })
          Text('全选')
          
          Text(`合计：￥${this.getTotalPrice()}`)
          
          Button('去结算')
            .onClick(() => { this.goToCheckout() })
        }
      }
      
      // 好物精选
      GoodPick()
    }
  }
}
```

#### 使用的方法
| 方法名 | 功能 | 说明 |
|--------|------|------|
| `getUserCartItems()` | 获取当前用户购物车 | 过滤userId |
| `getTotalPrice()` | 计算总价 | reduce累加 |
| `getSelectedCount()` | 计算选中数量 | reduce累加 |
| `toggleSelectAll()` | 全选/取消全选 | 更新所有商品selected |
| `toggleItemSelect()` | 切换单个商品选中 | 更新单个商品 |
| `increaseQuantity()` | 增加数量 | quantity + 1 |
| `decreaseQuantity()` | 减少数量 | quantity - 1或删除 |
| `deleteItem()` | 删除商品 | splice删除 |
| `goToCheckout()` | 去结算 | 跳转订单确认页 |

---

### 5. UserCenter.ets - 用户中心 👤

**文件路径**: `pages/userCenter/UserCenter.ets`

#### 功能说明
用户个人中心，显示用户信息、头像、订单、积分、服务入口等。支持头像选择（网络头像+本地上传）。

#### 核心代码结构

```typescript
@Component
struct UserCenter {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @StorageLink(USER_AVATAR) userAvatar: Record<string, string> = {}
  @State showAvatarDialog: boolean = false
  @State currentAvatarPage: number = 0
  
  // 预设头像URL（18张，分2页显示）
  private avatarOptions: string[] = [
    'http://gips3.baidu.com/it/u=2776647388,3101487920&fm=3074...',
    'https://res.vmallres.com/pimages/uomcdn/CN/pms/202411/...',
    // ... 共18张
  ]
  
  // 获取当前页显示的头像（每页9张）
  getCurrentPageAvatars(): string[] {
    const startIndex = this.currentAvatarPage * 9
    return this.avatarOptions.slice(startIndex, startIndex + 9)
  }
  
  // 刷新头像（切换到下一页）
  refreshAvatars() {
    const totalPages = Math.ceil(this.avatarOptions.length / 9)
    this.currentAvatarPage = (this.currentAvatarPage + 1) % totalPages
  }
  
  // 选择本地图片
  async selectLocalImage() {
    const photoSelectOptions = new picker.PhotoSelectOptions()
    photoSelectOptions.MIMEType = picker.PhotoViewMIMETypes.IMAGE_TYPE
    photoSelectOptions.maxSelectNumber = 1
    
    const photoPicker = new picker.PhotoViewPicker()
    const selectResult = await photoPicker.select(photoSelectOptions)
    
    if (selectResult && selectResult.photoUris.length > 0) {
      const imageUri = selectResult.photoUris[0]
      this.userAvatar[this.currentUser] = imageUri
      this.showAvatarDialog = false
    }
  }
  
  build() {
    Column() {
      Scroll() {
        Column() {
          // 顶部设置和消息图标
          Row() {
            Image($r('app.media.ic_public_settings'))
            Image($r('app.media.ic_public_comments'))
          }
          
          // 用户头像和手机号
          Row() {
            Stack() {
              Image(this.userAvatar[this.currentUser] || $r('app.media.ic_header_logo'))
              Text('📷')  // 编辑图标
            }
            .onClick(() => { this.showAvatarDialog = true })
            
            if (this.currentUser) {
              Text(this.currentUser)
            } else {
              Text('登录/注册').onClick(() => {
                router.pushUrl({ url: 'pages/login/Login' })
              })
            }
          }
          
          // 积分/优惠券/优购码
          Row() {
            Column() {
              Text(this.getTotalPoints().toString())
              Text('积分')
            }
            Column() {
              Text('--')
              Text('优惠券')
            }
            Column() {
              Text('--')
              Text('优购码')
            }
          }
          
          // 我的订单
          Column() {
            Row() {
              Text('我的订单')
              Text('全部订单')
            }
            
            Row() {
              // 待付款
              Badge({ count: this.getOrderCount(OrderStatus.PENDING_PAYMENT) }) {
                Image($r('app.media.ic_order_pending_payment'))
              }
              // 待发货
              // 待收货
              // 待评价
              // 退换/售后
            }
          }
          
          // 我的服务
          Row() {
            Image($r('app.media.ic_service_official'))  // 官方售后
            Image($r('app.media.ic_service_store'))     // 服务商店
            Image($r('app.media.ic_service_trade'))     // 保值换新
            Image($r('app.media.ic_service_repair'))    // 我要维修
            Image($r('app.media.ic_shopping_code'))     // 价保申请
          }
          
          // 好物精选
          GoodPick()
        }
      }
      
      // 头像选择对话框
      if (this.showAvatarDialog) {
        Column() {
          // 标题 + 刷新按钮
          Row() {
            Text('选择头像')
            Row() {
              Image($r('app.media.refresh'))
              Text(`${this.currentAvatarPage + 1}/${this.getTotalPages()}`)
            }
            .onClick(() => { this.refreshAvatars() })
          }
          
          // 3x3网格显示头像
          Grid() {
            ForEach(this.getCurrentPageAvatars(), (avatarUrl: string) => {
              GridItem() {
                Image(avatarUrl)
                  .alt($r('app.media.ic_header_logo'))  // 加载失败显示默认头像
                  .onClick(() => { this.selectAvatar(avatarUrl) })
              }
            })
          }
          .columnsTemplate('1fr 1fr 1fr')  // 3列
          
          // 上传本地图片
          Button('上传本地图片')
            .onClick(() => { this.selectLocalImage() })
          
          // 取消按钮
          Button('取消')
            .onClick(() => { this.showAvatarDialog = false })
        }
      }
    }
  }
}
```

#### 核心功能

**1. 头像选择系统**
```typescript
// 支持两种头像来源：
// 1. 网络图片（avatarOptions数组中的HTTP/HTTPS链接）
// 2. 本地图片（通过PhotoViewPicker选择）

// 分页显示：每页9张（3x3网格），支持刷新切换页面
getCurrentPageAvatars(): string[] {
  const startIndex = this.currentAvatarPage * 9
  return this.avatarOptions.slice(startIndex, startIndex + 9)
}
```

**2. 订单统计**
```typescript
getOrderCount(status: OrderStatus): number {
  return this.orderList.filter(order => 
    order.userId === this.currentUser && order.status === status
  ).length
}
```

**3. 积分计算**
```typescript
getTotalPoints(): number {
  return this.pointsData
    .filter(record => record.userId === this.currentUser)
    .reduce((total, record) => total + record.points, 0)
}
```

#### 使用的方法
| 方法名 | 功能 | 权限要求 |
|--------|------|----------|
| `picker.PhotoViewPicker()` | 打开系统相册 | ohos.permission.READ_MEDIA |
| `getCurrentPageAvatars()` | 获取当前页头像列表 | 无 |
| `refreshAvatars()` | 刷新头像（翻页） | 无 |
| `selectLocalImage()` | 选择本地图片 | READ_MEDIA权限 |
| `getTotalPoints()` | 计算总积分 | 无 |
| `getOrderCount()` | 获取订单数量 | 无 |

---

### 6. Login.ets - 登录页面 🔐

**文件路径**: `pages/login/Login.ets`

#### 功能说明
用户登录页面，支持密码登录和短信验证码登录（短信登录UI已实现，后端验证待开发）。包含手机号和密码校验。

#### 核心代码结构

```typescript
@Entry
@Component
struct Login {
  @State isCodeLoginShow: boolean = true  // true=短信登录, false=密码登录
  @State phone: string = ''
  @State password: string = ''
  @State phoneError: string = ''
  @State passwordError: string = ''
  @StorageLink(USER_LIST) userList: UserInfo[] = []
  @StorageLink(CURRENT_USER) currentUser: string = ''
  
  // 校验手机号格式
  validatePhone(phone: string): boolean {
    const phoneReg = /^1[3-9]\d{9}$/
    if (!phoneReg.test(phone)) {
      this.phoneError = '请输入正确的手机号'
      return false
    }
    return true
  }
  
  // 校验密码强度
  validatePassword(password: string): boolean {
    if (password.length < 6 || password.length > 20) {
      this.passwordError = '密码长度为6-20位'
      return false
    }
    
    const hasNumber = /\d/.test(password)
    const hasLetter = /[a-zA-Z]/.test(password)
    const hasSpecial = /[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]/.test(password)
    
    if (!hasNumber || !hasLetter || !hasSpecial) {
      this.passwordError = '密码必须包含数字、英文字母和特殊字符'
      return false
    }
    return true
  }
  
  // 密码登录处理
  handlePasswordLogin() {
    if (!this.validatePhone(this.phone) || !this.validatePassword(this.password)) {
      return
    }
    
    const user = this.userList.find(u => u.phone === this.phone)
    if (!user) {
      this.phoneError = '该手机号未注册，请先注册'
      return
    }
    
    if (user.password !== this.password) {
      this.passwordError = '密码错误，请重新输入'
      return
    }
    
    // 登录成功
    this.currentUser = this.phone
    router.replaceUrl({
      url: 'pages/Index',
      params: { index: 4 }  // 跳转到"我的"Tab
    })
  }
  
  build() {
    Column() {
      Image($r('app.media.ic_header_logo'))
      Text('华为帐号')
      
      if (this.isCodeLoginShow) {
        // 短信验证码登录
        TextInput({ placeholder: '手机号' })
        TextInput({ placeholder: '验证码' })
        Button('登录')
      } else {
        // 密码登录
        TextInput({ placeholder: '手机号' })
          .onChange((value) => { this.phone = value })
        Text(this.phoneError).fontColor('#cf0a2c')  // 错误提示
        
        TextInput({ placeholder: '密码', type: InputType.Password })
          .onChange((value) => { this.password = value })
        Text(this.passwordError).fontColor('#cf0a2c')
        
        Button('登录')
          .onClick(() => { this.handlePasswordLogin() })
      }
      
      // 切换登录方式
      Text(this.isCodeLoginShow ? '密码登录' : '验证码登录')
        .onClick(() => { this.isCodeLoginShow = !this.isCodeLoginShow })
      
      // 注册
      Text('立即注册')
        .onClick(() => {
          router.pushUrl({ url: 'pages/login/Register' })
        })
    }
  }
}
```

#### 校验规则

**手机号校验**:
```typescript
// 正则：^1[3-9]\d{9}$
// 规则：11位数字，以1开头，第二位为3-9
```

**密码校验**:
```typescript
// 规则：
// 1. 长度6-20位
// 2. 必须包含数字
// 3. 必须包含英文字母
// 4. 必须包含特殊字符
```

#### 登录流程
```
1. 用户输入手机号和密码
   ↓
2. 点击"登录"按钮
   ↓
3. 校验手机号格式
   ↓
4. 校验密码强度
   ↓
5. 从USER_LIST查找用户
   ↓
6. 验证密码是否匹配
   ↓
7. 登录成功 → 保存到CURRENT_USER → 跳转到"我的"页面
```

---

### 7. Register.ets - 注册页面 📝

**文件路径**: `pages/login/Register.ets`

#### 功能说明
用户注册页面，支持手机号注册，密码强度校验，并支持查看密码和确认密码功能。

#### 核心代码结构

```typescript
@Entry
@Component
struct Register {
  @State phone: string = ''
  @State password: string = ''
  @State confirmPassword: string = ''
  @State showPassword: boolean = false
  @State showConfirmPassword: boolean = false
  @StorageLink(USER_LIST) userList: UserInfo[] = []
  
  // 注册处理
  handleRegister() {
    if (!this.validatePhone(this.phone)) return
    if (!this.validatePassword(this.password)) return
    
    if (this.password !== this.confirmPassword) {
      AlertDialog.show({ message: '两次输入的密码不一致' })
      return
    }
    
    // 检查手机号是否已注册
    const existUser = this.userList.find(u => u.phone === this.phone)
    if (existUser) {
      AlertDialog.show({ message: '该手机号已注册，请直接登录' })
      return
    }
    
    // 注册成功
    this.userList.push({
      phone: this.phone,
      password: this.password
    })
    
    AlertDialog.show({
      title: '注册成功',
      message: '请返回登录',
      confirm: {
        value: '确定',
        action: () => {
          router.back()
        }
      }
    })
  }
}
```

---

### 8. OrderConfirm.ets - 订单确认页 💳

**文件路径**: `pages/order/OrderConfirm.ets`

#### 功能说明
确认订单页面，显示商品列表、收货地址、支付方式，并创建订单。

#### 核心代码结构

```typescript
@Entry
@Component
struct OrderConfirm {
  @StorageLink(CURRENT_USER) currentUser: string = ''
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @State orderItems: CartItem[] = []
  @State selectedAddress: AddressInfo | null = null
  
  aboutToAppear() {
    const params = router.getParams()
    this.orderItems = params.items
  }
  
  // 创建订单
  createOrder() {
    if (!this.selectedAddress) {
      AlertDialog.show({ message: '请选择收货地址' })
      return
    }
    
    const orderId = `ORD${Date.now()}`
    const newOrder: OrderInfo = {
      orderId: orderId,
      userId: this.currentUser,
      items: this.orderItems,
      totalAmount: this.getTotalAmount(),
      status: OrderStatus.PENDING_PAYMENT,
      createTime: Date.now(),
      address: this.selectedAddress
    }
    
    this.orderList.push(newOrder)
    
    // 跳转到支付页面
    router.replaceUrl({
      url: 'pages/order/Payment',
      params: { orderId: orderId }
    })
  }
}
```

---

### 9. Payment.ets - 支付页面 💰

**文件路径**: `pages/order/Payment.ets`

#### 功能说明
订单支付页面，支持微信支付和支付宝支付（UI演示，实际支付待接入）。

#### 核心代码结构

```typescript
@Entry
@Component
struct Payment {
  @State selectedPayMethod: string = 'wechat'  // wechat或alipay
  @StorageLink(ORDER_LIST) orderList: OrderInfo[] = []
  @State currentOrder: OrderInfo | null = null
  
  aboutToAppear() {
    const params = router.getParams()
    this.currentOrder = this.orderList.find(o => o.orderId === params.orderId)
  }
  
  // 确认支付
  confirmPayment() {
    if (this.currentOrder) {
      // 更新订单状态
      this.currentOrder.status = OrderStatus.PENDING_DELIVERY
      
      AlertDialog.show({
        title: '支付成功',
        message: '订单已提交，请等待商家发货',
        confirm: {
          value: '查看订单',
          action: () => {
            router.replaceUrl({
              url: 'pages/order/OrderList'
            })
          }
        }
      })
    }
  }
  
  build() {
    Column() {
      Text(`支付金额：￥${this.currentOrder?.totalAmount}`)
      
      // 支付方式选择
      Row() {
        Image($r('app.media.ic_wechat'))
        Text('微信支付')
        Radio({ value: 'wechat', group: 'payMethod' })
          .checked(this.selectedPayMethod === 'wechat')
          .onChange(() => { this.selectedPayMethod = 'wechat' })
      }
      
      Row() {
        Image($r('app.media.ic_alipay'))
        Text('支付宝')
        Radio({ value: 'alipay', group: 'payMethod' })
          .checked(this.selectedPayMethod === 'alipay')
          .onChange(() => { this.selectedPayMethod = 'alipay' })
      }
      
      Button('确认支付')
        .onClick(() => { this.confirmPayment() })
    }
  }
}
```

---

## 组件系统

### 公共组件

#### 1. Navigate.ets - 导航栏组件

**文件路径**: `components/common/Navigate.ets`

```typescript
@Component
export struct Navigate {
  @Prop title: string = '标题'
  @Prop showBackButton: boolean = true
  
  build() {
    Row() {
      if (this.showBackButton) {
        Image($r('app.media.ic_public_back'))
          .width(24)
          .onClick(() => {
            router.back()
          })
      }
      
      Text(this.title)
        .fontSize(18)
        .fontWeight(600)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
      
      // 占位，保持标题居中
      if (this.showBackButton) {
        Text().width(24)
      }
    }
    .width('100%')
    .height(56)
    .padding({ left: 15, right: 15 })
    .backgroundColor('#fff')
  }
}
```

**使用方式**:
```typescript
Navigate({ title: '商品详情' })
Navigate({ title: '设置', showBackButton: false })
```

---

#### 2. GoodPick.ets - 好物精选组件

**文件路径**: `components/common/GoodPick.ets`

```typescript
@Component
export struct GoodPick {
  @State productList: ProductInfo[] = []
  
  aboutToAppear() {
    // 随机获取20个商品
    this.productList = getRandomProducts(20)
  }
  
  build() {
    Column() {
      Text('好物精选')
        .fontSize(18)
        .fontWeight(700)
      
      Grid() {
        ForEach(this.productList, (product: ProductInfo) => {
          GridItem() {
            Column() {
              Image($r(`app.media.${product.imageUrl}`))
                .width(140)
                .height(140)
              Text(product.name)
              Text(`￥${product.price}`)
            }
            .onClick(() => {
              router.pushUrl({
                url: 'pages/product/ProductDetail',
                params: { productId: product.id }
              })
            })
          }
        })
      }
      .columnsTemplate('1fr 1fr')  // 2列布局
    }
  }
}
```

---

#### 3. ImageSwiperPreview.ets - 图片轮播组件

**文件路径**: `components/image/ImageSwiperPreview.ets`

```typescript
export interface imageSwiperType {
  ImageUrl: string  // 图片资源名称
}

@Component
export struct ImageSwiperPreview {
  @Prop imageSwiper: imageSwiperType[] = []
  
  build() {
    Swiper() {
      ForEach(this.imageSwiper, (item: imageSwiperType) => {
        Image($r(`app.media.${item.ImageUrl}`))
          .width('100%')
          .objectFit(ImageFit.Contain)
      })
    }
    .indicator(true)  // 显示指示器
  }
}
```

---

## 数据管理

### 1. constant.ets - 常量定义

**文件路径**: `utils/constant.ets`

```typescript
// 存储键名常量
export const CURRENT_USER = 'currentUser'        // 当前登录用户
export const USER_LIST = 'userList'              // 用户列表
export const CART_ITEMS = 'cartItems'            // 购物车商品
export const ORDER_LIST = 'orderList'            // 订单列表
export const POINTS_DATA = 'pointsData'          // 积分数据
export const USER_AVATAR = 'userAvatar'          // 用户头像
export const ADDRESS_LIST = 'addressList'        // 地址列表
```

**使用方式**:
```typescript
import { CURRENT_USER, CART_ITEMS } from '../../utils/constant'

@StorageLink(CURRENT_USER) currentUser: string = ''
@StorageLink(CART_ITEMS) cartItems: CartItem[] = []
```

---

### 2. productData.ets - 商品数据

**文件路径**: `utils/productData.ets`

#### 商品数据结构
```typescript
export interface ProductInfo {
  id: string           // 商品ID (如: P001, W001)
  name: string         // 商品名称
  description: string  // 商品描述
  price: number        // 商品价格
  imageUrl: string     // 商品图片资源名称
  category: string     // 商品分类
  stock: number        // 库存数量
  brand?: string       // 品牌
  sales?: number       // 销量
}
```

#### 商品分类
```typescript
export enum ProductCategory {
  PHONE = 'phone',           // 手机 (15款)
  WEARABLE = 'wearable',     // 穿戴 (12款)
  TABLET = 'tablet',         // 平板 (10款)
  LAPTOP = 'laptop',         // 笔记本 (13款)
  AUDIO = 'audio',           // 耳机音响 (15款)
  SMART_HOME = 'smart_home', // 智能家居 (15款)
  TRAVEL = 'travel',         // 出行车品 (10款)
  WHOLE_HOUSE = 'whole_house' // 全屋智能 (10款)
}
```

#### 商品数据（共100条）

**手机系列 (15款)**:
```typescript
{ id: 'P001', name: 'Mate 60 Pro', price: 6999, imageUrl: 'product_phone_mate60pro', category: 'phone' }
{ id: 'P002', name: 'Mate X5', price: 12999, imageUrl: 'product_phone_matex5', category: 'phone' }
{ id: 'P003', name: 'P60 Pro', price: 5988, imageUrl: 'product_phone_p60pro', category: 'phone' }
// ... 共15款
```

**穿戴设备 (12款)**:
```typescript
{ id: 'W001', name: 'WATCH 4 Pro', price: 3999, imageUrl: 'product_watch_4pro', category: 'wearable' }
{ id: 'W002', name: 'WATCH GT 4', price: 1688, imageUrl: 'product_watch_gt4', category: 'wearable' }
// ... 共12款
```

**平板系列 (10款)**:
```typescript
{ id: 'T001', name: 'MatePad Pro 13.2', price: 5999, imageUrl: 'product_tablet_matepadpro132', category: 'tablet' }
// ... 共10款
```

**笔记本系列 (13款)**:
```typescript
{ id: 'L001', name: 'MateBook X Pro', price: 10999, imageUrl: 'product_laptop_matebookxpro', category: 'laptop' }
// ... 共13款
```

**耳机音响 (15款)**:
```typescript
{ id: 'A001', name: 'FreeBuds Pro 3', price: 1499, imageUrl: 'product_audio_freebudspro3', category: 'audio' }
{ id: 'A002', name: 'FreeBuds 5', price: 799, imageUrl: 'product_audio_freebuds5', category: 'audio' }
{ id: 'A008', name: 'Sound X', price: 2999, imageUrl: 'product_audio_soundx', category: 'audio' }
// ... 共15款
```

**智能家居 (15款)**:
```typescript
{ id: 'H001', name: '智选空调 1.5匹', price: 2999, imageUrl: 'product_home_airconditioner', category: 'smart_home' }
{ id: 'H004', name: '智选电视 75英寸', price: 6999, imageUrl: 'product_home_tv75', category: 'smart_home' }
{ id: 'H007', name: '智选台灯', price: 399, imageUrl: 'product_home_desklamp', category: 'smart_home' }
{ id: 'H009', name: '智选摄像头', price: 299, imageUrl: 'product_home_camera', category: 'smart_home' }
// ... 共15款
```

**出行车品 (10款)**:
```typescript
{ id: 'C001', name: '车载无线充电器', price: 199, imageUrl: 'product_car_wirelesscharger', category: 'travel' }
{ id: 'C002', name: '车载充电器', price: 99, imageUrl: 'product_car_charger', category: 'travel' }
{ id: 'C008', name: '车载冰箱', price: 1299, imageUrl: 'product_car_fridge', category: 'travel' }
// ... 共10款
```

**全屋智能 (10款)**:
```typescript
{ id: 'S002', name: '智能开关面板', price: 299, imageUrl: 'product_smart_switch', category: 'whole_house' }
{ id: 'S005', name: '智能门铃', price: 599, imageUrl: 'product_smart_doorbell', category: 'whole_house' }
{ id: 'S006', name: '智能网关', price: 299, imageUrl: 'product_smart_gateway', category: 'whole_house' }
// ... 共10款
```

#### 工具方法
```typescript
// 按分类获取商品
getProductsByCategory(category: string): ProductInfo[]

// 按ID获取商品
getProductById(id: string): ProductInfo | null

// 搜索商品
searchProducts(keyword: string): ProductInfo[]

// 随机获取商品（用于好物精选）
getRandomProducts(count: number = 20): ProductInfo[]

// 获取热销商品
getHotProducts(count: number = 20): ProductInfo[]
```

---

## 资源管理

### media文件夹图片资源分析

**文件路径**: `entry/src/main/resources/base/media/`

#### 已使用的资源（42个）

**轮播图 (5个)**:
- ✅ banner01.png
- ✅ banner02.png
- ✅ banner03.png
- ✅ banner04.png
- ✅ banner05.png

**分类图标 (3个)**:
- ✅ classify01.png
- ✅ classify02.png
- ✅ classify03.png

**订单图标 (5个)**:
- ✅ ic_order_pending_payment.svg (待付款)
- ✅ ic_order_pending_delivery.svg (待发货)
- ✅ ic_order_recycling.svg (待收货)
- ✅ ic_order_pending_review.svg (待评价)
- ✅ ic_order_refunding.svg (退换/售后)

**服务图标 (5个)**:
- ✅ ic_service_official.svg (官方售后)
- ✅ ic_service_store.svg (服务商店)
- ✅ ic_service_trade.svg (保值换新)
- ✅ ic_service_repair.svg (我要维修)
- ✅ ic_shopping_code.svg (价保申请)

**公共图标 (13个)**:
- ✅ ic_public_home_filled.svg (首页)
- ✅ ic_public_view_grid.svg (分类)
- ✅ ic_public_appstore.svg (购物车)
- ✅ ic_public_arrow_right.svg (右箭头)
- ✅ ic_public_back.svg (返回)
- ✅ ic_public_backtotop.svg (返回顶部)
- ✅ ic_public_comments.svg (消息)
- ✅ ic_public_search.svg (搜索)
- ✅ ic_public_settings.svg (设置)
- ✅ ic_coupon.svg (优惠券)
- ✅ ic_points.svg (积分)
- ✅ arrow_down_filling.svg (下箭头)
- ✅ arrow_up_filling.svg (上箭头)

**其他图标 (11个)**:
- ✅ ic_header_logo.png (华为Logo)
- ✅ logo_red.png (红色Logo)
- ✅ convemptyCart.png (空购物车)
- ✅ hot_recommend_wap.png (热门推荐)
- ✅ recommend01.png (推荐商品)
- ✅ delete.svg (删除)
- ✅ refresh.svg (刷新)
- ✅ ic_wechat.svg (微信支付)
- ✅ ic_alipay.svg (支付宝)
- ✅ car.png (商品图片)
- ✅ ic_public_contacts.svg (我的)
- ✅ ic_public_timer.svg (发现)

**商品图片 (3个直接使用)**:
- ✅ product_audio_freebuds5.png
- ✅ product_audio_freebudspro3.png
- ✅ product_audio_soundx.png

---

#### ❌ 未使用的资源（51个）

**未使用的分类图标 (17个)**:
- ❌ classify04.png ~ classify020.png (17个文件)

**未使用的商品图片 (30个)**:

手机类 (未直接引用):
- ❌ product_phone_mate50pro.png
- ❌ product_phone_nova11pro.png
- ❌ product_phone_p50pocket.png
- ❌ product_phone_mate40pro.png
- ❌ product_phone_nova10pro.png
- ❌ product_phone_p40proplus.png
- ❌ product_phone_mate30pro.png
- ❌ product_phone_nova9pro.png
- ❌ product_phone_mate20x.png
- ❌ product_phone_nova8pro.png
- ❌ product_phone_p30pro.png

穿戴类:
- ❌ product_band_8.png
- ❌ product_watch_ultimate.png
- ❌ product_watch_3.png
- ❌ product_watch_gt3pro.png
- ❌ product_band_7.png
- ❌ product_watch_gtrunner.png
- ❌ product_watch_kids4pro.png
- ❌