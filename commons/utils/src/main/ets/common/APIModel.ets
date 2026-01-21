export interface ResponseDao<T>{
  success:boolean;
  message:string;
  code:string;
  data:T;
}
export interface IUserRegister{
  email:string;//邮箱
  nickname:string;//昵称
  gender:string;//性别
  password1:string;//密码
  password2:string;//确认密码
  avatar?:string;//头像
}

export interface IAvatar{
  compressUrl:string;
  url:string;
}
export interface IUserLogin{
  email:string;
  password:string;
}
export interface IUserInfo{
  id:string;
  email:string;
  nickName:string;//
  gender:number;
  avatar:string;
  createAt?:string;
  introduction?:string;
  birthday?:string;
}
export interface IUserDao{
  userInfo:IUserInfo;
  token:string;
}
//聊天会话
export interface IChatSessionItem{
  id:number,
  friend_id:string;//好友id
  notation:string;//昵称
  unread:number;//未读消息
  update_time:string;//更新时间
  avatar:string;//头像
  last_message:string;
  session_id:string;//会话id
  is_hidden:boolean;//是否隐藏
}
//聊天消息records项
export interface  IChatMessageRecord{
  id?:string;
  sessionId?:string;
  senderId?:string;
  receiverId?:string;
  senderName?:string;
  sendTime?:string;
  messageType:string;
  content?:string;
  notation?:string;
  applyMessage?:string;
  isWithdrawn?:number;
  isDeleted?:boolean;
  createTime?:string;
  updateTime?:string;

}
//聊天消息pageInfo
export interface IChatMessagePageInfo{
  total:string;
  current:string;
  hitCount:boolean;
  size:string;
  records:IChatMessageRecord[];
}
//聊天消息
export interface IChatMessage{
  pageInfo:IChatMessagePageInfo;
  sessionId:string;
}

/**
 * 缓存聊天消息列表数据结构
 * chatMessageCache[]
 * sessionId,list[],pageNum:1,pageSize:20,hasNextPage
 */
export interface IChatMessageCache{
  sessionId:string;
  list:IChatMessageRecord[];
  pageNum:number;
  pageSize:number;
  hasNextPage:boolean;
}

/**
 * 通讯好友
 */
export interface IFriend{
  id:string;//好友id
  name:string;//昵称
  avatar:string;//头像
}

/**
 * 好友
 */
export interface IUserItem{
  isDeleted:boolean;
  createTime:string;
  nickname:string;
  updateTime:string;
  id:string;
  avatar:string;
  email:string;
}
export interface IUserList{
  userList:IUserItem[];
}
/**
 * 加好友通知
 */
export interface IFriendNotice{
  senderId:string;
  receiveId:string;
  isDeleted:boolean;
  createTime:string;
  updateTime:string;
  isRead:boolean;
  id:string;
  information:string;
  type:string;
}
export interface IFriendNoticeList{
  noticeList:IFriendNotice[];
  count:number;//未读通知数
}