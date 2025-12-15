/**
 * 文件名：productData.ets
 * 功能说明：商品数据管理
 * 
 * 这个文件集中管理所有商品信息，包括：
 * 1. 商品数据结构定义
 * 2. 商品列表数据
 * 3. 按分类获取商品的方法
 */

/**
 * 商品数据结构
 */
export interface ProductInfo {
  id: string           // 商品ID
  name: string         // 商品名称
  description: string  // 商品描述
  price: number        // 商品价格
  imageUrl: string     // 商品图片（资源名称）
  category: string     // 商品分类
  stock: number        // 库存数量
  brand?: string       // 品牌
  sales?: number       // 销量
}

/**
 * 商品分类枚举
 */
export enum ProductCategory {
  PHONE = 'phone',           // 手机
  WEARABLE = 'wearable',     // 穿戴
  TABLET = 'tablet',         // 平板
  LAPTOP = 'laptop',         // 笔记本
  AUDIO = 'audio',           // 耳机音响
  SMART_HOME = 'smart_home', // 智能家居
  TRAVEL = 'travel',         // 出行车品
  WHOLE_HOUSE = 'whole_house' // 全屋智能
}

/**
 * 分类显示名称映射
 */
export const CATEGORY_NAMES: Record<string, string> = {
  'phone': '手机',
  'wearable': '穿戴',
  'tablet': '平板',
  'laptop': '笔记本',
  'audio': '耳机音响',
  'smart_home': '智能家居',
  'travel': '出行车品',
  'whole_house': '全屋智能'
}

/**
 * 商品列表数据 - 共100条商品
 * 
 * 使用说明：
 * 1. 修改商品信息：直接编辑下面的数组
 * 2. 添加新商品：在数组中添加新的对象
 * 3. 删除商品：从数组中删除对应对象
 * 4. 更改图片：修改imageUrl字段，图片放在 entry/src/main/resources/base/media/ 目录（直接放在media下，不要子文件夹）
 */
