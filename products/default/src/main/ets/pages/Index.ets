import {HMDefaultGlobalAnimator,HMNavigation} from '@hadss/hmrouter'
import {AttributeUpdater} from '@kit.ArkUI'
@Entry
@Component
struct Index{
  modifier:MyNavModifier = new MyNavModifier();
  build() {
    Column(){
      HMNavigation({
        navigationId:'mainNavigation',homePageUrl:'SplashPage',
        options:{
          standardAnimator:HMDefaultGlobalAnimator.STANDARD_ANIMATOR,
          dialogAnimator:HMDefaultGlobalAnimator.DIALOG_ANIMATOR,
          modifier:this.modifier
        }
      })
    }
    .height('100%')
    .width('100%')
  }
}

class MyNavModifier extends AttributeUpdater<NavigationAttribute>{
  initializeModifier(instance: NavigationAttribute): void {
    instance.hideNavBar(true);
  }
}