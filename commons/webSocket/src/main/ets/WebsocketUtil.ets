import { webSocket } from "@kit.NetworkKit"
import { CommonConstants,
  friendNotify,
  IChatMessageCache, IChatMessageRecord, IChatSessionItem,
  InitChatSessionFriend,
  IUserDao,
  Logger,
  PreferenceUtil,
  RequestApplyModify } from "@ohos/utils";
import { ISendMassage} from "./WebSocketModel";

const TAG="WebSocketManager"
type EventType='open'|'message'|'error'|'close'

export class WebSocketManager{
  private socket:webSocket.WebSocket;
  private eventCallbacks:Map<EventType,Function[]> =new Map();
  private isConnected:boolean=false;
  //单列模式
  public static instance:WebSocketManager;
  public static getInstance():WebSocketManager{
    if(!WebSocketManager.instance){
      WebSocketManager.instance=new WebSocketManager();
    }
    return WebSocketManager.instance;
  }
  constructor() {
    this.socket=webSocket.createWebSocket();
    this.initEventListeners();
  }
  //初始化时间监听
  private initEventListeners(){
    this.socket.on('open',(err:BusinessError,value:Object)=>{
      this.isConnected=true;
      console.log(TAG,`Connected to server:${JSON.stringify(value)}`);
      this.emit('open',value);
    });
    this.socket.on('message',(err:BusinessError,value:string|ArrayBuffer)=>{
      if(err){
        console.error(TAG,`Message error:${JSON.stringify(err)}`);
        return;
      }
      console.log(TAG,`Received message:${value}`);
      this.emit('message',value);
    });
    this.socket.on('error',(err:BusinessError)=>{
      console.error(TAG,`Socket error:${JSON.stringify(err)}`);
      this.emit('error',err);
    });
    this.socket.on('close',(err:BusinessError)=>{
      this.isConnected=false;
      console.log(TAG,`Connection closed:code${err.code},reason=${err.message}`);
      this.emit('close',err);
    });
  }
  //连接服务器
  async connect(url:string):Promise<void>{
    try{
      await this.socket.connect(url);
      console.log(TAG,'Connection established successfully');
    }catch (err){
      console.error(TAG,`Connection failed:${JSON.stringify(err)}`);
      throw new Error(`Connection failed:${err.message}`);
    }
  }
  //发送消息
  async send(data:string|ArrayBuffer):Promise<void>{
    if(!this.isConnected){
      throw new Error('WebSocket is not connected');
    }
    try{
      await this.socket.send(data);
      console.log(TAG,`Message sent:${data}`);
    }catch (err){
      console.error(TAG,`Send failed:${JSON.stringify(err)}`);
      throw new Error(`Send failed:${err.message}`);
    }
  }
  //关闭连接
  async close():Promise<void>{
    try{
      await this.socket.close();
      this.isConnected=false;
    }catch (err) {
      console.error(TAG,`Close failed:${JSON.stringify(err)}`);
    }
  }
  //时间订阅机制(基于观察者)
  on(event:EventType,callback:Function){
    if(!this.eventCallbacks.has(event)) {
      this.eventCallbacks.set(event,[]);
    }
    this.eventCallbacks.get(event)?.push(callback);
  }
  //事件发布机制
  private emit(event:EventType,...args:Object[]){
    const callbacks=this.eventCallbacks.get(event);
    callbacks?.forEach(cb=>{
      cb(...args)
    });
  }
  //销毁实例
  destroy(){
    this.close();
    this.eventCallbacks.clear()
  }
}

export default class WebSocketManagerUtil{
  static URL:string="ws://47.109.74.84:9999";
  static instance=WebSocketManager.getInstance()
  /**
   * 初始化WebSocketManager
   */
  static initWebSocket(token:string){

    WebSocketManagerUtil.instance.connect(WebSocketManagerUtil.URL+"/socket/"+token)
    //监听函数
    WebSocketManagerUtil.instance.on('message',(data:string)=>{
      console.log("Received message",data);
      const message:ISendMassage=JSON.parse(data)
      switch (message.type) {
        case "person-message":
          //接收聊天消息
          console.log("Received person-message",JSON.stringify(message.data))
          WebSocketManagerUtil.onPersonMessage(message.data)
          break;
        case "person-apply":
          WebSocketManagerUtil.onPersonApply(message.data)
        case "person-apply-agree":
          WebSocketManagerUtil.onPersonAgreeNotify(message.data)
        default:
          console.log("Received unKnow message",JSON.stringify(message))
          break;
      }
    })
  }
  /**
   * 发送消息
   */
  static send(params:ISendMassage,success?:Function,fail?:Function){
    try{
      WebSocketManagerUtil.instance.send(JSON.stringify(params))
      if(success){
        success()
      }
    }catch (error){
      if(fail){
        fail(error)
      }
    }
  }
  /**
   *
   */
  static onPersonMessage(data:IChatMessageRecord){
    //加接收到的新消息加入到消息列表
    const chatMessageCache:IChatMessageCache[]=AppStorage.get(CommonConstants.CHAT_MESSAGE_CACHE) as IChatMessageCache[]
    for (let i = 0; i < chatMessageCache.length; i++) {
      if(chatMessageCache[i].sessionId==data.sessionId){
        chatMessageCache[i].list.push(data)
        AppStorage.set(CommonConstants.CHAT_MESSAGE_CACHE,[...chatMessageCache])//生成新的数组,重新保存，更新界面
        break;
      }
    }

    //更新新聊天会话列表
    const chatSessionListCache:IChatSessionItem[] = AppStorage.get(CommonConstants.CHAT_SESSION_LIST) as IChatSessionItem[]
    for (let i = 0; i < chatMessageCache.length; i++) {
      if(chatSessionListCache[i].session_id==data.sessionId){
        chatSessionListCache[i].last_message=data.content+''
        chatSessionListCache[i].update_time=data.sendTime+''
        //当前会话移动到最前面
        const oldSession=chatSessionListCache.splice(i,1)
        const newChatSessionList = oldSession.concat(chatSessionListCache)
        //保存到AppStorage缓存
        AppStorage.setOrCreate(CommonConstants.CHAT_SESSION_LIST,newChatSessionList)
        break
      }
    }

  }
  static async onPersonApply(data:IChatMessageRecord){
    friendNotify()
  }
  static async onPersonAgreeNotify(data:IChatMessageRecord){
    Logger.info('onPersonAgreeNotify',JSON.stringify((data)))
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    InitChatSessionFriend(Number(account.userInfo.id))
  }
}
