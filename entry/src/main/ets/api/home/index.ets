/**
 * 文件名：index.ets (home API模块)
 * 功能说明：首页相关的API接口封装
 * 
 * 提供的接口：
 * 1. getList() - 获取首页列表数据
 * 2. getTipList() - 获取搜索提示列表
 */

// 导入 Axios 响应类型
import { AxiosResponse } from '@ohos/axios'
// 导入HTTP请求封装函数
import httpRequest from '../httpRequest'

/**
 * IndexApi 类：首页API接口类
 * 
 * 说明：使用静态方法，可以直接通过类名调用，无需实例化
 * 调用方式：IndexApi.getList()
 */
class IndexApi {
  /**
   * getList 方法：获取列表数据
   * 
   * @returns Promise<AxiosResponse> - 返回Promise对象，包含列表数据
   * 
   * 作用：从服务器获取首页需要展示的数据列表
   * 
   * 说明：
   * - static 关键字表示这是静态方法
   * - 可以直接通过 IndexApi.getList() 调用，不需要new一个实例
   * 
   * 使用示例：
   * IndexApi.getList().then(res => {
   *   console.log('获取到的数据：', res)
   * }).catch(err => {
   *   console.log('请求失败：', err)
   * })
   */
  static getList(): Promise<AxiosResponse> {
    // 调用httpRequest发送GET请求
    return httpRequest({
      url: '/posts',     // 请求地址：/posts（会自动拼接baseURL）
      method: 'get'      // 请求方法：GET
    })
  }

  /**
   * getTipList 方法：获取搜索提示列表
   * 
   * @returns Promise<string[]> - 返回Promise对象，包含字符串数组
   * 
   * 作用：为搜索页面提供"猜你想搜"的推荐关键词
   * 
   * 实现说明：
   * - 注释掉的代码是真实的网络请求
   * - 当前使用 Promise.resolve() 返回模拟数据
   * - 实际项目中应该启用网络请求代码
   * 
   * 为什么使用模拟数据：
   * - 后端接口可能还未开发完成
   * - 便于前端独立开发和测试
   * - 可以预览UI效果
   */
  static getTipList(): Promise<string[]> {
    /**
     * 真实的网络请求（已注释）
     * 
     * 说明：当后端接口准备好后，取消注释即可使用
     */
    // return httpRequest({
    //   url: '/get/tip/list',  // 请求地址
    //   method: 'get'          // 请求方法
    // })
    
    /**
     * 模拟数据
     * 
     * Promise.resolve() 返回一个立即成功的Promise
     * 参数是一个字符串数组，包含8个搜索提示关键词
     * 
     * 数据说明：这些都是华为商城的热门搜索词
     * - 华为Mate XT 非凡大师：华为折叠屏旗舰手机
     * - 耳机：音频设备类别
     * - 笔记本电脑：电脑类别
     * - MatePad Pro 13.2：华为平板产品
     * - 手表：智能穿戴设备
     * - 原生鸿蒙之夜：华为活动
     * - 手机：手机类别
     * - 眼镜：智能眼镜类别
     */
    return Promise.resolve([
      '华为Mate XT 非凡大师',
      '耳机',
      '笔记本电脑',
      'MatePad Pro 13.2',
      '手表',
      '原生鸿蒙之夜',
      '手机',
      '眼镜'
    ])
  }
}

/**
 * 导出 IndexApi 类
 * 
 * 说明：使用 export default，其他文件可以这样导入：
 * import IndexApi from '../api/home'
 */
export default IndexApi