import { IChatMessageRecord } from "@ohos/utils";

export interface ISendMassage{
  type:string,//消息类型
  data:IChatMessageRecord//消息内容

}