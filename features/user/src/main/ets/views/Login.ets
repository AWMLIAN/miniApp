import { HMRouter, HMRouterMgr } from "@hadss/hmrouter";
import { IUserDao,IUserLogin, PreferenceUtil, ResponseDao,CommonConstants, Logger,InitChatSessionFriend } from "@ohos/utils";
import { RequestLogin } from "../api";
import { promptAction} from "@kit.ArkUI";
import { JSON } from "@kit.ArkTS";
import { CommonTitle } from "@ohos/ui-components";
import { WebSocketManagerUtil } from "@ohos/websocket_util";

@HMRouter({pageUrl:'loginPage'})
@Preview
@Component
export struct Login{
  @State email:string='jack@qq.com'
  @State password:string='123456'


  build() {
    Column(){
      CommonTitle({isBack:true,title:'登录界面',onBack:()=>{
        HMRouterMgr.pop()
      }})

      Column(){
        TextInput({placeholder:'请输入邮箱账号',text:$$this.email})
          .width('90%')
          .height(47)
          .placeholderColor('#9CA3AF')
          .backgroundColor('#FFFFFF')
          .margin({top:36})
          .borderWidth({bottom:1})
          .borderStyle(BorderStyle.Solid)
          .borderColor('#eef2f6')
          .borderRadius(0)
          .padding(0)

        TextInput({placeholder:'请输入密码',text:$$this.password})
          .width('90%')
          .height(47)
          .placeholderColor('#9CA3AF')
          .backgroundColor('#FFFFFF')
          .margin({top:36})
          .borderWidth({bottom:1})
          .borderStyle(BorderStyle.Solid)
          .borderColor('#eef2f6')
          .borderRadius(0)
          .padding(0)
          .type(InputType.Password)

        Text('请使用已验证的邮箱账号进行登录')
          .margin({top:36})
          .fontSize(14)
          .fontColor('#9CA3AF')
          .width('90%')

        Button('账户登录',{type:ButtonType.Normal,stateEffect:true})
          .width('90%')
          .height(47)
          .backgroundColor(this.hasSelect()?'#4FD1C5':'#92DEC5')
          .enabled(this.hasSelect())
          .borderRadius(4)
          .fontWeight(500)
          .onClick(()=>{
            this.onLogin()
          })
          .margin({top:43})
      }
      Row(){
        Text('忘记密码')
          .fontColor('#6B7280')
          .fontSize(14)
        Text('紧急冻结')
          .fontColor('#6B7280')
          .fontSize(14)
        Text('账户帮助')
          .fontColor('#6B7280')
          .fontSize(14)

      }
      .width('90%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({top:16,bottom:40})

    }
    .width('100%')
    .height('100%')
  }
  hasSelect(){
    if(this.email!=''&&this.password!=''){
      return true;
    }else {
      return false;
    }
  }
  async onLogin(){
    const user:IUserLogin={
      email:this.email,
      password:this.password
    }
    const res:ResponseDao<IUserDao>=await RequestLogin(user)
    if(res.code=='S1'){
      console.log('login','服务器返回登录成功')
      //1.保存用户信息
      await PreferenceUtil.putPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,res.data)
      //2.初始化聊天会话及好友列表

      InitChatSessionFriend(Number(res.data.userInfo.id))
      WebSocketManagerUtil.initWebSocket(res.data.token)


      // promptAction.showToast({message:res.message})
      //2.进入主界面
      HMRouterMgr.removeAll()//移除栈中所有页面
      HMRouterMgr.replace({pageUrl:'mainPage'})

    }else {
      // promptAction.showToast({message:res.message})
      console.info('用户登录失败')
    }
  }
}