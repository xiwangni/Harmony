/**
 * 文件名：type.ets (search模块类型定义)
 * 功能说明：定义搜索模块相关的数据类型
 * 
 * 说明：
 * - TypeScript/ArkTS 使用接口(interface)来定义数据结构
 * - 这样可以提供类型检查，避免数据错误
 */

/**
 * querySearchRankingType 接口：搜索排行榜数据类型
 * 
 * 说明：定义热门搜索榜单中每一项数据的结构
 * 
 * 使用场景：
 * - 搜索页面的"热门搜索"列表
 * - 每一项都包含标题、图片、多个平台的打开链接
 * 
 * 属性说明：
 * @property mpOpenURL - 小程序打开链接
 * @property openURL - 客户端打开链接（使用vmall://协议）
 * @property photoURL - 展示图片的URL地址
 * @property title - 标题文字，显示给用户看的内容
 * @property wapOpenURL - 移动端网页打开链接
 * @property webOpenURL - PC端网页打开链接
 * 
 * 为什么需要多个URL：
 * - 华为商城支持多个平台（App、小程序、移动网页、PC网页）
 * - 根据用户所在平台选择对应的链接打开
 * - 提供更好的跨平台体验
 */
export interface querySearchRankingType {
  mpOpenURL: string,   // 小程序打开链接（Mini Program）
  openURL: string,     // App客户端打开链接（使用vmall://自定义协议）
  photoURL: string,    // 图片URL地址
  title: string,       // 显示的标题
  wapOpenURL: string,  // WAP移动网页打开链接
  webOpenURL: string,  // Web PC网页打开链接
}