export class SetModel{
  icon:Resource;
  title:string;
  desc:string;
  constructor(icon:Resource,title:string,desc:string) {
    this.icon=icon;
    this.title=title;
    this.desc=desc;
  }
}

export class SetListModel{
  setList:SetModel[]=[];
  constructor() {
    this.setList.push(new SetModel($r('app.media.my_xiangche'),'我的相册','128张照片'))
    this.setList.push(new SetModel($r('app.media.my_shouchang'),'我的收藏','10个收藏动态'))
    this.setList.push(new SetModel($r('app.media.my_setting'),'系统设置',''))
  }
  getSetList():SetModel[]{
    return this.setList;
  }
}