export class timeUtil {
  getFormatTime(timestamp:number|Date|string):string{
    let time = new Date(timestamp)
    let year=time.getFullYear();
    let month:number|string=time.getMonth()+1;
    let date:number|string=time.getDate();
    let hours:number|string=time.getHours();
    let minute:number|string=time.getMinutes();
    let second:number|string=time.getSeconds();
    if(month<10){
      month="0"+month;
    }
    if(date<10){
      date="0"+date;
    }
    if(hours<10){
      hours="0"+hours;
    }
    if(minute<10){
      minute="0"+minute;
    }
    if(second<10){
      second="0"+second;
    }
    return (
      year + "-" + month + "-"+ date + "-" + hours + ":" + minute + ":" + second
    );
  }
  //显示消息时间格式
  timeShowFormat(startTime:string):string{
    startTime=this.getFormatTime(Number(startTime))
    let days:number=this.TimeDifferenceDays(startTime,this.getFormatTime(new Date()));
    if(days===0){
      return startTime.substring(11,16);
    }
    if(days===1){
      return '昨天'+startTime.substring(11,16);
    }
    if(days===2){
      return '前天'+startTime.substring(11,16);
    }else{
      return startTime.substring(5,16);
    }
  }
  //计算两个时间间隔秒数
  TimeDifferenceSeconds(start:string|number|Date,end:string|number|Date):number{
    let stime = new Date(start).getTime();
    let etime=new Date(end).getTime();
    let usedTime=etime-stime;
    return Math.floor(usedTime/1000)
  }
  TimeDifferenceDays(start:string,end:string):number{
    let stime=new Date(start.substring(0,10)).getTime();
    let etime=new Date(end.substring(0,10)).getTime();
    let usedTime=etime-stime;
    return Math.floor(usedTime/(24*3600*1000))
  }
}
export default new timeUtil();