import { preferences } from "@kit.ArkData"
import { baseURL, CommonConstants, IUserDao, IUserInfo, PreferenceUtil} from "@ohos/utils"
import { SettingListCom } from "./MyView"
import {common} from "@kit.AbilityKit"
import { CommonTitle } from "@ohos/ui-components"
import { JSON } from "@kit.ArkTS"

class ExitUtil{
  private context:common.UIAbilityContext=getContext(this) as common.UIAbilityContext
  exitApp(){
    this.context.getApplicationContext().killAllProcesses();
  }
}
@Component
export struct my{
  @State account:IUserDao={
    userInfo:{
      id:'',
      nickName:'',
      email:'',
      gender:0,
      birthday:'',
      avatar:''
    },
    token:""
  }
  async aboutToAppear(): Promise<void> {
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    console.info(JSON.stringify(account))
    console.info(JSON.stringify(account.userInfo.nickName))
    console.info(JSON.stringify(this.account.userInfo.nickName))
    this.account=account
    console.info(JSON.stringify(this.account))
    console.info(JSON.stringify(account.userInfo.nickName))
    console.info(JSON.stringify(this.account.userInfo.nickName))
  }
  async onLogout(){
    //清除用户信息
    PreferenceUtil.putPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'')
    //杀死进程
    const exit=new ExitUtil()
    exit.exitApp()
  }
  build() {
    Column(){
      //标题
      CommonTitle({
        title:'个人中心',
        menuList:[{
          icon:$r('app.media.my_arr'),value:'退出',action:()=>{
          }
        },{
          icon:$r('app.media.more'),value:'设置',action:()=>{
          }
        }]
      })
      //个人中心
      Flex({justifyContent:FlexAlign.SpaceBetween,alignItems:ItemAlign.Center}){
        if(this.account.userInfo.avatar!=''){
          Image(baseURL+this.account.userInfo.avatar)
            .width(80)
            .height(80)
            .borderRadius(40)
        }else{
          Image($r('app.media.my_header'))
            .width(80)
            .height(80)
            .borderRadius(40)
        }

        Column(){
          Text(this.account.userInfo.nickName)
            .fontSize(18)
            .fontWeight(500)
            .fontColor('#000000')
            .width('100%')
            .textAlign(TextAlign.Start)
          Text(this.account.userInfo.email)
            .fontSize(14)
            .fontColor('#6B7280')
            .width('100%')
            .margin({top:5})

        }
        .layoutWeight(1)
        .margin({left:16})
        Image($r('app.media.my_arr'))
          .width(7)
          .height(14)
          .fillColor('#9CA3AF')
      }
      .width('100%')
      .height(100)
      .margin({top:20})
      .backgroundColor('#fff')
      .padding({left:20,right:20})

      SettingListCom()

      Button('退出登录',{type:ButtonType.Normal,stateEffect:true})
        .width('90%')
        .height(47)
        .backgroundColor('#4FD1C5')
        .borderRadius(4)
        .fontWeight(500)
        .margin({top:43})
        .onClick(()=>{
          this.onLogout()
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}

