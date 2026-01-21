export class FriendModel{
  icon:Resource;
  name:string;
  constructor(icon:Resource,name:string) {
    this.icon=icon;
    this.name=name;
  }
}
export class FriendModelList{
  list:FriendModel[]=[]
  constructor() {
    this.list.push(new FriendModel($r('app.media.scan'),"扫一扫"))
    this.list.push(new FriendModel($r('app.media.alongPeople'),"附近的人"))
  }
  getList():FriendModel[]{
    return this.list;
  }
}