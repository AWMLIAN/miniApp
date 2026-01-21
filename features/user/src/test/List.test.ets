import index_apiTest from './index_api.test'
import localUnitTest from './LocalUnit.test';

export default function testsuite() {
  localUnitTest();
  index_apiTest()
}