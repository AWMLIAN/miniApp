import { HMRouter, HMRouterMgr } from "@hadss/hmrouter";
import { hilog } from '@kit.PerformanceAnalysisKit';
import { CommonConstants, InitChatSessionFriend, IUserDao, Logger, PreferenceUtil } from '@ohos/utils'
import { preferences } from "@kit.ArkData";
import { WebSocketManagerUtil } from "@ohos/websocket_util";

@HMRouter({pageUrl:'SplashPage'})
@Component
export struct Splash{
  async aboutToAppear(): Promise<void> {
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    setTimeout(()=>{
      if(account?.token){
        InitChatSessionFriend(Number(account.userInfo.id))
        WebSocketManagerUtil.initWebSocket(account?.token)
        HMRouterMgr.replace({pageUrl:'mainPage'})
      }else{
        HMRouterMgr.replace({pageUrl:'welcomePage'})
      }
    },2000)
  }
  build() {
    Column(){
      Column(){
        Text('mini app')
          .fontSize(32)
          .fontWeight(600)
          .fontColor('#7c3aed')
          .margin({bottom:30})
        Image($r('app.media.startIcon'))
          .width(327)
          .height(256)
          .borderRadius(8)
        Text('让沟通更有温度')
          .fontSize(24)
          .fontWeight(600)
          .fontColor('#000000')
          .margin({top:20})
        Text('遇见更好的自己')
          .fontSize(14)
          .fontWeight(600)
          .fontColor('#4B5563')
          .margin({top:20})
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f4eaff')
    .justifyContent(FlexAlign.Center)
    .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
  }
}