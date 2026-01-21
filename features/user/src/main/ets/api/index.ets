import { FormData } from '@ohos/axios'
import { http, IUserDao, IUserLogin, ResponseDao,service} from '@ohos/utils'
import {IUserRegister,IAvatar} from'@ohos/utils'
/**
 * 注册
 */
export const RequestRegister =(user:IUserRegister):Promise<ResponseDao<string>>=>{
  return http.post<ResponseDao<string>>('/ddchat/index/register',user)
}
/**
 * 头像上传
 */
export const RequestUploadAvator=(formData:FormData,context:Context):Promise<ResponseDao<IAvatar>>=>{
  return service({
    url:'/ddchat/image/uploadAvatar',
    method:'POST',
    data:formData,
    headers:{
      'Content-Type':'multipart/form-data'
    },
    context
  })
}
/**
 * 用户登录
 */
export const RequestLogin =(user:IUserLogin):Promise<ResponseDao<IUserDao>>=>{
  return http.post<ResponseDao<IUserDao>>('/ddchat/index/login',user)
}
