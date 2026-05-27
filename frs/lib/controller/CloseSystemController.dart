import 'package:get/get.dart';

class CloseSystemController extends GetxController {
  RxBool IsShowRemind = false.obs;

  
  void setIsShowRemind(bool IsShowRemind ) {
     this.IsShowRemind.value = IsShowRemind ;
    
  }

   void reset() {
    IsShowRemind.value = false;
  }

}