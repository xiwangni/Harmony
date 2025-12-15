/**
 * 文件名：httpRequest.ets
 * 功能说明：HTTP网络请求封装类
 * 
 * 这是整个应用的网络请求核心模块，基于 Axios 进行二次封装：
 * 1. 创建 Axios 实例，配置基础URL和超时时间
 * 2. 实现请求拦截器（添加token等）
 * 3. 实现响应拦截器（统一处理响应状态码）
 * 4. 封装 GET、POST、PUT、DELETE 请求方法
 * 5. 提供统一的请求入口函数
 * 
 * 使用方式：
 * httpRequest({ url: '/posts', method: 'get' })
 */

// 导入 Axios 及相关类型
// AxiosError: Axios错误类型
// AxiosResponse: Axios响应类型
// InternalAxiosRequestConfig: Axios内部请求配置类型
import axios, { AxiosError, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios'

/**
 * baseURL：API基础地址
 * 说明：所有的请求URL都会自动拼接此基础地址
 * 示例：如果请求 url 为 '/posts'，实际请求地址为 'https://jsonplaceholder.typicode.com/posts'
 * 
 * jsonplaceholder.typicode.com 是一个免费的REST API测试服务
 */
const baseURL = 'https://jsonplaceholder.typicode.com'

/**
 * service：创建 Axios 实例
 * 
 * 配置说明：
 * - baseURL: 基础请求地址
 * - timeout: 请求超时时间，设置为10分钟（10 * 60 * 1000 毫秒）
 * 
 * 为什么要创建实例：
 * - 可以为不同的API服务创建不同的实例
 * - 每个实例可以有独立的配置
 * - 便于管理和维护
 */
const service = axios.create({
  baseURL, // 等同于 baseURL: baseURL
  timeout: 10 * 60 * 1000 // 10分钟超时
})

/**
 * codeMapType 接口：定义错误码处理函数的类型
 * 
 * 说明：每个状态码对应一个处理函数
 * 函数参数 msg 是错误消息字符串
 */
interface codeMapType {
  '100': (msg: string) => void  // 一般错误
  '120': (msg: string) => void  // 登录失效
  '130': (msg: string) => void  // 无权访问
  '401': (msg: string) => void  // Token异常
  '403': (msg: string) => void  // 无权限
}

/**
 * codeMap：错误码映射表
 * 
 * 作用：根据不同的错误码执行不同的处理逻辑
 * 
 * 常见场景：
 * - 401: Token失效，跳转到登录页
 * - 403: 权限不足，提示用户
 * - 120: 单点登录失效，重新登录
 * - 130: 无访问权限，提示或跳转
 * - 100: 一般业务错误，显示错误信息
 * 
 * 目前所有处理函数都是空的，实际项目中需要补充具体逻辑
 */
const codeMap: codeMapType = {
  '401': (msg: string) => { 
    // 处理token异常
    // 示例：跳转到登录页
    // router.pushUrl({ url: 'pages/login/Login' })
  },
  '403': (msg: string) => { 
    // 接口无权限
    // 示例：显示提示信息
    // promptAction.showToast({ message: '您没有权限访问此功能' })
  },
  '120': (msg: string) => { 
    // 单点登录：登录失效
    // 示例：清除登录信息并跳转到登录页
  },
  '130': (msg: string) => { 
    // 无权访问
    // 示例：显示提示或跳转到无权限页面
  },
  '100': (msg: string) => { 
    // 一般错误
    // 示例：显示错误提示
    // promptAction.showToast({ message: msg })
  }
}

/**
 * 请求拦截器
 * 
 * 作用：在请求发送前对请求进行处理
 * 
 * 执行时机：
 * - 每次发送请求之前都会执行
 * - 可以修改请求配置，如添加token、修改请求头等
 * 
 * 参数说明：
 * - config: 请求配置对象
 * 
 * 两个回调函数：
 * - 第一个（成功回调）：请求配置正常时执行
 * - 第二个（失败回调）：请求配置出错时执行
 */
service.interceptors.request.use(
  /**
   * 成功回调：处理请求配置
   * @param config - Axios请求配置对象
   * @returns 处理后的配置对象
   */
  (config: InternalAxiosRequestConfig) => {
    /**
     * 获取token并放入请求头
     * 已注释，实际项目中需要启用
     * 
     * 流程说明：
     * 1. 从Cookie或本地存储中获取token
     * 2. 如果token存在，添加到请求头
     * 3. 服务器会根据此token验证用户身份
     */
    // const token = Cookies.get(TOKEN)
    // token && (config.headers['token'] = token)
    
    // 返回配置对象，继续发送请求
    return config
  },
  /**
   * 失败回调：处理请求错误
   * @param error - Axios错误对象
   * @returns 返回一个被拒绝的Promise
   */
  (error: AxiosError) => {
    // 返回错误响应，触发catch处理
    return Promise.reject(error.response)
  }
)

/**
 * 响应拦截器
 * 
 * 作用：在收到响应后对响应数据进行处理
 * 
 * 执行时机：
 * - 每次收到服务器响应后都会执行
 * - 可以统一处理响应状态码、提取数据等
 * 
 * 两个回调函数：
 * - 第一个（成功回调）：响应状态码2xx时执行
 * - 第二个（失败回调）：响应状态码非2xx时执行
 */
service.interceptors.response.use(
  /**
   * 成功回调：处理响应数据
   * @param response - Axios响应对象
   * @returns 处理后的数据
   */
  (response: AxiosResponse): AxiosResponse => {
    /**
     * 统一处理业务状态码（已注释）
     * 
     * 流程说明：
     * 1. 从响应数据中提取业务状态码和消息
     * 2. 根据状态码查找对应的处理函数
     * 3. 如果找到处理函数，执行相应的错误处理
     * 
     * 示例数据结构：
     * {
     *   code: 401,
     *   msg: 'Token已过期',
     *   data: null
     * }
     */
    // const code: string = response.data.code.toString()
    // const msg: string = response.data.msg
    // Object(codeMap)[code] && Object(codeMap)[code](msg)
    
    // 直接返回响应数据（通常是response.data包含实际业务数据）
    return response.data
  },
  /**
   * 失败回调：处理响应错误
   * @param error - Axios错误对象
   * @returns 返回一个被拒绝的Promise
   * 
   * 说明：网络错误、超时等会触发此回调
   */
  (error: AxiosError) => {
    // 返回错误响应，触发catch处理
    return Promise.reject(error.response)
  }
)

/**
 * configType 接口：额外配置参数类型
 * @property params - URL查询参数
 */
interface configType {
  params: object
}

/**
 * RequestArgumentType 接口：请求参数类型
 * @property url - 请求地址
 * @property method - 请求方法（get/post/put/delete）
 * @property data - 请求数据（可选）
 * @property config - 额外配置（可选）
 */
interface RequestArgumentType {
  url: string,      // 请求URL
  method: string,   // 请求方法
  data?: object,    // 请求体数据（可选）
  config?: configType // 额外配置（可选）
}

/**
 * AxiosConfigType 接口：定义各种请求方法的类型
 * 
 * 说明：规范了每种HTTP方法的参数和返回值类型
 */
interface AxiosConfigType {
  get: (url: string, params: object) => Promise<AxiosResponse>
  post: (url: string, data: object, config: configType) => Promise<AxiosResponse>
  put: (url: string, data: object, config: configType) => Promise<AxiosResponse>
  delete: (url: string, data: object) => Promise<AxiosResponse>
}

/**
 * axiosConfig：请求类型配置对象
 * 
 * 说明：为每种HTTP方法提供具体实现
 */
const axiosConfig:AxiosConfigType = {
  /**
   * GET请求
   * @param url - 请求地址
   * @param params - URL查询参数
   * @returns Promise对象
   * 
   * 说明：GET请求通常用于获取数据
   * 参数会拼接到URL后面，例如：/posts?id=1&page=2
   */
  get: (url: string, params: object) => {
    // 打印调试信息（可以删除）
    console.log('2222', service.get(url, { params }))
    // 发送GET请求，params对象会被转换为URL查询字符串
    return service.get(url, { params })
  },
  
  /**
   * POST请求
   * @param url - 请求地址
   * @param data - 请求体数据
   * @param config - 额外配置（包含URL参数）
   * @returns Promise对象
   * 
   * 说明：POST请求通常用于创建或提交数据
   * 数据放在请求体中，不会显示在URL上
   */
  post: (url: string, data: object, config: configType) => {
    return service.post(url, data, {
      headers: {
        // 设置请求头，告诉服务器发送的是JSON格式数据
        'Content-Type': 'application/json'
      },
      // config?.params 使用可选链，如果config不存在则为undefined
      params: config?.params
    })
  },
  
  /**
   * PUT请求
   * @param url - 请求地址
   * @param data - 请求体数据
   * @param config - 额外配置（包含URL参数）
   * @returns Promise对象
   * 
   * 说明：PUT请求通常用于更新数据
   */
  put: (url: string, data: object, config: configType) => {
    return service.put(url, data, {
      params: config?.params
    })
  },
  
  /**
   * DELETE请求
   * @param url - 请求地址
   * @param data - 请求参数
   * @returns Promise对象
   * 
   * 说明：DELETE请求通常用于删除数据
   * 这里将data作为URL参数传递
   */
  delete: (url: string, data: object) => {
    return service.delete(url, { params: data })
  }
}

/**
 * httpRequest：统一的请求入口函数
 * 
 * @param data - 请求参数对象
 * @returns Promise对象，包含响应数据
 * 
 * 作用：根据method字段动态调用对应的请求方法
 * 
 * 使用示例：
 * httpRequest({
 *   url: '/posts',
 *   method: 'get',
 *   data: { id: 1 }
 * })
 * 
 * 实现原理：
 * 1. Object(axiosConfig) 将axiosConfig转换为普通对象
 * 2. [data.method] 根据method值获取对应函数（如'get'获取get函数）
 * 3. 调用该函数并传入url、data、config参数
 * 4. data?.data || {} 如果data不存在则使用空对象
 * 5. data?.config || {} 如果config不存在则使用空对象
 */
const httpRequest = (data: RequestArgumentType): Promise<AxiosResponse> => {
  // 动态调用对应的请求方法
  return Object(axiosConfig)[data.method](data.url, data?.data || {}, data?.config || {})
}

// 导出httpRequest函数，供其他模块使用
export default httpRequest