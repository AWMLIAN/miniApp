import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium'
import { RequestChatSession } from '../main/ets/api'

export default function indexTest() {
  describe('indexTest', () => {

    it('聊天会话列表测试', 0, async () => {
      const res=await RequestChatSession(291)
      console.log('res>>>',JSON.stringify(res));
    })
  })
}