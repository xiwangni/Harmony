/**
 * 文件名：addressData.ets
 * 功能说明：中国省市县镇联动数据
 * 数据结构：省 → 市 → 区/县 → 街道/镇
 */

/**
 * 地区数据接口
 */
export interface RegionData {
  name: string        // 地区名称
  code: string        // 地区代码
  children?: RegionData[]  // 下级地区
}

/**
 * 中国省市区数据（简化版，实际项目应使用完整数据）
 */
export const chinaRegions: RegionData[] = [
  {
    name: '北京市',
    code: '110000',
    children: [
      {
        name: '市辖区',
        code: '110100',
        children: [
          { name: '东城区', code: '110101' },
          { name: '西城区', code: '110102' },
          { name: '朝阳区', code: '110105' },
          { name: '丰台区', code: '110106' },
          { name: '石景山区', code: '110107' },
          { name: '海淀区', code: '110108' },
          { name: '门头沟区', code: '110109' },
          { name: '房山区', code: '110111' },
          { name: '通州区', code: '110112' },
          { name: '顺义区', code: '110113' },
        ]
      }
    ]
  },
  {
    name: '广东省',
    code: '440000',
    children: [
      {
        name: '广州市',
        code: '440100',
        children: [
          { name: '荔湾区', code: '440103' },
          { name: '越秀区', code: '440104' },
          { name: '海珠区', code: '440105' },
          { name: '天河区', code: '440106' },
          { name: '白云区', code: '440111' },
          { name: '黄埔区', code: '440112' },
          { name: '番禺区', code: '440113' },
          { name: '花都区', code: '440114' },
          { name: '南沙区', code: '440115' },
        ]
      },
      {
        name: '深圳市',
        code: '440300',
        children: [
          { name: '罗湖区', code: '440303' },
          { name: '福田区', code: '440304' },
          { name: '南山区', code: '440305' },
          { name: '宝安区', code: '440306' },
          { name: '龙岗区', code: '440307' },
          { name: '盐田区', code: '440308' },
        ]
      },
      {
        name: '东莞市',
        code: '441900',
        children: [
          { name: '东城街道', code: '441900001' },
          { name: '南城街道', code: '441900002' },
          { name: '万江街道', code: '441900003' },
          { name: '莞城街道', code: '441900004' },
          { name: '石碣镇', code: '441900101' },
          { name: '石龙镇', code: '441900102' },
        ]
      }
    ]
  },
  {
    name: '上海市',
    code: '310000',
    children: [
      {
        name: '市辖区',
        code: '310100',
        children: [
          { name: '黄浦区', code: '310101' },
          { name: '徐汇区', code: '310104' },
          { name: '长宁区', code: '310105' },
          { name: '静安区', code: '310106' },
          { name: '普陀区', code: '310107' },
          { name: '虹口区', code: '310109' },
          { name: '杨浦区', code: '310110' },
        ]
      }
    ]
  },
  {
    name: '浙江省',
    code: '330000',
    children: [
      {
        name: '杭州市',
        code: '330100',
        children: [
          { name: '上城区', code: '330102' },
          { name: '下城区', code: '330103' },
          { name: '江干区', code: '330104' },
          { name: '拱墅区', code: '330105' },
          { name: '西湖区', code: '330106' },
          { name: '滨江区', code: '330108' },
        ]
      },
      {
        name: '宁波市',
        code: '330200',
        children: [
          { name: '海曙区', code: '330203' },
          { name: '江北区', code: '330205' },
          { name: '北仑区', code: '330206' },
          { name: '镇海区', code: '330211' },
          { name: '鄞州区', code: '330212' },
        ]
      }
    ]
  }
]
