import {http,ResponseDao} from "../../../../Index"
import { IChatMessage, IChatSessionItem, IFriend, IFriendNoticeList, IUserItem, IUserList } from "../common/APIModel"
interface IChatSessionParmas{
  myId:number;
  friendId?:number;
}
interface IChatMessageParmas{
  sessionId:string;
  pageNum:number;
  pageSize:number;
}

interface IUserSearchParams{
  keyword:string;
}
interface IFriendNoticParams{
  id:number
}

/**
 * 聊天消息接口
 */
export const RequestChatSession=(myId:number):Promise<ResponseDao<IChatSessionItem[]>>=>{
  const params:IChatSessionParmas={
    myId
  }
  return http.post<ResponseDao<IChatSessionItem[]>>('/ddchat/friend/getList',params)
}

/**
 * 获取聊天信息页表
 */
export const RequestChatMessage=(sessionId:string,pageNum:number,pageSize:number):Promise<ResponseDao<IChatMessage>>=>{
  const params:IChatMessageParmas={
    sessionId,
    pageNum,
    pageSize
  }
  return http.post<ResponseDao<IChatMessage>>('/ddchat/message/person',params)
}

/**
 * 清除角标
 */
export const RequestClearBadge=(myId:number,friendId:number):Promise<ResponseDao<string>>=>{
  const params:IChatSessionParmas={myId,friendId}
  return http.post<ResponseDao<string>>('/ddchat/friend/clearUnread',params)
}

/**
 * 好友列表接口
 */
export const RequestFriendList=(keyword:string):Promise<ResponseDao<IUserList>> => {
  const params:IUserSearchParams={keyword}
  return http.post<ResponseDao<IUserList>>('/ddchat/user/search',params)
}

/**
 * 好友申请通知
 */
export const RequestApplyModify =(id:number):Promise<ResponseDao<IFriendNoticeList>>=>{
  const params:IFriendNoticParams={id}
  return http.post<ResponseDao<IFriendNoticeList>>('/ddchat/notice/list',params)

}