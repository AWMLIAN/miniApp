import { HMRouter, HMRouterMgr } from '@hadss/hmrouter';
import { CommonTitle } from '@ohos/ui-components';
import { CommonConstants, IChatMessageRecord, IFriendNotice } from '@ohos/utils';
import { WebSocketManagerUtil } from '@ohos/websocket_util';
import { ISendMassage } from '@ohos/websocket_util/src/main/ets/WebSocketModel';
import { promptAction } from '@kit.ArkUI';

@HMRouter({pageUrl:'FriendNoticeView'})
@Component
export struct FriendNoticeView{
  @StorageLink(CommonConstants.FRIEND_APPLY_NOTICE) friendApplyNotice:IFriendNotice[]=[]
  build() {
    Column(){
      CommonTitle({isBack:true,title:'好友申请',onBack:()=>HMRouterMgr.pop()})
      List({space:10}){
        ForEach(this.friendApplyNotice,(item:IFriendNotice)=>{
          ListItem(){
            this.friendApplayItem(item)
          }
          .width('100%')
        })
      }
      .margin({top:10})
    }
    .width('100%')
    .height('100%')
  }
  @Builder
  friendApplayItem(item:IFriendNotice){
    Flex({justifyContent:FlexAlign.Start,alignItems:ItemAlign.Center}){
      Image($r('app.media.add'))
        .width(50)
        .height(50)
        .margin(10)
      Text(this.showMessage(item.information))
        .fontSize(14)
      if(!item.isRead){
        Button('同意',{type:ButtonType.Normal})
          .width(68)
          .height(32)
          .borderRadius(4)
          .backgroundColor('#07C160')
          .fontSize(14)
          .margin({left:20})
          .onClick(()=>{
              this.agreeFriend(item)
          })

      }

    }
    .width('100%')
    .height(50)
  }
  showMessage(infor:string){
    const recored:IChatMessageRecord=JSON.parse(infor)
    return recored.applyMessage
  }
  /**
   * 同意添加好友
   * @param item
   */
  agreeFriend(item:IFriendNotice){
    const data:IChatMessageRecord={
      id:item.id,
      messageType:'text'
    }
    const message:ISendMassage={
      type:'person-apply-agree',
      data:data
    }
    WebSocketManagerUtil.send(message,()=>{
      promptAction.showToast({message:'好友申请已同意'})
    },()=>{
      promptAction.showToast({message:'好友申请失败'})
    })
  }
}