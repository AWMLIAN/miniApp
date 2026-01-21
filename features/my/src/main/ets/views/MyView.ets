import { SetListModel, SetModel } from "../viewModel/MyModel"

@Component
export struct SettingListCom{
  setList:SetModel[]=new SetListModel().getSetList();
  build() {
    List(){
      ForEach(this.setList,(item:SetModel,index:number)=>{
        ListItem(){
          SettingCom({item:item})
        }
        .width('100%')
      })
    }
    .width('100%')
    .margin({top:16})
  }
}

@Component
export struct SettingCom{
  @Prop item:SetModel
  build() {
    Row(){
      Row(){
        Image(this.item.icon)
          .width(16)
          .height(16)
          .fillColor('#4CAF50')
        Text(this.item.title)
          .fontSize(14)
          .fontColor('#9CA3AF')
          .margin({left:12})
          .lineHeight(21)
      }
      .height(48)
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#fff')

      Blank()

      Row(){
        Text(this.item.desc)
          .fontSize(14)
          .fontColor('#9CA3AF')
          .margin({left:12})
          .lineHeight(21)
        Image($r('app.media.my_arr'))
          .width(7)
          .height(14)
          .fillColor('#9CA3AF')
          .margin({left:5})
      }
    }
    .backgroundColor('#fff')
    .width('100%')
    .padding({left:16,right:16})
  }
}