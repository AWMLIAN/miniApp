import { RequestApplyModify, RequestChatMessage, RequestChatSession } from "../api"
import { IChatMessage, IChatMessageCache, IChatSessionItem, IFriend, IUserDao, ResponseDao } from "../common/APIModel"
import { CommonConstants } from "../common/Constants"
import Logger from "../common/Logger"
import stringUtil from "../common/stringUtil"
import { default as PreferenceUtil } from "./PreferenceUtils"

/**
 * 初始化聊天会话及好友列表
 */
export const InitChatSessionFriend =async (id:number)=>{
  const res:ResponseDao<IChatSessionItem[]>=await RequestChatSession(id)
  console.log('initChatSessionFriend',JSON.stringify(res))
  if(res.code=='S1'){
    //1.聊天会话
    const chatSessionList:IChatSessionItem[]=sortByUpdateTime(res.data)
    AppStorage.setOrCreate(CommonConstants.CHAT_SESSION_LIST,chatSessionList)

    //2.聊天消息缓存
    initChatMessageCache(res.data)

    initAddressFriend(res.data)

    friendNotify()
  }
}
/**
 * 初始化通讯录好友
 */
export const initAddressFriend=async (chatSessionList:IChatSessionItem[])=>{
  const addressFriendList:IFriend[][]=[]//存储好友列表
  //初始化好友列表
  for(let i=0;i<26;i++){
    const item:IFriend[]=[]//一条好友
    addressFriendList.push(item)
  }
  //遍历会话列表，填充到通讯录好友列表二维数组中
  for(let i=0;i<chatSessionList.length;i++){
    const item=chatSessionList[i]
    const friend:IFriend={
      id:item.friend_id,
      name:item.notation,
      avatar:item.avatar
    }
    //根据好友首字母添加到好友列表中 ASCII A-Z 65-90
    const firstLetterASCII:number=stringUtil.getFirstLetter(friend.name).charCodeAt(0)
    addressFriendList[firstLetterASCII-65].push(friend)
  }
  AppStorage.setOrCreate(CommonConstants.ADDRESS_FRIEND_CACHE,addressFriendList)
}
/**
 * 根据更新时间排序
 */
export const sortByUpdateTime=(arr:IChatSessionItem[])=>{
  for(let i=0;i<arr.length;i++){
    for(let j=i+1;j<arr.length;j++){
      if(arr[i].update_time<arr[j].update_time){
        let temp=arr[i]
        arr[i]=arr[j]
        arr[j]=temp
      }
    }
  }
  return arr;
}

/**
 * 初始化聊天消息缓存数据
 * 思路——缓存所有聊天会话消息
 * 1.构造聊天消息缓存数据结构，初始化数据
 */
export const initChatMessageCache=async (chatSessionList:IChatSessionItem[])=>{
  const chatMessageCache:IChatMessageCache[]=[]
  for (let i = 0; i < chatSessionList.length; i++) {
    chatMessageCache.push({
      sessionId:chatSessionList[i].session_id,
      list:[],
      pageNum:1,
      pageSize:20,
      hasNextPage:false
    })
  }
  chatMessageCache.forEach(async (item:IChatMessageCache)=>{
    const res:ResponseDao<IChatMessage> = await RequestChatMessage(item.sessionId,item.pageNum,item.pageSize)
    if(res.code=='S1'){
      const current=Number(res.data.pageInfo.current)
      const total=Number(res.data.pageInfo.total)
      const size=Number(res.data.pageInfo.size)
      item.list=res.data.pageInfo.records.reverse()//聊天消息列表反转，最新消息在列表下面
      item.hasNextPage=current*size<total
    }
  })
  AppStorage.setOrCreate(CommonConstants.CHAT_MESSAGE_CACHE,chatMessageCache)
}

/**
 * 好友通知
 */
export const friendNotify = async ()=>{
  const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
  const res=await RequestApplyModify(Number(account.userInfo.id))
  if(res.code=="S1"){
    AppStorage.setOrCreate(CommonConstants.FRIEND_APPLY_NOTICE,res.data.noticeList)
    AppStorage.setOrCreate(CommonConstants.FRIEND_NOTICE_UNREAD_COUNT,res.data.count)
  }
}