/**
 * 文件名：EntryAbility.ets
 * 功能说明：应用主入口能力（Ability）类，管理应用的生命周期
 * 
 * EntryAbility 是 HarmonyOS 应用的核心类，负责：
 * 1. 应用的创建、销毁
 * 2. 窗口的管理
 * 3. 应用前后台切换
 * 4. 数据持久化的初始化
 */

// 导入 HarmonyOS 能力工具包，用于应用生命周期管理
import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
// 导入性能分析工具包中的日志模块，用于记录应用运行日志
import { hilog } from '@kit.PerformanceAnalysisKit';
// 导入 ArkUI 工具包中的字体和窗口管理模块
import { font, window } from '@kit.ArkUI';
// 导入常量定义，用于数据持久化的键名
import { RECENT_SEARCH_LIST, USER_LIST, CURRENT_USER, CART_ITEMS, ADDRESS_LIST, ORDER_LIST, POINTS_DATA, COUPON_DATA, SHOPPING_CODE_DATA, USER_AVATAR } from '../utils/constant';

/**
 * EntryAbility 类：应用的入口能力
 * 继承自 UIAbility，是所有UI应用的基类
 */
export default class EntryAbility extends UIAbility {
  /**
   * onCreate 生命周期回调：应用首次创建时调用
   * @param want - 启动应用的意图信息，包含启动参数
   * @param launchParam - 应用启动参数，包含启动原因等信息
   * 
   * 作用：
   * - 这是应用生命周期的第一个回调
   * - 适合做一些应用级别的初始化工作
   */
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    // 记录应用创建的日志信息
    // 参数说明：0x0000是日志域，'testTag'是日志标签
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onCreate');
  }

  /**
   * onDestroy 生命周期回调：应用销毁时调用
   * 
   * 作用：
   * - 释放应用占用的资源
   * - 保存需要持久化的数据
   */
  onDestroy(): void {
    // 记录应用销毁的日志信息
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  /**
   * onWindowStageCreate 生命周期回调：窗口舞台创建时调用
   * @param windowStage - 窗口舞台对象，管理应用窗口
   * 
   * 作用：
   * - 这是加载页面的最佳时机
   * - 进行窗口相关的配置
   * - 初始化数据持久化
   */
  onWindowStageCreate(windowStage: window.WindowStage): void {
    // 主窗口已创建，为此能力设置主页面
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    /**
     * 加载应用的主页面
     * 参数1：'pages/Index' - 页面路径，指向主入口页面
     * 参数2：回调函数 - 页面加载完成后的处理
     */
    windowStage.loadContent('pages/Index', (err) => {
      // 检查页面是否加载失败
      if (err.code) {
        // 记录错误日志，使用 JSON.stringify 将错误对象转换为字符串
        // ?? '' 是空值合并运算符，如果stringify返回null则使用空字符串
        hilog.error(0x0000, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err) ?? '');
        return; // 加载失败，直接返回
      }
      // 页面加载成功，记录日志
      hilog.info(0x0000, 'testTag', 'Succeeded in loading the content.');

      /**
       * 初始化数据持久化
       * PersistentStorage：HarmonyOS 提供的持久化存储类
       * persistProp 方法：将数据持久化到本地存储
       * 参数1：RECENT_SEARCH_LIST - 存储键名（最近搜索列表）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：这样设置后，即使应用关闭，搜索记录也不会丢失
       */
      PersistentStorage.persistProp<string[]>(RECENT_SEARCH_LIST, [])
      
      /**
       * 初始化用户列表数据持久化
       * 参数1：USER_LIST - 存储键名（用户列表）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储用户注册的账号和密码信息
       * - 数据会持久化到本地，应用关闭后不会丢失
       * - 用于登录验证和密码找回功能
       */
      PersistentStorage.persistProp<object[]>(USER_LIST, [])
      
      /**
       * 初始化当前登录用户数据持久化
       * 参数1：CURRENT_USER - 存储键名（当前登录用户）
       * 参数2：'' - 默认值（空字符串）
       * 
       * 说明：
       * - 存储当前登录用户的手机号
       * - 为空表示未登录
       * - 有值表示已登录
       * - 用于个人中心等页面显示用户信息
       */
      PersistentStorage.persistProp<string>(CURRENT_USER, '')
      
      /**
       * 初始化购物车商品列表数据持久化
       * 参数1：CART_ITEMS - 存储键名（购物车商品列表）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储所有用户的购物车商品
       * - 每个商品通过 userId 关联到用户
       * - 退出登录不清空，下次登录还能看到
       * - 用于购物车页面显示商品列表
       */
      PersistentStorage.persistProp<object[]>(CART_ITEMS, [])
      
      /**
       * 初始化收货地址列表数据持久化
       * 参数1：ADDRESS_LIST - 存储键名（收货地址列表）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储所有用户的收货地址
       * - 每个地址通过 userId 关联到用户
       * - 支持多个地址，但只能有一个默认地址
       * - 用于订单确认页面选择收货地址
       */
      PersistentStorage.persistProp<object[]>(ADDRESS_LIST, [])
      
      /**
       * 初始化订单列表数据持久化
       * 参数1：ORDER_LIST - 存储键名（订单列表）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储所有用户的订单信息
       * - 每个订单通过 userId 关联到用户
       * - 包含订单状态：待付款、待收货、待评价等
       * - 用于订单列表页面展示订单
       */
      PersistentStorage.persistProp<object[]>(ORDER_LIST, [])
      
      /**
       * 初始化积分数据持久化
       * 参数1：POINTS_DATA - 存储键名（积分数据）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储用户的积分记录
       * - 购买商品后自动累积积分
       * - 积分金额 = 订单实付金额（取整）
       */
      PersistentStorage.persistProp<object[]>(POINTS_DATA, [])
      
      /**
       * 初始化优惠券数据持久化
       * 参数1：COUPON_DATA - 存储键名（优惠券数据）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储用户的优惠券信息
       * - 包含优惠券名称、金额、有效期等
       */
      PersistentStorage.persistProp<object[]>(COUPON_DATA, [])
      
      /**
       * 初始化优购码数据持久化
       * 参数1：SHOPPING_CODE_DATA - 存储键名（优购码数据）
       * 参数2：[] - 默认值（空数组）
       * 
       * 说明：
       * - 存储用户的优购码信息
       * - 包含优购码、金额、使用状态等
       */
      PersistentStorage.persistProp<object[]>(SHOPPING_CODE_DATA, [])
      
      /**
       * 初始化用户头像数据持久化
       * 参数1：USER_AVATAR - 存储键名（用户头像）
       * 参数2：{} - 默认值（空对象）
       * 
       * 说明：
       * - 存储用户ID到头像URL的映射
       * - 格式：{ '用户手机号': '头像URL' }
       * - 支持HTTP图片链接
       */
      PersistentStorage.persistProp<Record<string, string>>(USER_AVATAR, {})

      /**
       * 注册自定义图标字体
       * 已注释掉，可能因为字体文件路径变更或不需要
       * 
       * 功能说明：
       * - familyName: 字体家族名称，后续在代码中使用此名称引用字体
       * - familySrc: 字体文件路径，指向iconfont.ttf文件
       * 
       * 用途：使用iconfont可以像使用文字一样使用图标，方便且体积小
       */
      // font.registerFont({
      //   familyName: 'sysFont',
      //   familySrc: '/utils/font/iconfont.ttf'
      // })
    });
  }

  /**
   * onWindowStageDestroy 生命周期回调：窗口舞台销毁时调用
   * 
   * 作用：
   * - 主窗口已销毁，释放UI相关资源
   * - 清理窗口相关的监听器和资源
   */
  onWindowStageDestroy(): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  /**
   * onForeground 生命周期回调：应用切换到前台时调用
   * 
   * 作用：
   * - 应用从后台切换到前台（用户重新打开应用）
   * - 可以在这里恢复暂停的任务，刷新数据等
   */
  onForeground(): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onForeground');
  }

  /**
   * onBackground 生命周期回调：应用切换到后台时调用
   * 
   * 作用：
   * - 应用从前台切换到后台（用户按Home键或切换到其他应用）
   * - 可以在这里暂停正在进行的任务，保存数据等
   */
  onBackground(): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onBackground');
  }
}
