import { HMParamType, HMRouter, HMRouterMgr } from "@hadss/hmrouter";
import { CommonTitle } from "@ohos/ui-components";
import {
  baseURL,
  CommonConstants, IChatMessageCache, IChatMessageRecord, IChatSessionItem,
  IUserDao,
  IUserInfo,
  IUserLogin,
  Logger,
  PreferenceUtil,
  RequestClearBadge} from "@ohos/utils";
import { JSON } from "@kit.ArkTS";
import { ISendMassage } from "@ohos/websocket_util/src/main/ets/WebSocketModel";
import { WebSocketManagerUtil } from "@ohos/websocket_util";
import { inputMethod } from "@kit.IMEKit";

@HMRouter({pageUrl:'chatMessagePage'})
@Component
export struct ChatMessage{
  @StorageLink(CommonConstants.CHAT_MESSAGE_CACHE) @Watch('AppstoreChange') chatMessageList:IChatMessageCache[]=[]
  @StorageLink(CommonConstants.CHAT_SESSION_LIST) chatSessionList:Array<IChatSessionItem>=[]
  @State chatSessionItem:IChatSessionItem={
    id:0,
    friend_id:"",
    notation:"",
    unread:0,
    update_time:"",
    avatar:"",
    last_message:"",
    session_id:"",
    is_hidden:false
  }  //聊天会话项
  @State chatMessage:IChatMessageCache={         //聊天消息项，包含消息列表
    sessionId:"",
    list:[],
    pageNum:0,
    pageSize:0,
    hasNextPage:false
  }
  @State currentUser:IUserInfo={
    id:"",
    email:"",
    nickName:"",
    gender:0,
    avatar:""
  }
  AppstoreChange(){
    this.chatMessage=this.filterChatMessageList(this.chatSessionItem) as IChatMessageCache
  }
  async aboutToAppear(): Promise<void> {
    const params=HMRouterMgr.getCurrentParam(HMParamType.routeParam) as IChatSessionItem;
    this.chatSessionItem=params
    this.chatMessage=this.filterChatMessageList(params) as IChatMessageCache
    Logger.info('chatMessage',JSON.stringify(this.chatMessage))
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    this.currentUser=account.userInfo

  }
  /**
   * 筛选聊天信息列表
   * @param chatSessionItem
   * @returns
   */
  filterChatMessageList(chatSessionItem:IChatSessionItem){
    return this.chatMessageList.find(item=> item.sessionId===chatSessionItem.session_id)
  }
  async onBackChatSession(){
    this.chatSessionList.forEach(item=>{
      if(item.session_id==this.chatSessionItem.session_id){
        item.unread=0
      }
    })
    AppStorage.setOrCreate(CommonConstants.CHAT_SESSION_LIST,[...this.chatSessionList])
    await RequestClearBadge(Number(this.currentUser.id),Number(this.chatSessionItem.friend_id))
    HMRouterMgr.pop()
  }

