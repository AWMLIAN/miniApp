export interface IMenuItem{
  icon:Resource;//菜单图标
  value:string;//菜单标题
  action:()=>void;//菜单事件,用于bindMenu必须使用action
}