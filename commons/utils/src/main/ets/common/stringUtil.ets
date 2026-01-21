import {pinyin4js} from '@ohos/pinyin4js';
export class stringUtil{
  getFirstLetter(chinese:string):string{
    let uni=chinese.charCodeAt(0);
    if(uni>40869||uni<19968){
      let char=chinese.charAt(0);
      if(char>='a'&&char<='z'){
        return char.toUpperCase();
      }
      return char;
    }
    return pinyin4js.getShortPinyin(chinese)[0].charAt(0).toUpperCase()
  }
}
export default new stringUtil();