  build() {
    Column(){
      CommonTitle({isBack:true,title:'聊天界面',onBack: (): Promise<void> => this.onBackChatSession()})
      //消息列表
      MessageList({
        chatMessage:this.chatMessage,
        currentUser:this.currentUser,
        chatSessionItem:this.chatSessionItem
      })
        .layoutWeight(1)
        .margin({top:8,bottom:8})
      //消息发送
      MessageSend({ currentUser: this.currentUser, chatSessionItem: this.chatSessionItem })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f3f4f6')
  }
}

@Component
export struct MessageList{
  @Prop @Watch('scrollToBottom') chatMessage:IChatMessageCache
  @Prop currentUser:IUserInfo
  @Prop chatSessionItem:IChatSessionItem
  scroller:Scroller =new Scroller()
  build(){
    List({space:16,scroller:this.scroller}){
      ForEach(this.chatMessage.list,(item:IChatMessageRecord,index:number)=>{
        MessageItem({item:item,currentUser:this.currentUser,chatSessionItem:this.chatSessionItem})
      })
    }
    .onAppear(()=>{
      this.scrollToBottom()
    })

  }
  /**
   * 滚动到底部
   */
  scrollToBottom(){
    if(this.chatMessage?.list&&this.chatMessage.list.length>0){
      this.scroller.scrollToIndex(this.chatMessage.list.length-1)
    }
  }
}
@Component
export struct MessageItem{
  @Prop chatSessionItem:IChatSessionItem
  @Prop item:IChatMessageRecord
  @Prop currentUser:IUserInfo
  build() {
    Row(){
      if(this.item.senderId==this.currentUser.id){
        //自己发送
        MessageItemRight({item:this.item,currentUser:this.currentUser})
      }else{
        //对方发送
        MessageItemLeft({item:this.item,chatSessionItem:this.chatSessionItem})
      }
    }
    .width('100%')
    .padding({left:8,right:8})
  }
}
@Component
export struct MessageItemLeft{
  @Prop chatSessionItem:IChatSessionItem
  @Prop item:IChatMessageRecord
  build(){
    Row(){
      Image(baseURL+this.chatSessionItem.avatar)
        .width(40)
        .height(40)
        .borderRadius(20)
        .margin({right:8})

      Column(){
        Text(this.item.content)
          .fontSize(14)
          .fontColor('#000')
          .backgroundColor('#fff')
          .padding(12)
          .borderRadius(8)
      }
      .alignItems(HorizontalAlign.Start)
      .width('70%')
      .justifyContent(FlexAlign.Start)

      Blank()
    }
  }
}
@Component
export struct MessageItemRight{
  @Prop item:IChatMessageRecord
  @Prop currentUser:IUserInfo
  build() {
    Row(){
      Blank()
      Column(){
        Text(this.item.content)
          .fontSize(14)
          .backgroundColor('#07c160')
          .fontColor('#fff')
          .padding(12)
          .borderRadius(8)
      }
      .alignItems(HorizontalAlign.End)
      .width('70%')
      .justifyContent(FlexAlign.End)

      Image(baseURL+this.currentUser.avatar)
        .width(40)
        .height(40)
        .borderRadius(20)
        .margin({left:8})
    }
    .width('100%')
  }
}
@Component
export struct MessageSend{
  @Prop chatSessionItem:IChatSessionItem
  @Prop currentUser:IUserInfo
  @State inputMessage:string =''
  build() {
    Flex({justifyContent:FlexAlign.SpaceBetween,alignContent:FlexAlign.Center}){
      Image($r('app.media.face'))
        .width(32)
        .height(25)
        .margin({top:8})

      TextInput({placeholder:'请输入内容',text:$$this.inputMessage})
        .height(40)
        .backgroundColor('#fff')
        .borderRadius(20)
        .margin({left:8,right:8})
        .padding({left:16,right:16})

      Row(){
        if(this.inputMessage.length>0){
         Button('发送')
           .width(60)
           .height(32)
           .backgroundColor('#07c160')
           .borderRadius(16)
           .fontSize(14)
           .fontColor('#fff')
           .onClick(()=>{
             if(this.inputMessage.length>0) {
               //发送消息
               this.onSend()
               //重置
               this.inputMessage = ''
               this.hideKeyboard()
             }
           })
        }else{
          Button(){
            Image($r('app.media.send'))
              .width(14)
              .height(14)
          }
          .backgroundColor('#07c160')
          .width(60)
          .height(32)
          .borderRadius(8)
        }
      }
    }
    .width('100%')
    .height(56)
    .padding({left:16,right:16})
    .backgroundColor('#f7f7f7')
  }
  /**
   * 隐藏键盘
   */
  hideKeyboard(){
    let inputMethodController=inputMethod.getController();
    inputMethodController.stopInputSession()
  }
  /**
   * 消息发送
   */
  onSend(){
    const data:IChatMessageRecord={
      senderId:this.currentUser.id,
      sessionId:this.chatSessionItem.session_id,
      receiverId:this.chatSessionItem.friend_id,
      sendTime:new Date().getTime()+'',
      content:this.inputMessage,
      messageType:'text',
    }
    const message:ISendMassage={
      type:'person-message',
      data
    }
    WebSocketManagerUtil.send(message);
  }
}