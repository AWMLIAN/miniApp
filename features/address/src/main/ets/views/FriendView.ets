import { HMRouter, HMRouterMgr } from "@hadss/hmrouter";
import { CommonTitle } from "@ohos/ui-components";
import { baseURL, CommonConstants,
  IChatMessageRecord,
  IUserDao, IUserItem, PreferenceUtil, RequestFriendList } from "@ohos/utils";
import { WebSocketManagerUtil } from "@ohos/websocket_util";
import { ISendMassage } from "@ohos/websocket_util/src/main/ets/WebSocketModel";
import { FriendModel, FriendModelList } from "../viewmodel/FriendModel";
import { promptAction } from "@kit.ArkUI";

@HMRouter({pageUrl:'FriendView'})
@Component
export struct FriendView{
  @State searchKeyWord:string=""
  build() {
    Column(){
      CommonTitle({isBack:true,title:'添加好友',onBack:()=>HMRouterMgr.pop()})
      //
      Scroll(){
        Column(){
          SearchFriends({searchKeyWord:this.searchKeyWord})

          FriendScan()

          Text('可能认识的朋友')
            .fontSize(16)
            .margin({top:16})
            .backgroundColor('#fff')
            .padding(14)
            .textAlign(TextAlign.Start)
            .width('100%')
            .borderColor('#e6ebf2')
            .fontColor('#6b7280')

          MaybeFriend({searchKeyWord:this.searchKeyWord})

        }
        .width('100%')
        .margin({bottom:10})
      }
      .width('100%')
      .scrollBar(BarState.Off)
      .backgroundColor('#fff')
      .edgeEffect(EdgeEffect.Spring)
      .height('100%')
      .align(Alignment.Top)
    }
    .backgroundColor('#fff')
  }
}

@Component
export struct  MaybeFriend{
  @State userList:IUserItem[]=[]
  @Prop @Watch('searchUser') searchKeyWord:string=''
  aboutToAppear(): void {
    this.searchUser()
  }
  async searchUser(){
    const res=await RequestFriendList(this.searchKeyWord)
    if(res.code=="S1"){
      this.userList=res.data.userList

    }
  }
  build() {
    List({space:15}){
      ForEach(this.userList,(item:IUserItem,index)=>{
        ListItem(){
          this.MaybeFriendItem(item)
        }
        .padding({left:16,right:16})
      })
    }
    .width('100%')
    .padding({top:16,bottom:16})
    .divider({
      strokeWidth:1,
      color:'#E5E7EB',
      startMargin:0,
      endMargin:0
    })
  }
  @Builder
  MaybeFriendItem(item:IUserItem){
    Flex({justifyContent:FlexAlign.SpaceBetween,alignContent:FlexAlign.Center}){
      if(item.avatar){
        Image(baseURL+item.avatar)
          .width(48)
          .height(48)
          .borderRadius(24)
      }else{
        Image($r('app.media.add'))
          .width(48)
          .height(48)
          .borderRadius(24)
      }
      Column(){
        Text(item.nickname)
          .fontSize(16)
          .fontColor(Color.Black)
          .width('100%')
          .textAlign(TextAlign.Start)
        Text('可能认识的朋友')
          .fontSize(14)
          .fontColor('#6B7280')
          .margin({top:8})
          .textOverflow({overflow:TextOverflow.Ellipsis})
          .maxLines(1)
          .width('100%')
      }
      .margin({left:16})
      .layoutWeight(1)

      Button('添加',{type:ButtonType.Normal})
      .width(68)
        .height(32)
        .borderRadius(4)
        .backgroundColor('#07C160')
        .fontSize(14)
        .onClick(()=>{
          this.addFriend(item)
        })
    }
  }
  //添加好友
  async addFriend(item:IUserItem){
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    const data:IChatMessageRecord={
      senderId:account.userInfo.id,
      senderName:account.userInfo.nickName,
      receiverId:item.id,
      notation:item.nickname,
      applyMessage:`你好我是${account.userInfo.nickName}`,
      messageType:'text'
    }
    const message:ISendMassage={type:'person-apply',data}
    WebSocketManagerUtil.send(message,()=>{
      promptAction.showToast({message:'发送消息成功，等待好友同意'})
    })
  }
}

@Component
struct SearchFriends{
  @Link searchKeyWord:string
    build() {
      Column(){
        Flex({justifyContent:FlexAlign.Start,alignItems:ItemAlign.Center}){
          Image($r('app.media.search_icon'))
            .width(24)
            .height(24)
            .margin({left:10})
          TextInput({placeholder:"搜索好友"})
            .backgroundColor('#f7f7f7')
            .placeholderColor('#9CAF3AF')
            .placeholderFont({size:14})
            .fontSize(12)
            .height(36)
            .onChange((value:string)=>{
              this.searchKeyWord=value
            })
        }
        .margin({left:16,right:16,top:8,bottom:8})
        .height(36)
        .borderRadius(8)
        .backgroundColor('#f7f7f7')
      }
      .backgroundColor('#fff')
      .margin({top:8})
    }
}
@Component
struct FriendScan{
  list:FriendModel[]=new FriendModelList().getList()
  build() {
    List({space:10}){
      ForEach(this.list,(item:FriendModel)=>{
        ListItem(){
          Row(){
            Row(){
              Button(){
                Image(item.icon)
                  .width(25)
                  .height(20)
              }
              .backgroundColor('#4cAF50')
              .borderRadius(14)
              .width(48)
              .height(48)

              Text(item.name)
                .fontSize(14)
                .fontColor('#9CA3AF')
                .margin({left:12})
            }
            .height(48)
            .justifyContent(FlexAlign.Center)

            Blank()

            Image($r('app.media.my_arr'))
              .width(7)
              .height(14)
              .fillColor('#9CA3AF')
              .margin({right:5})
          }
          .width('100%')
          .backgroundColor('#fff')
          .padding({left:16,right:16})

        }
      })
    }
    .backgroundColor('#fff')
    .divider({
      strokeWidth:1,
      color:'#E5E7EB',
      startMargin:0,
      endMargin:0
    })
  }
}