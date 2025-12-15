/**
 * 文件名：SearchFilter.ets
 * 功能说明：搜索筛选组件（抽屉形式）
 * 特点：价格区间输入、多选筛选条件、@Observed状态管理
 */

import Drawer from '../../../components/common/Drawer'  // 抽屉组件

// @Observed：可观察类，状态改变时自动更新UI
@Observed
class CategoryItem {
  id: string; name: string; checked?: boolean;
  constructor(id: string, name: string, checked?: boolean) {
    this.id = id; this.name = name; this.checked = checked;
  }
}

@Observed
class FilterList {
  categoryId: string; categoryName: string; categoryItem: CategoryItem[];
  constructor(categoryId: string, categoryName: string, categoryItem: CategoryItem[]) {
    this.categoryId = categoryId; this.categoryName = categoryName; this.categoryItem = categoryItem;
  }
}

@Component
struct SearchFilter {
  @State filterLists: FilterList[] = [
    new FilterList('0', '服务优惠', [new CategoryItem('00', '仅看有货', true)]),
    new FilterList('1', '分类（单选）', [new CategoryItem('10', '手机'), new CategoryItem('11', '手机保护壳')]),
    new FilterList('2', '机身内存（ROM）', [new CategoryItem('20', '128GB'), new CategoryItem('21', '256GB'), new CategoryItem('23', '512GB'), new CategoryItem('24', '1TB')]),
    new FilterList('3', '电池容量', [new CategoryItem('30', '5000mAh（典型值）'), new CategoryItem('31', '6000mAh（典型值）'), new CategoryItem('33', '4900mAh（典型值）')])
  ];
  @Link show: boolean  // 抽屉显示状态

  @Styles TextInputStyles() {
    .width(105).height(32).margin({ bottom: 15 })
  }

  // 筛选内容Builder
  @Builder ContentBuilder() {
    Column() {
      // 价格区间输入
      Text('价格区间').fontWeight(600).fontColor($r('app.color.gray_font')).margin({ top: 20 })
      Row() {
        TextInput({ placeholder: '最低价' }).TextInputStyles().fontSize(15).textAlign(TextAlign.Center)
        Text('-').padding({ left: 6, right: 6 })
        TextInput({ placeholder: '最高价' }).TextInputStyles().fontSize(15).textAlign(TextAlign.Center)
      }.margin({ top: 10 })

      // 各筛选项
      ForEach(this.filterLists, (item: FilterList, index: number) => {
        Text(item.categoryName).fontWeight(600).fontColor($r('app.color.gray_font')).margin({ top: 20 })
        Flex({ justifyContent: FlexAlign.SpaceBetween, wrap: FlexWrap.Wrap }) {
          ForEach(item.categoryItem, (child: CategoryItem, childIndex: number) => {
            Button(child.name).TextInputStyles().buttonStyle(ButtonStyleMode.NORMAL)
              .fontColor(child?.checked ? $r('app.color.main_color') : $r('app.color.gray_font'))
              .fontSize(15)
              .onClick(() => {
                // 切换选中状态（深拷贝避免引用问题）
                let currentData = JSON.parse(JSON.stringify(this.filterLists[index])) as FilterList
                currentData.categoryItem[childIndex].checked = !currentData.categoryItem[childIndex]?.checked
                this.filterLists.splice(index, 1, currentData)
              })
          })
        }.margin({ top: 15 })
      })
    }.alignItems(HorizontalAlign.Start).width('100%').padding(20)
  }

  // 底部按钮Builder
  @Builder FooterBuilder() {
    Row() {
      Button('重置').buttonStyle(ButtonStyleMode.NORMAL).fontColor(Color.Black).margin({ right: 20 })
        .onClick(() => { this.show = false })
      Button('确定').backgroundColor($r('app.color.main_color'))
        .onClick(() => { this.show = false })
    }.width('100%').justifyContent(FlexAlign.Center).padding({ top: 10, bottom: 10 })
  }

  build() {
    Drawer({
      show: this.show,
      ContentBuilder: (): void => this.ContentBuilder(),
      FooterBuilder: (): void => this.FooterBuilder()
    })
  }
}

export default SearchFilter