export const PRODUCT_LIST: ProductInfo[] = [
  // ========== 手机系列 (15款) ==========
  { id: 'P001', name: 'Mate 60 Pro', description: '卫星通信|鸿蒙4.0|超光变镜头', price: 6999, imageUrl: 'product_phone_mate60pro', category: 'phone', stock: 100, brand: '华为', sales: 5280 },
  { id: 'P002', name: 'Mate X5', description: '折叠旗舰|极致纤薄|双向北斗卫星', price: 12999, imageUrl: 'product_phone_matex5', category: 'phone', stock: 50, brand: '华为', sales: 1520 },
  { id: 'P003', name: 'P60 Pro', description: 'XMAGE影像|超聚光夜视|鸿蒙3.1', price: 5988, imageUrl: 'product_phone_p60pro', category: 'phone', stock: 80, brand: '华为', sales: 4100 },
  { id: 'P004', name: 'nova 12', description: '前置6000万追焦双摄|100W快充', price: 2999, imageUrl: 'product_phone_nova12', category: 'phone', stock: 120, brand: '华为', sales: 8900 },
  { id: 'P005', name: 'Mate 50 Pro', description: '应急模式|超光变XMAGE影像', price: 5999, imageUrl: 'product_phone_mate50pro', category: 'phone', stock: 90, brand: '华为', sales: 3200 },
  { id: 'P006', name: 'nova 11 Pro', description: '前置双摄|鸿蒙3.0|66W快充', price: 3499, imageUrl: 'product_phone_nova11pro', category: 'phone', stock: 110, brand: '华为', sales: 6700 },
  { id: 'P007', name: 'P50 Pocket', description: '竖向折叠|全新配色|鸿蒙系统', price: 5988, imageUrl: 'product_phone_p50pocket', category: 'phone', stock: 60, brand: '华为', sales: 2100 },
  { id: 'P008', name: 'Mate 40 Pro', description: '麒麟9000|超感知徕卡影像', price: 6499, imageUrl: 'product_phone_mate40pro', category: 'phone', stock: 70, brand: '华为', sales: 4500 },
  { id: 'P009', name: 'nova 10 Pro', description: '前置6000万|100W超级快充', price: 3699, imageUrl: 'product_phone_nova10pro', category: 'phone', stock: 100, brand: '华为', sales: 5600 },
  { id: 'P010', name: 'P40 Pro+', description: '徕卡五摄|10倍光学变焦', price: 7988, imageUrl: 'product_phone_p40proplus', category: 'phone', stock: 40, brand: '华为', sales: 1800 },
  { id: 'P011', name: 'Mate 30 Pro 5G', description: '环幕屏|超感光徕卡电影四摄', price: 5499, imageUrl: 'product_phone_mate30pro', category: 'phone', stock: 80, brand: '华为', sales: 3400 },
  { id: 'P012', name: 'nova 9 Pro', description: '前置双摄|100W超级快充', price: 3199, imageUrl: 'product_phone_nova9pro', category: 'phone', stock: 90, brand: '华为', sales: 4900 },
  { id: 'P013', name: 'Mate 20 X 5G', description: '7.2英寸大屏|石墨烯液冷散热', price: 4999, imageUrl: 'product_phone_mate20x', category: 'phone', stock: 50, brand: '华为', sales: 2300 },
  { id: 'P014', name: 'nova 8 Pro', description: '前置双摄|66W超级快充', price: 2899, imageUrl: 'product_phone_nova8pro', category: 'phone', stock: 100, brand: '华为', sales: 6200 },
  { id: 'P015', name: 'P30 Pro', description: '超感光徕卡四摄|50倍变焦', price: 3988, imageUrl: 'product_phone_p30pro', category: 'phone', stock: 60, brand: '华为', sales: 5100 },

  // ========== 穿戴设备 (12款) ==========
  { id: 'W001', name: 'WATCH 4 Pro', description: '全能健康管理|eSIM独立通话', price: 3999, imageUrl: 'product_watch_4pro', category: 'wearable', stock: 150, brand: '华为', sales: 4200 },
  { id: 'W002', name: 'WATCH GT 4', description: '超长续航|健康监测|时尚设计', price: 1688, imageUrl: 'product_watch_gt4', category: 'wearable', stock: 200, brand: '华为', sales: 8900 },
  { id: 'W003', name: 'WATCH FIT 3', description: '轻薄时尚|健康管理|长续航', price: 799, imageUrl: 'product_watch_fit3', category: 'wearable', stock: 300, brand: '华为', sales: 12000 },
  { id: 'W004', name: 'Band 8', description: '超长续航|全天候健康监测', price: 239, imageUrl: 'product_band_8', category: 'wearable', stock: 500, brand: '华为', sales: 25000 },
  { id: 'W005', name: 'WATCH Ultimate', description: '高端商务|钛金属表身|ECG心电', price: 5999, imageUrl: 'product_watch_ultimate', category: 'wearable', stock: 80, brand: '华为', sales: 1500 },
  { id: 'W006', name: 'WATCH 3', description: 'eSIM独立通话|3D曲面屏', price: 2599, imageUrl: 'product_watch_3', category: 'wearable', stock: 120, brand: '华为', sales: 3800 },
  { id: 'W007', name: 'WATCH GT 3 Pro', description: '钛金属表身|ECG心电图', price: 2488, imageUrl: 'product_watch_gt3pro', category: 'wearable', stock: 150, brand: '华为', sales: 5600 },
  { id: 'W008', name: 'Band 7', description: '全天候血氧监测|96种运动模式', price: 199, imageUrl: 'product_band_7', category: 'wearable', stock: 600, brand: '华为', sales: 18000 },
  { id: 'W009', name: 'WATCH GT Runner', description: '专业跑步手表|GPS双频定位', price: 2188, imageUrl: 'product_watch_gtrunner', category: 'wearable', stock: 100, brand: '华为', sales: 2900 },
  { id: 'W010', name: 'WATCH Kids 4 Pro', description: '儿童手表|高清视频通话|九重定位', price: 988, imageUrl: 'product_watch_kids4pro', category: 'wearable', stock: 200, brand: '华为', sales: 6700 },
  { id: 'W011', name: 'WATCH D', description: '血压手表|医疗级血压监测', price: 2988, imageUrl: 'product_watch_d', category: 'wearable', stock: 90, brand: '华为', sales: 3400 },
  { id: 'W012', name: 'Band 6', description: '全天候血氧监测|快充长续航', price: 229, imageUrl: 'product_band_6', category: 'wearable', stock: 400, brand: '华为', sales: 15000 },

  // ========== 平板系列 (10款) ==========
  { id: 'T001', name: 'MatePad Pro 13.2', description: '13.2英寸OLED|键盘套装|M-Pencil', price: 5999, imageUrl: 'product_tablet_matepadpro132', category: 'tablet', stock: 80, brand: '华为', sales: 2100 },
  { id: 'T002', name: 'MatePad 11', description: '11英寸全面屏|120Hz高刷|鸿蒙3', price: 2299, imageUrl: 'product_tablet_matepad11', category: 'tablet', stock: 100, brand: '华为', sales: 4500 },
  { id: 'T003', name: 'MatePad Pro 11', description: 'OLED原色屏|麒麟9000|M-Pencil', price: 3799, imageUrl: 'product_tablet_matepadpro11', category: 'tablet', stock: 90, brand: '华为', sales: 3200 },
  { id: 'T004', name: 'MatePad Air', description: '轻薄便携|11.5英寸|120Hz', price: 2799, imageUrl: 'product_tablet_matepadair', category: 'tablet', stock: 110, brand: '华为', sales: 3800 },
  { id: 'T005', name: 'MatePad SE', description: '10.4英寸|护眼大屏|教育学习', price: 1499, imageUrl: 'product_tablet_matepadse', category: 'tablet', stock: 150, brand: '华为', sales: 6700 },
  { id: 'T006', name: 'MatePad 10.4', description: '全面屏|哈曼卡顿调音|学习助手', price: 1899, imageUrl: 'product_tablet_matepad104', category: 'tablet', stock: 130, brand: '华为', sales: 5400 },
  { id: 'T007', name: 'MatePad Pro 12.6', description: '12.6英寸OLED|麒麟9000', price: 5299, imageUrl: 'product_tablet_matepadpro126', category: 'tablet', stock: 70, brand: '华为', sales: 1900 },
  { id: 'T008', name: 'MatePad Paper', description: '电子墨水屏|护眼阅读|手写批注', price: 2999, imageUrl: 'product_tablet_matepadpaper', category: 'tablet', stock: 60, brand: '华为', sales: 1200 },
  { id: 'T009', name: 'MatePad 10.8', description: '2K全面屏|影音娱乐|多屏协同', price: 2199, imageUrl: 'product_tablet_matepad108', category: 'tablet', stock: 100, brand: '华为', sales: 4100 },
  { id: 'T010', name: 'MatePad C5e', description: '儿童平板|家长管控|护眼模式', price: 1299, imageUrl: 'product_tablet_matepadc5e', category: 'tablet', stock: 120, brand: '华为', sales: 3600 },

  // ========== 笔记本系列 (13款) ==========
  { id: 'L001', name: 'MateBook X Pro', description: '14.2英寸3.1K触控屏|英特尔酷睿Ultra', price: 10999, imageUrl: 'product_laptop_matebookxpro', category: 'laptop', stock: 60, brand: '华为', sales: 1800 },
  { id: 'L002', name: 'MateBook 14', description: '14英寸2.5K触控屏|13代酷睿', price: 5499, imageUrl: 'product_laptop_matebook14', category: 'laptop', stock: 80, brand: '华为', sales: 3200 },
  { id: 'L003', name: 'MateBook 16', description: '16英寸2.5K全面屏|超大触控板', price: 6999, imageUrl: 'product_laptop_matebook16', category: 'laptop', stock: 70, brand: '华为', sales: 2500 },
  { id: 'L004', name: 'MateBook D 14', description: '14英寸全面屏|轻薄便携|长续航', price: 4299, imageUrl: 'product_laptop_matebookd14', category: 'laptop', stock: 100, brand: '华为', sales: 4800 },
  { id: 'L005', name: 'MateBook D 16', description: '16英寸大屏|锐龙处理器|双热管散热', price: 4799, imageUrl: 'product_laptop_matebookd16', category: 'laptop', stock: 90, brand: '华为', sales: 3900 },
  { id: 'L006', name: 'MateBook 13s', description: '13.9英寸3:2屏|触控屏|超薄本', price: 6299, imageUrl: 'product_laptop_matebook13s', category: 'laptop', stock: 70, brand: '华为', sales: 2100 },
  { id: 'L007', name: 'MateBook E', description: '二合一平板本|12.6英寸OLED', price: 4999, imageUrl: 'product_laptop_matebooke', category: 'laptop', stock: 60, brand: '华为', sales: 1700 },
  { id: 'L008', name: 'MateBook X', description: '13英寸3K触控屏|轻薄时尚', price: 7999, imageUrl: 'product_laptop_matebookx', category: 'laptop', stock: 50, brand: '华为', sales: 1500 },
  { id: 'L009', name: 'MateBook 14s', description: '14.2英寸2.5K触控屏|高性能', price: 6799, imageUrl: 'product_laptop_matebook14s', category: 'laptop', stock: 70, brand: '华为', sales: 2300 },
  { id: 'L010', name: 'MateBook 13', description: '13英寸2K全面屏|指纹电源二合一', price: 4999, imageUrl: 'product_laptop_matebook13', category: 'laptop', stock: 80, brand: '华为', sales: 3100 },
  { id: 'L011', name: 'MateBook B3-520', description: '商务本|安全加密|企业管理', price: 5599, imageUrl: 'product_laptop_matebookb3', category: 'laptop', stock: 60, brand: '华为', sales: 1200 },
  { id: 'L012', name: 'MateBook D 15', description: '15.6英寸全面屏|性价比之选', price: 3999, imageUrl: 'product_laptop_matebookd15', category: 'laptop', stock: 100, brand: '华为', sales: 5200 },
  { id: 'L013', name: 'MateStation X', description: '一体机|28.2英寸4K+触控屏', price: 13999, imageUrl: 'product_laptop_matestationx', category: 'laptop', stock: 40, brand: '华为', sales: 800 },

  // ========== 耳机音响 (15款) ==========
  { id: 'A001', name: 'FreeBuds Pro 3', description: '星闪连接|超感知空间音频|智慧动态降噪', price: 1499, imageUrl: 'product_audio_freebudspro3', category: 'audio', stock: 200, brand: '华为', sales: 8900 },
  { id: 'A002', name: 'FreeBuds 5', description: '半入耳式|超清通话|舒适佩戴', price: 799, imageUrl: 'product_audio_freebuds5', category: 'audio', stock: 250, brand: '华为', sales: 12000 },
  { id: 'A003', name: 'FreeBuds Pro 2', description: '纯净Hi-Res音质|智慧动态降噪3.0', price: 1199, imageUrl: 'product_audio_freebudspro2', category: 'audio', stock: 180, brand: '华为', sales: 7500 },
  { id: 'A004', name: 'FreeBuds SE 2', description: '入门级TWS|长续航|清晰通话', price: 199, imageUrl: 'product_audio_freebudsse2', category: 'audio', stock: 400, brand: '华为', sales: 18000 },
  { id: 'A005', name: 'FreeBuds 4', description: '开放式主动降噪|舒适佩戴', price: 699, imageUrl: 'product_audio_freebuds4', category: 'audio', stock: 220, brand: '华为', sales: 9800 },
  { id: 'A006', name: 'FreeBuds Lipstick', description: '口红造型|双色设计|高音质', price: 999, imageUrl: 'product_audio_freebudslipstick', category: 'audio', stock: 150, brand: '华为', sales: 5600 },
  { id: 'A007', name: 'FreeLace Pro 2', description: '颈挂式|主动降噪|磁吸设计', price: 599, imageUrl: 'product_audio_freelacepro2', category: 'audio', stock: 180, brand: '华为', sales: 4200 },
  { id: 'A008', name: 'Sound X', description: '帝瓦雷联合设计|Hi-Fi音质|智能音箱', price: 2999, imageUrl: 'product_audio_soundx', category: 'audio', stock: 80, brand: '华为', sales: 2100 },
  { id: 'A009', name: 'Sound Joy', description: '便携音箱|双低音|IP67防护', price: 799, imageUrl: 'product_audio_soundjoy', category: 'audio', stock: 150, brand: '华为', sales: 3800 },
  { id: 'A010', name: 'AI音箱 2', description: '小艺智能助手|红外遥控|智能家居', price: 399, imageUrl: 'product_audio_aispeaker2', category: 'audio', stock: 200, brand: '华为', sales: 6700 },
  { id: 'A011', name: 'FreeBuds Studio', description: '头戴式|智慧动态降噪|40mm大单元', price: 1999, imageUrl: 'product_audio_freebudsstudio', category: 'audio', stock: 100, brand: '华为', sales: 2800 },
  { id: 'A012', name: 'FreeLace', description: '颈挂式|快充长续航|磁吸开关', price: 399, imageUrl: 'product_audio_freelace', category: 'audio', stock: 220, brand: '华为', sales: 7200 },
  { id: 'A013', name: 'Sound', description: '智能音箱|360度全向发声', price: 599, imageUrl: 'product_audio_sound', category: 'audio', stock: 150, brand: '华为', sales: 4500 },
  { id: 'A014', name: 'FreeBuds Pro', description: '智慧动态降噪|超清通话', price: 999, imageUrl: 'product_audio_freebudspro', category: 'audio', stock: 180, brand: '华为', sales: 8100 },
  { id: 'A015', name: 'FreeBuds 3', description: '半开放式|骨声纹识别', price: 799, imageUrl: 'product_audio_freebuds3', category: 'audio', stock: 200, brand: '华为', sales: 6900 },

  // ========== 智能家居 (15款) ==========
  { id: 'H001', name: '智选空调 1.5匹', description: '变频节能|AI控温|鸿蒙智联', price: 2999, imageUrl: 'product_home_airconditioner', category: 'smart_home', stock: 100, brand: '华为智选', sales: 3200 },
  { id: 'H002', name: '智选冰箱 十字对开门', description: '500L大容量|变频节能|智慧保鲜', price: 4999, imageUrl: 'product_home_refrigerator', category: 'smart_home', stock: 60, brand: '华为智选', sales: 1800 },
  { id: 'H003', name: '智选洗衣机 10kg', description: '变频直驱|智慧洗护|除菌率99.9%', price: 2499, imageUrl: 'product_home_washer', category: 'smart_home', stock: 80, brand: '华为智选', sales: 2600 },
  { id: 'H004', name: '智选电视 75英寸', description: '4K超高清|120Hz|鸿蒙OS', price: 6999, imageUrl: 'product_home_tv75', category: 'smart_home', stock: 50, brand: '华为智选', sales: 1500 },
  { id: 'H005', name: '智选扫地机器人', description: 'LDS激光导航|5200Pa大吸力|自动集尘', price: 2999, imageUrl: 'product_home_robotvacuum', category: 'smart_home', stock: 90, brand: '华为智选', sales: 4100 },
  { id: 'H006', name: '智选空气净化器', description: 'HEPA滤网|除甲醛|智能监测', price: 1299, imageUrl: 'product_home_airpurifier', category: 'smart_home', stock: 120, brand: '华为智选', sales: 5600 },
  { id: 'H007', name: '智选台灯', description: '护眼|色温可调|App控制', price: 399, imageUrl: 'product_home_desklamp', category: 'smart_home', stock: 200, brand: '华为智选', sales: 8900 },
  { id: 'H008', name: '智选智能门锁', description: '3D人脸识别|指纹解锁|远程管理', price: 1999, imageUrl: 'product_home_smartlock', category: 'smart_home', stock: 80, brand: '华为智选', sales: 3400 },
  { id: 'H009', name: '智选摄像头', description: '2K高清|360度旋转|AI人形检测', price: 299, imageUrl: 'product_home_camera', category: 'smart_home', stock: 150, brand: '华为智选', sales: 7200 },
  { id: 'H010', name: '智选智能插座', description: '远程控制|定时开关|能耗统计', price: 79, imageUrl: 'product_home_smartplug', category: 'smart_home', stock: 300, brand: '华为智选', sales: 15000 },
  { id: 'H011', name: '智选加湿器', description: '4L大容量|静音|恒湿控制', price: 399, imageUrl: 'product_home_humidifier', category: 'smart_home', stock: 150, brand: '华为智选', sales: 6100 },
  { id: 'H012', name: '智选电暖器', description: '快速制热|恒温|远程控制', price: 699, imageUrl: 'product_home_heater', category: 'smart_home', stock: 100, brand: '华为智选', sales: 3800 },
  { id: 'H013', name: '智选电风扇', description: '直流变频|静音|空气循环', price: 599, imageUrl: 'product_home_fan', category: 'smart_home', stock: 130, brand: '华为智选', sales: 4900 },
  { id: 'H014', name: '智选热水器', description: '60L|恒温|速热|节能', price: 1999, imageUrl: 'product_home_waterheater', category: 'smart_home', stock: 70, brand: '华为智选', sales: 2300 },
  { id: 'H015', name: '智选电饭煲', description: 'IH加热|24小时预约|多种烹饪模式', price: 599, imageUrl: 'product_home_ricecooker', category: 'smart_home', stock: 150, brand: '华为智选', sales: 5400 },

  // ========== 出行车品 (10款) ==========
  { id: 'C001', name: '车载无线充电器', description: '15W快充|自动感应|稳固夹持', price: 199, imageUrl: 'product_car_wirelesscharger', category: 'travel', stock: 200, brand: '华为', sales: 6700 },
  { id: 'C002', name: '车载充电器', description: '双口快充|66W超级快充|智能分配', price: 99, imageUrl: 'product_car_charger', category: 'travel', stock: 300, brand: '华为', sales: 12000 },
  { id: 'C003', name: '行车记录仪', description: '2K高清|前后双录|停车监控', price: 599, imageUrl: 'product_car_dashcam', category: 'travel', stock: 150, brand: '华为智选', sales: 4200 },
  { id: 'C004', name: '车载空气净化器', description: '除甲醛|除PM2.5|负离子', price: 399, imageUrl: 'product_car_airpurifier', category: 'travel', stock: 120, brand: '华为智选', sales: 3100 },
  { id: 'C005', name: '车载HUD抬头显示', description: '全彩投影|导航显示|OBD数据', price: 999, imageUrl: 'product_car_hud', category: 'travel', stock: 80, brand: '华为智选', sales: 1900 },
  { id: 'C006', name: '车载蓝牙音响', description: '高保真|免提通话|NFC连接', price: 299, imageUrl: 'product_car_bluetooth', category: 'travel', stock: 150, brand: '华为', sales: 5600 },
  { id: 'C007', name: '智能车载支架', description: '电动夹臂|无线充电|语音控制', price: 299, imageUrl: 'product_car_holder', category: 'travel', stock: 180, brand: '华为智选', sales: 7800 },
  { id: 'C008', name: '车载冰箱', description: '12L容量|制冷制热|车家两用', price: 1299, imageUrl: 'product_car_fridge', category: 'travel', stock: 60, brand: '华为智选', sales: 1500 },
  { id: 'C009', name: '胎压监测系统', description: '实时监测|高温报警|App查看', price: 399, imageUrl: 'product_car_tpms', category: 'travel', stock: 100, brand: '华为智选', sales: 2800 },
  { id: 'C010', name: '车载吸尘器', description: '无线|大吸力|干湿两用', price: 299, imageUrl: 'product_car_vacuum', category: 'travel', stock: 130, brand: '华为智选', sales: 4500 },

  // ========== 全屋智能 (10款) ==========
  { id: 'S001', name: '全屋智能主机', description: '鸿蒙OS|语音控制|场景联动', price: 3999, imageUrl: 'product_smart_hub', category: 'whole_house', stock: 60, brand: '华为', sales: 1200 },
  { id: 'S002', name: '智能开关面板', description: '触控|语音控制|场景按键', price: 299, imageUrl: 'product_smart_switch', category: 'whole_house', stock: 200, brand: '华为智选', sales: 5600 },
  { id: 'S003', name: '智能窗帘电机', description: '静音|定时|光感自动', price: 899, imageUrl: 'product_smart_curtain', category: 'whole_house', stock: 100, brand: '华为智选', sales: 2800 },
  { id: 'S004', name: '智能灯带', description: '1600万色|音乐律动|App控制', price: 199, imageUrl: 'product_smart_lightstrip', category: 'whole_house', stock: 180, brand: '华为智选', sales: 6700 },
  { id: 'S005', name: '智能门铃', description: '可视|AI人脸识别|云存储', price: 599, imageUrl: 'product_smart_doorbell', category: 'whole_house', stock: 120, brand: '华为智选', sales: 3400 },
  { id: 'S006', name: '智能网关', description: 'Zigbee|鸿蒙智联|设备中枢', price: 299, imageUrl: 'product_smart_gateway', category: 'whole_house', stock: 150, brand: '华为', sales: 4900 },
  { id: 'S007', name: '智能传感器套装', description: '门窗|人体|温湿度|烟雾', price: 399, imageUrl: 'product_smart_sensors', category: 'whole_house', stock: 130, brand: '华为智选', sales: 4200 },
  { id: 'S008', name: '智能晾衣机', description: '电动升降|烘干|消毒|照明', price: 2999, imageUrl: 'product_smart_dryer', category: 'whole_house', stock: 50, brand: '华为智选', sales: 1100 },
  { id: 'S009', name: '智能马桶盖', description: '即热式|抗菌|自动开合', price: 1999, imageUrl: 'product_smart_toilet', category: 'whole_house', stock: 70, brand: '华为智选', sales: 1800 },
  { id: 'S010', name: '智能新风系统', description: '全热交换|PM2.5过滤|静音', price: 5999, imageUrl: 'product_smart_ventilation', category: 'whole_house', stock: 40, brand: '华为智选', sales: 800 }
]

