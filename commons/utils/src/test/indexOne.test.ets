import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium'
import { RequestChatMessage } from '../main/ets/api'

export default function indexOneTest() {
  describe('indexOneTest', () => {

    it('聊天消息列表', 0, async () => {
     const res=await RequestChatMessage('360987251162877952',1,10)
      console.log('res>>>',JSON.stringify(res));
    })
  })
}