import { HMRouter, HMRouterMgr } from "@hadss/hmrouter";
import { CommonTitle } from "@ohos/ui-components";

@HMRouter({pageUrl:'welcomePage'})
@Preview
@Component
export struct Welcome{
  build() {
    Column(){
      CommonTitle({title:'欢迎界面' })
      Column(){
        Image($r('app.media.startIcon'))
          .width('100%')
          .padding(16)
        Column(){
          Text('欢迎来到mini app聊天')
            .fontSize(24)
            .fontColor('#4B5563')
            .fontWeight(600)
            .margin({top:16})
          Text('请开启你的对话')
            .fontSize(14)
            .fontColor('#4B5563')
        }
        .margin({bottom:20,top:10})
        Column(){
          Button('注册账户',{type:ButtonType.Normal,stateEffect:true})
            .width('90%')
            .height(53)
            .backgroundColor('#4FD1C5')
            .borderRadius(4)
            .fontWeight(500)
            .onClick(()=>{
              HMRouterMgr.push({pageUrl:"registerPage"})
            })
          Button('登录账户',{type:ButtonType.Normal,stateEffect:true})
            .width('90%')
            .height(53)
            .fontWeight(500)
            .borderRadius(4)
            .backgroundColor('#FFFFFF')
            .borderColor('#10B981')
            .borderWidth(1)
            .borderStyle(BorderStyle.Solid)
            .borderRadius(4)
            .fontColor('#10B981')
            .margin({top:10})
            .onClick(()=>{
              HMRouterMgr.push({pageUrl:"loginPage"})

            })
        }

      }
    }
    .width('100%')
    .height('100%')

  }
}