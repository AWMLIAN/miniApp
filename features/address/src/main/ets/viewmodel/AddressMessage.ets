export class AddressMessage{
  icon:Resource;
  title:string;
  unReader:number;
  constructor(icon:Resource,title:string,unReader:number) {
    this.icon=icon;
    this.title=title;
    this.unReader=unReader;
  }
}

export class AddressMessageList{
  list:AddressMessage[]=[];
  constructor() {
    this.list.push(new AddressMessage($r('app.media.address_ai'),'AI智能助手',0))
    this.list.push(new AddressMessage($r('app.media.address_friend'),'新的朋友',0))
    this.list.push(new AddressMessage($r('app.media.address_set'),'群聊',0))
  }
  getList():AddressMessage[]{
    return this.list;
  }
}