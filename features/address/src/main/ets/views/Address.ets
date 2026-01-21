import { CommonTitle } from "@ohos/ui-components"
import { baseURL, CommonConstants, IFriend } from "@ohos/utils"
import { AddressMessage, AddressMessageList } from "../viewmodel/AddressMessage"
import { IconStyleMode } from "@kit.UIDesignKit"
import { HMRouter, HMRouterMgr } from "@hadss/hmrouter"

@Component
export struct Address{
  @StorageLink(CommonConstants.ADDRESS_FRIEND_CACHE) addressFriendCache:IFriend[][]=[]
  @StorageLink(CommonConstants.FRIEND_NOTICE_UNREAD_COUNT) unReader:number=0
  @State addressLetter:string[]=['A','B','C','D','E','F','G','G','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z']
  @State addressMessageList:AddressMessage[]=new AddressMessageList().getList()
  @State stabIndex:number=0
  scrollerController:Scroller=new Scroller()

  build() {
    Stack(){
      Column(){
        CommonTitle({
          title: "通讯录", menuList: [{
            icon: $r('app.media.add'),
            value: '添加',
            action: () => {
              HMRouterMgr.push({ pageUrl: 'FriendView' });
            }
          }
          ]
        })

        List({space:16,scroller:this.scrollerController}){
          ForEach(this.addressMessageList,(item:AddressMessage,index:number)=>{
            ListItem(){
              this.messageItem(item)
            }
            .onClick(()=>{
              HMRouterMgr.push({pageUrl:'FriendNoticeView'})
            })
          })
          ForEach(this.addressLetter,(item:string,Index:number)=>{
            if(this.addressFriendCache[Index].length>0){
              ListItemGroup({header:this.friendHeaderItem(item)}){
                ForEach(this.addressFriendCache[Index],(item:IFriend)=>{
                  ListItem(){
                    this.friendItem(item)
                  }
                })
              }
            }
          })
        }
        .layoutWeight(1)
        .width('100%')
        .height('100%')
        .onScrollIndex((index)=>{
          this.stabIndex=index;
        })
      }
      .width('100%')
      .height('100%')
    //字幕索引组件
      AlphabetIndexer({arrayValue:this.addressLetter,selected:$$this.stabIndex})
        .height('100%')
        .selectedColor('#0A59F7')
        .selectedBackgroundColor('#F1F3F5')
        .usingPopup(true)
        .selectedFont({size:16,weight:FontWeight.Bold})
        .itemSize(20)
        .margin({bottom:2,right:10})
        .position({right:0,bottom:-30})
        .onSelect((index:number)=>{
          this.scrollerController.scrollToIndex(index)
        })
    }

  }


  @Builder
  messageItem(item:AddressMessage){
    Row(){
      if(item.title=='新的朋友'&&this.unReader>0){
        Badge({
          count:this.unReader,
          maxCount:99,
          position:BadgePosition.RightTop,
          style:{}
        }){
          Button({type:ButtonType.Normal}){
            Image(item.icon)
              .width(25)
              .height(20)
          }
          .backgroundColor('#4cAF50')
          .borderRadius(14)
          .width(48)
          .height(48)
          .onClick(()=>{
            HMRouterMgr.push({pageUrl:'FriendNoticeView'})
          })
        }

      }else{
        Button({type:ButtonType.Normal}){
          Image(item.icon)
            .width(25)
            .height(20)
        }
        .backgroundColor('#4cAF50')
        .borderRadius(14)
        .width(48)
        .height(48)
        .onClick(()=>{
          HMRouterMgr.push({pageUrl:'FriendNoticeView'})
        })

      }
    Text(item.title)
      .width('100%')
      .textAlign(TextAlign.Start)
      .margin({left:10})
    }
    .width('100%')
    .padding({left:8,top:5})
  }
  @Builder
  friendHeaderItem(item:string){
    Row(){
      Text(item)
        .height(30)
        .width('100%')
        .fontSize(14)
        .fontColor('#6e6e6e')
        .backgroundColor('#ececec')
        .padding({left:8})
    }
  }
  @Builder
  friendItem(item:IFriend){
    Row(){
      Image(baseURL+item.avatar)
        .width(40)
        .height(40)
        .margin({left:10,top:10})
        .borderRadius(20)
        .borderWidth(1)
        .borderColor('#ececec')
      Text(item.name)
        .height(30)
        .width('100%')
        .fontSize(14)
        .margin({left:20,top:10})
    }
    .width('100%')
    .padding({left:8,right:8})
  }
}