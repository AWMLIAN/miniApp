import { preferences } from "@kit.ArkData";
import { JSON } from "@kit.ArkTS";

export class PreferenceUtil{
  private preferenceList:Map<string,preferences.Preferences>=new Map();
  /**
   * 初始化
   */
  loadPreference(context:Context,name:string):void{
    try {
      const dataPreferences:preferences.Preferences=preferences.getPreferencesSync(context, { name });
      this.preferenceList.set(name,dataPreferences);
      console.log('preferenceTAG',`加载Prefercence[${name}]成功`);
    }catch (error){
      console.log('preferenceTAG',`加载Prefercence[${name}]失败`,JSON.stringify(error));
    }
  }
  /**
   * 保存数据到preference
   */
  async putPreferenceValue(name:string,key:string,value:preferences.ValueType):Promise<void>{
    if(!this.preferenceList.has(name)){
      console.log('PreferenceTAG',`Preference[${name}]尚未初始化`);
        return;
    }
    try {
      const pref=this.preferenceList.get(name);
      await pref?.put(key,value)
      await pref?.flush();
      console.log('preferenceTAG',`保存Preference[${name}]成功`);
    }catch (error) {
      console.log('preferenceTAG',`保存Preference[${name}]失败`,JSON.stringify(error));
    }
  }
  /**
   * 获取数据
   */
  async getPreferenceValue(name:string,key:string,defaultValue:preferences.ValueType):Promise<preferences.ValueType|void>{
    if(!this.preferenceList.has(name)){
      console.log('PreferenceTAG',`Preference[${name}]尚未初始化`);
      return;
    }
    try {
      const pref=this.preferenceList.get(name);
      const value=await pref?.get(key,defaultValue);
      console.log('preferenceTAG',`获取Prefer[${name}]成功`);
      return value;
    }catch (error) {
      console.log('preferenceTAG',`获取Preference[${name}]失败`,JSON.stringify(error));
    }
  }
}
export default new PreferenceUtil();