/**
 * 根据分类获取商品列表
 * @param category 商品分类
 * @returns 对应分类的商品列表
 */
export function getProductsByCategory(category: string): ProductInfo[] {
  if (!category || category === 'all') {
    return PRODUCT_LIST
  }
  return PRODUCT_LIST.filter(product => product.category === category)
}

/**
 * 根据ID获取商品详情
 * @param id 商品ID
 * @returns 商品详情对象，找不到返回null
 */
export function getProductById(id: string): ProductInfo | null {
  const product = PRODUCT_LIST.find(p => p.id === id)
  return product || null
}

/**
 * 搜索商品
 * @param keyword 搜索关键字
 * @returns 匹配的商品列表
 */
export function searchProducts(keyword: string): ProductInfo[] {
  const lowerKeyword = keyword.toLowerCase()
  return PRODUCT_LIST.filter(product => 
    product.name.toLowerCase().includes(lowerKeyword) ||
    product.description.toLowerCase().includes(lowerKeyword)
  )
}

/**
 * 随机获取商品列表（用于好物精选）
 * @param count 获取数量
 * @returns 随机商品列表
 */
export function getRandomProducts(count: number = 20): ProductInfo[] {
  const shuffled = [...PRODUCT_LIST].sort(() => Math.random() - 0.5)
  return shuffled.slice(0, count)
}

/**
 * 获取热销商品
 * @param count 获取数量
 * @returns 按销量排序的商品列表
 */
export function getHotProducts(count: number = 20): ProductInfo[] {
  return [...PRODUCT_LIST]
    .sort((a, b) => (b.sales || 0) - (a.sales || 0))
    .slice(0, count)
}
