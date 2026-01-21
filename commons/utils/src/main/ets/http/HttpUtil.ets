import axios, { AxiosError, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios'
import { IUserDao } from '../common/APIModel';
import { CommonConstants } from '../common/Constants';
import PreferenceUtil from '../storage/PreferenceUtils';

export const baseURL:string='http://47.109.74.84:9999'
/**
 * 创建axios实例
 */
export const service =axios.create({
  baseURL,//api的base_url
  timeout:3000//请求超时时间
})

//添加请求拦截器
service.interceptors.request.use(
  async (config:InternalAxiosRequestConfig)=>{
    //获取token
    const account:IUserDao=await PreferenceUtil.getPreferenceValue(CommonConstants.PREFERENCES_ACCOUNT,CommonConstants.ACCOUNT,'') as IUserDao
    if(account?.token) {
      config.headers.token=account.token
    }
    //对请求数据做点什么
    return config;
  },
  (error:AxiosError)=>{
    //对请求错误做些什么
    return Promise.reject(error)
  });

//添加响应拦截器
service.interceptors.response.use((response:AxiosResponse)=>{
  //对相应数据做点什么
  return response.data;
},(error:AxiosError)=>{
  //对响应错误做点什么
  return Promise.reject(error);
});

class Http{
  get<T>(url:string,params?:object){
    return service.get<null,T>(url,{params})
  }
  post<T>(url:string,data?:object){
    return service.post<null,T>(url,data)
  }
  put<T>(url:string,data?:object){
    return service.put<null,T>(url,data)
  }
  delete<T>(url:string,data?:object){
    return service.delete<null,T>(url,data)
  }
}
export default new Http()

