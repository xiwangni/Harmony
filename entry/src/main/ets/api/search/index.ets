/**
 * 文件名：index.ets (search API模块)
 * 功能说明：搜索模块相关的API接口封装
 * 
 * 提供的接口：
 * 1. querySearchRanking() - 获取热门搜索排行榜数据
 */

/**
 * QuerySearchRankingType 接口：搜索排行榜单项数据类型
 * 
 * 说明：定义热门搜索榜单中每一项的数据结构
 * 
 * 属性说明：
 * @property mpOpenURL - 小程序打开链接
 * @property openURL - App客户端打开链接
 * @property photoURL - 展示图片URL
 * @property title - 显示标题
 * @property wapOpenURL - 移动网页打开链接
 * @property webOpenURL - PC网页打开链接
 */
interface QuerySearchRankingType {
  mpOpenURL: string;    // 小程序链接
  openURL: string;      // 客户端链接
  photoURL: string;     // 图片链接
  title: string;        // 标题文字
  wapOpenURL: string;   // 移动网页链接
  webOpenURL: string;   // PC网页链接
}

/**
 * IndexApi 类：搜索API接口类
 * 
 * 说明：使用静态方法，可直接通过类名调用
 * 调用方式：IndexApi.querySearchRanking()
 */
class IndexApi {
  /**
   * querySearchRanking 方法：获取热门搜索排行榜
   * 
   * @returns Promise<QuerySearchRankingType[]> - 返回Promise对象，包含排行榜数据数组
   * 
   * 作用：为搜索页面提供热门搜索推荐列表
   * 
   * 实现说明：
   * - 当前使用 Promise.resolve() 返回模拟数据
   * - 实际项目中应该从服务器获取实时的热门搜索数据
   * 
   * 数据内容：
   * - 包含10条热门搜索记录
   * - 涵盖华为商城的各类热门商品和活动
   * - 每条记录包含标题、图片和多个平台的链接
   */
  static querySearchRanking(): Promise<QuerySearchRankingType[]> {

    // 返回模拟的热门搜索排行榜数据
    return Promise.resolve([
      {
        // 第1条：原生鸿蒙之夜活动
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=RnActivity/index&isShowLayout=false&pn=eventsmp",
        "openURL": "vmall://com.vmall.client/home/activity?isShowLayout=false&pn=events",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241021195255站内渠道 热搜榜-280x280.jpg",
        "title": "原生鸿蒙之夜 19点正式开启",
        "wapOpenURL": "https://m.vmall.com/portal/activity/index.html?isShowLayout=false&pn=events",
        "webOpenURL": ""
      },
      {
        // 第2条：华为双11活动
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=RnActivity/index&isShowLayout=false&pn=huaweizoneMP",
        "openURL": "vmall://com.vmall.client/home/activity?isShowLayout=false&pn=huaweizone",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/2024101317401810.13双11.jpg",
        "title": "华为双11 智慧享好礼",
        "wapOpenURL": "https://m.vmall.com/portal/activity/index.html?isShowLayout=false&pn=huaweizone",
        "webOpenURL": ""
      },
      {
        // 第3条：WATCH GT 5手表新品
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=packageGoodsDetail/pages/goodsDetail?prdId=10086275328840",
        "openURL": "vmall://com.vmall.client/product/detail?prdId=10086275328840",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20240930172844站内渠道热搜榜-280x280.jpg",
        "title": "WATCH GT 5 新品上市",
        "wapOpenURL": "https://m.vmall.com/product/comdetail/index.html?prdId=10086275328840",
        "webOpenURL": ""
      },
      {
        // 第4条：FreeClip耳夹耳机促销
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=packageGoodsDetail/pages/goodsDetail?prdId=10086109448846",
        "openURL": "vmall://com.vmall.client/product/detail?prdId=10086109448846",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241016111811耳夹热搜榜280.jpg",
        "title": "FreeClip 耳夹耳机 优惠150元",
        "wapOpenURL": "https://m.vmall.com/product/comdetail/index.html?prdId=10086109448846",
        "webOpenURL": ""
      },
      {
        // 第5条：MatePad Pro 12.2平板
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=packageGoodsDetail/pages/goodsDetail?prdId=10086139444943",
        "openURL": "vmall://com.vmall.client/product/detail?prdId=10086139444943",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241018142520站内渠道 热搜榜-280x280.jpg",
        "title": "MatePad Pro 12.2 创作至美",
        "wapOpenURL": "https://m.vmall.com/product/comdetail/index.html?prdId=10086139444943",
        "webOpenURL": "https://www.vmall.com/product/comdetail/index.html?prdId=10086139444943"
      },
      {
        // 第6条：华为智选优惠活动
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=RnActivity/index&isShowLayout=false&pageId=101125864",
        "openURL": "vmall://com.vmall.client/home/activity?isShowLayout=false&pageId=101125864",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241016150057站内渠道 热搜榜-280x280.jpg",
        "title": "华为智选 好物至高直降2000元",
        "wapOpenURL": "https://m.vmall.com/portal/activity/index.html?isShowLayout=false&pageId=101125864",
        "webOpenURL": ""
      },
      {
        // 第7条：满减促销活动
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=RnActivity/index&isShowLayout=false&pageId=401135100",
        "openURL": "vmall://com.vmall.client/home/activity?isShowLayout=false&pageId=401135100",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241021181727站内渠道 热搜榜-280x280.jpg",
        "title": "每满300减50 爆款秒杀不只5折",
        "wapOpenURL": "https://m.vmall.com/portal/activity/index.html?isShowLayout=false&pageId=401135100",
        "webOpenURL": ""
      },
      {
        // 第8条：华为智慧屏促销
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=/packageGoodsDetail/pages/goodsDetail?prdId=10086343274417",
        "openURL": "vmall://com.vmall.client/product/detail?prdId=10086343274417",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241016162659站内渠道 热搜榜-280x280.jpg",
        "title": "华为智慧屏 4 SE 至高优惠800元",
        "wapOpenURL": "https://m.vmall.com/product/comdetail/index.html?prdId=10086343274417",
        "webOpenURL": ""
      },
      {
        // 第9条：阿根廷牛肉商品
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=packageRnShop/index&carrierCode=VMALL_SHMSEM",
        "openURL": "https://m.vmall.com/sc/shop/index.html?carrierCode=VMALL_SHMSEM",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20241008091428摩塞尔.jpg",
        "title": "阿根廷牛肉重磅回归",
        "wapOpenURL": "https://m.vmall.com/sc/shop/index.html?carrierCode=VMALL_SHMSEM",
        "webOpenURL": ""
      },
      {
        // 第10条：智界R7汽车
        "mpOpenURL": "https://mp.vmall.com/mp.html?pagename=RnActivity/index&isShowLayout=false&pn=hmzxmp",
        "openURL": "vmall://com.vmall.client/product/cardetail?prdId=10086197711933&sbomCode=50080100181266",
        "photoURL": "https://fss-cdn.vmall.com/bd_searchsyscloud_admin/searchmanagement/20240924110401站内渠道 热搜榜-280x280.png",
        "title": "智界 R7 鸿蒙智行首款轿跑SUV",
        "wapOpenURL": "https://m.vmall.com/product/cardetail/index.html?prdId=10086197711933&sbomCode=50080100181266",
        "webOpenURL": ""
      }
    ] as QuerySearchRankingType[] /* 类型断言，确保返回的数据符合 QuerySearchRankingType[] 类型 */)
  }
}

/**
 * 导出 IndexApi 类
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import IndexApi from '../api/search'
 */
export default IndexApi