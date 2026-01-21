import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium'
import { IUserLogin, Logger } from '@ohos/utils'
import { RequestLogin } from '../main/ets/api'

export default function index_apiTest() {
  describe('index_apiTest', () => {
   const mockUser:IUserLogin={
     email:'jack@qq.com',
     password:'123456'
   }
    it('登录接口测试', 0, async () => {
      const result=await RequestLogin(mockUser)
      // Logger.info()
      console.info('登录接口测试结果',JSON.stringify(result))
    })
  })
}