import { HMRouter, HMRouterMgr } from '@hadss/hmrouter'
import { CommonTitle } from '@ohos/ui-components'
import { baseURL, CommonConstants, IChatSessionItem, IUserDao, PreferenceUtil, timeUtil} from '@ohos/utils'
import { RequestClearBadge } from '@ohos/utils'

@Preview
@Component
export struct Chat{
  @StorageLink(CommonConstants.CHAT_SESSION_LIST) chatSessionList:Array<IChatSessionItem>=[]
  build() {
    Column(){
      CommonTitle({title:'聊天界面'})
      if(this.chatSessionList.length>0){
        //显示聊天会话列
        ChatSession({ chatSessionList: this.chatSessionList })
      }else{
        //显示空消息
        NoMessageChat()
      }
    }
    .width('100%')
    .height('100%')
  }
}

@Component
export struct NoMessageChat{
  build() {
    Column(){
      Image($r('app.media.emptyChat'))
        .width(160)
        .height(160)
      Text('还没有任何消息')
        .fontSize(18)
        .fontColor('#9CA3AF')
        .margin({top:16})
      Text('快找好友聊天吧')
        .fontSize(14)
        .fontColor('#9CA3AF')
        .margin({top:16})
      Button({type:ButtonType.Normal}){
        Row(){
          Image($r('app.media.add_friend'))
            .width(16)
          Text('去添加好友吧')
            .fontSize(14)
            .fontColor('#FFFFFF')
            .margin({left:8})
        }
      }
      .height(53)
      .backgroundColor('#4FD1C5')
      .borderRadius(4)
      .margin({top:26})
      .padding({
        left:26,
        right:26,
        top:14,
        bottom:14
      })
    }
    .width('100%')
    .height('100%')
    .margin({top:86})
  }
}


@Component
export struct ChatSession{
  @Prop chatSessionList:Array<IChatSessionItem>=[]
  async onClearUnRead(item:IChatSessionItem){
    item.unread=0
    //清除本地未读角标
    AppStorage.setOrCreate(CommonConstants.CHAT_SESSION_LIST,this.chatSessionList)
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    //清除服务器未读角标
    await RequestClearBadge(Number(account.userInfo.id),Number(item.friend_id))
  }
  build() {
    List({space:15}){
      ForEach(this.chatSessionList,(item:IChatSessionItem,index:number)=>{
        ListItem(){
          ChatListItem({item:item})
        }
        .width('100%')
        .onClick(()=>{
          //清除未读消息
          this.onClearUnRead(item)
          HMRouterMgr.push({pageUrl:'chatMessagePage',param:item})
        })
      })
    }
    .width('100%')
    .margin({top:16})
  }
}

@Component
struct ChatListItem{
  @Prop item:IChatSessionItem
  build() {
    Flex({justifyContent:FlexAlign.SpaceBetween,alignContent:FlexAlign.Center}){
      if(this.item.unread>0){
        Badge({count:3,maxCount:99,position:BadgePosition.RightTop,style:{}}){
          Image(baseURL+this.item.avatar)
            .width(48)
            .height(48)
            .borderRadius(24)
        }
      }else{
        Image(baseURL+this.item.avatar)
          .width(48)
          .height(48)
          .borderRadius(24)
      }
      Column(){
        Text(this.item.notation)
          .fontSize(16)
          .fontColor('#000000')
          .width('100%')
          .textAlign(TextAlign.Start)
        Text(this.item.last_message)
          .fontSize(14)
          .fontColor('#9CA3AF')
          .width('100%')
          .textOverflow({overflow:TextOverflow.Ellipsis})
          .maxLines(1)
          .margin({top:8})
      }
      .margin({left:16})
      .layoutWeight(1)

      Text(timeUtil.timeShowFormat(this.item.update_time))
        .fontSize(14)
        .fontColor('#9CA3AF')
        .margin({top:16})
    }
    .width('100%')
    .padding({top:2,left:10,right:10})
  }
}