/**
 * 文件名：EntryBackupAbility.ets
 * 功能说明：应用数据备份与恢复能力类
 * 
 * EntryBackupAbility 负责应用数据的备份和恢复功能：
 * 1. 数据备份：当用户触发备份操作时，保存应用数据
 * 2. 数据恢复：当用户恢复数据时，将备份的数据还原到应用中
 * 
 * 使用场景：
 * - 用户更换新设备
 * - 用户卸载后重新安装应用
 * - 用户需要恢复到之前的数据状态
 */

// 导入性能分析工具包中的日志模块
import { hilog } from '@kit.PerformanceAnalysisKit';
// 导入核心文件工具包，提供备份扩展能力和应用版本信息
import { BackupExtensionAbility, BundleVersion } from '@kit.CoreFileKit';

/**
 * EntryBackupAbility 类：应用备份恢复能力
 * 继承自 BackupExtensionAbility，是 HarmonyOS 提供的备份扩展能力基类
 */
export default class EntryBackupAbility extends BackupExtensionAbility {
  /**
   * onBackup 方法：执行数据备份操作
   * 使用 async 关键字，因为备份可能是异步操作
   * 
   * 作用：
   * - 系统触发备份时会调用此方法
   * - 在此方法中实现应用数据的备份逻辑
   * 
   * 实现建议：
   * - 可以将用户数据、配置信息、数据库等保存到备份目录
   * - 应该只备份用户数据，不备份缓存等临时数据
   */
  async onBackup() {
    // 记录备份成功的日志
    hilog.info(0x0000, 'testTag', 'onBackup ok');
    
    /**
     * 在这里应该添加实际的备份逻辑，例如：
     * 1. 获取需要备份的数据
     * 2. 将数据序列化（如转换为JSON）
     * 3. 保存到系统指定的备份目录
     */
  }

  /**
   * onRestore 方法：执行数据恢复操作
   * @param bundleVersion - 应用包的版本信息，包含版本号、版本名称等
   * 使用 async 关键字，因为恢复可能是异步操作
   * 
   * 作用：
   * - 系统触发恢复时会调用此方法
   * - 在此方法中实现应用数据的恢复逻辑
   * 
   * 参数说明：
   * - bundleVersion.code: 版本号（数字）
   * - bundleVersion.name: 版本名称（字符串）
   * 
   * 实现建议：
   * - 需要检查备份数据的版本是否兼容当前应用版本
   * - 读取备份目录中的数据并恢复到应用中
   * - 如果数据格式发生变化，需要做数据迁移处理
   */
  async onRestore(bundleVersion: BundleVersion) {
    // 记录恢复成功的日志，并输出应用版本信息
    // JSON.stringify 将版本对象转换为字符串方便查看
    hilog.info(0x0000, 'testTag', 'onRestore ok %{public}s', JSON.stringify(bundleVersion));
    
    /**
     * 在这里应该添加实际的恢复逻辑，例如：
     * 1. 从备份目录读取数据
     * 2. 反序列化数据（如解析JSON）
     * 3. 根据版本号判断是否需要数据迁移
     * 4. 将数据恢复到应用中
     */
  }
}