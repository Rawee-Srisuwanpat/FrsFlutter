import 'package:get/get.dart';

class MapStateController {
  RxDouble latitude = 0.0.obs;
  RxDouble longitude = 0.0.obs;

  RxString fileName1 = ''.obs;
  RxString fileName2 = ''.obs;
  RxString fileName3 = ''.obs;


  void setValue(double latitude ,double  longitude) {
     this.latitude.value = latitude ;
     this.longitude.value = longitude;
  }

  // void setFileName1(String filename) {
  //    fileName1.value = filename ;
  // }

  // void resetFileName1() {
  //     fileName1.value = '' ;
  // }

  // void setFileName2(String filename) {
  //    fileName2.value = filename ;
  // }

  // void resetFileName2() {
  //     fileName2.value = '' ;
  // }

  //  void setFileName3(String filename) {
  //    fileName3.value = filename ;
  // }

  // void resetFileName3() {
  //     fileName3.value = '' ;
  // }



}