import indexOneTest from './indexOne.test'
import indexTest from './index.test'
import localUnitTest from './LocalUnit.test';

export default function testsuite() {
  localUnitTest();
  indexTest()
  indexOneTest()
}