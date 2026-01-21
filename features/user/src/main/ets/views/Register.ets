import { HMRouter, HMRouterMgr } from "@hadss/hmrouter";
import { IUserRegister,ResponseDao,IAvatar} from "@ohos/utils";
import { RequestRegister, RequestUploadAvator } from "../api";
import { JSON } from "@kit.ArkTS";
import { photoAccessHelper } from "@kit.MediaLibraryKit";
import { fileIo } from '@kit.CoreFileKit';
import { FormData } from "@ohos/axios";
import { promptAction } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { CommonTitle } from "@ohos/ui-components";

@HMRouter({pageUrl:'registerPage'})
@Preview
@Component
export struct Register{
  @State avatar:string=''//预览头像
  @State nickname:string=''
  @State gender:string='男'
  @State email:string=''
  @State password:string=''
  @State confirmPassword:string=''
  @State isSelect:boolean=false
  avatarUrl:string=''//服务器返回头像地址
  selectOptions:photoAccessHelper.PhotoSelectOptions={
    MIMEType:photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
    maxSelectNumber:1,
    isPhotoTakingSupported:true
  }
  uploadAvator=async (url:string)=>{
    //1.保存选中图片到应用沙箱缓存
    const file =fileIo.openSync(url,fileIo.OpenMode.READ_ONLY)
    const filePath=getContext(this).cacheDir+'/'+file.name //internal://cache/file.jpg
    fileIo.copyFileSync(file.fd,filePath)
    fileIo.closeSync(file.fd)
    //2.构造表单FromData对象
    const formData=new FormData()
    const userId=Math.floor(Math.random()*(10000-1000)+1000)//随机生成用户id
    formData.append('useId',userId+'')
    formData.append('image','internal://cache/'+file.name)
    //3.调用上传接口，完成图像上传
    const result:ResponseDao<IAvatar>=await RequestUploadAvator(formData,getContext(this))
    if(result.code=='S1'){
      this.avatarUrl='/'+result.data.url
    }
  }
  hasSelector(){
    if(this.email!=''&&this.password!=''&&this.confirmPassword!=''&&this.nickname!=''&&this.gender!=''&&this.isSelect){
      return true
    }else{
      return false
    }
  }
  build() {
    Column(){
      //标题
      CommonTitle({isBack:true,title:'注册界面',onBack:()=>{
        HMRouterMgr.pop()
      }})

      Button({type:ButtonType.Circle,stateEffect:true}){
        if(this.avatar==''){
          Image($r('app.media.camera'))
            .width(24)
            .height(21)
        }else {
          Image(this.avatar)
            .width(120)
            .height(120)
            .borderRadius(60)
        }
      }
      .width(120)
      .height(120)
      .borderRadius(60)
      .backgroundColor('#eeeeee')
      .margin({top:40})
      .onClick(()=>{
        //调用本地图片库
        const photoPicker=new photoAccessHelper.PhotoViewPicker()
        photoPicker.select(this.selectOptions).then((result)=>{
          console.log('result',result)
          if(result.photoUris.length>0){
            this.avatar=result.photoUris[0]
            this.uploadAvator(this.avatar)
          }
        })
      })

      TextInput({text:$$this.nickname,placeholder:'请输入昵称'})
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .margin({bottom:16,top:16})

      Row(){
        Button('男生',{type:ButtonType.Normal,stateEffect:true})
          .width('45%')
          .height(47)
          .borderRadius(4)
          .backgroundColor(this.gender=='男'?'#92DEC5':'#ffffff')
          .fontColor(this.gender=='男'?'#ffffff':'#000000')
          .onClick(()=>{
            this.gender='男'
          })

        Button('女生',{type:ButtonType.Normal,stateEffect:true})
          .width('45%')
          .height(47)
          .borderRadius(4)
          .backgroundColor(this.gender=='女'?'#92DEC5':'#ffffff')
          .fontColor(this.gender=='女'?'#ffffff':'#000000')
          .onClick(()=>{
            this.gender='女'
          })
      }
      .width('90%')
      .margin({bottom:16})
      .justifyContent(FlexAlign.SpaceBetween)

      TextInput({text:$$this.email,placeholder:'请输入邮箱'})
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .margin({bottom:16})

      TextInput({text:$$this.password,placeholder:'密码'})
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .margin({bottom:16})
        .type(InputType.Password)

      TextInput({text:$$this.confirmPassword,placeholder:'确认密码'})
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .margin({bottom:26})
        .type(InputType.Password)

      Row(){
        Checkbox()
          .selectedColor('#92dec5')
          .select(this.isSelect)
          .onChange((value:boolean)=>{
            this.isSelect=value
          })
        Text('我已经阅读并同意《软件许可及服务协议》本页\n'+
          '面手机的信息仅用于注册账号')
          .fontSize(14)
          .fontColor('#4B5563')
      }
      Button('同意并注册',{type:ButtonType.Normal,stateEffect:true})
        .width('90%')
        .height(47)
        .backgroundColor(this.hasSelector()?'#4FD1C5':'#92DEC5')
        .borderRadius(4)
        .fontWeight(500)
        .margin({top:43})
        .enabled(this.hasSelector())
        .onClick(async ()=>{
          const user:IUserRegister={
            nickname:this.nickname,
            gender:this.gender,
            email:this.email,
            password1:this.password,
            password2:this.confirmPassword,
            avatar:this.avatarUrl
          }
          console.log('user',JSON.stringify(user));
          const res:ResponseDao<string>=await RequestRegister(user)
          if(res.code=='S1'){
            HMRouterMgr.replace({pageUrl:'loginPage'})
            promptAction.showToast({message:'注册成功'})
          }else{
            promptAction.showToast({message:'注册失败'})
          }
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}