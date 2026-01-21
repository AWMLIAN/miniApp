import { IMenuItem } from "../model/CommonModel"

/**
 * 通用标题组件
 * 1.左边返回 根据isBack 显示返回按钮
 * 2.中间标题 必须实现
 * 3.右边按钮 根据menuList数组长度决定，如果有多个值显示更多按钮，显示menList
 * [返回  标题  更多]   [  标题  ]  [返回  标题  ]  [返回  标题  发布]
 *
 */
@Preview
@Component
export struct CommonTitle{
  @Prop isBack:boolean=true
  @Prop title:string='标题'
  @Prop menuList:IMenuItem[]=[]
  onBack:()=>void=()=>{}
  build() {
    Row(){
      //返回
      Row(){
        if(this.isBack){
          Image($r('app.media.back'))
            .width(28)
            .height(28)
            .onClick(()=>{
              this.onBack()
            })
        }
       }
      .width(60)
      .height(28)

      //标题
      Text(this.title)

      //更多
      Row(){
        if(this.menuList.length>1){
          Image($r('app.media.more'))
            .width(28)
            .height(28)
            .bindMenu(this.menuList)
        }else if(this.menuList.length==1){
          Text(this.menuList[0].value).width(28).height(28)
            .onClick(()=>{
              this.menuList[0].action();
            })
        }
      }
      .width(60)
      .height(28)

    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width('100%')
    .height(50)
    .padding(10)
    .backgroundColor('#FFFFFF')
    .borderWidth({bottom:1})
    .borderStyle(BorderStyle.Solid)
    .borderColor('#efefef')
  }
}