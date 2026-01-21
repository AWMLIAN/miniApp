import { HMRouter } from '@hadss/hmrouter'
import { Chat } from 'chat'
import {my} from 'my'
import {Address} from 'address'
@HMRouter({pageUrl:'mainPage'})
@Preview
@Component
export struct Main{
  @State currentIndex:number=0
  @Builder
  tabBuilder(tittle:string,icon:Resource,index:number){
    Column(){
      Image(icon)
        .width(20)
        .height(20)
        .fillColor(this.currentIndex==index?'#10B9B1':'#9CA3AF')
      Text(tittle)
        .fontSize(12)
        .fontColor(this.currentIndex==index?'#10B9B1':'#9CA3AF')
        .margin({top:4})
    }
    .width('100%')
    .height(50)
  }
  build() {
    Column(){
      Tabs({barPosition:BarPosition.End}){
        TabContent(){
          Chat()
        }.tabBar(this.tabBuilder('消息',$r('app.media.message'),0))

        TabContent(){
          Address()
        }.tabBar(this.tabBuilder('通讯录',$r('app.media.phone'),1))

        TabContent(){
          Text('动态页面')
        }.tabBar(this.tabBuilder('动态',$r('app.media.search'),2))

        TabContent(){
          my()
        }.tabBar(this.tabBuilder('我的',$r('app.media.my'),3))
      }
      .divider({
        strokeWidth:2,
        color:'#f5f5f5f',
        startMargin:0,
        endMargin:0
      })
    }
  }
}