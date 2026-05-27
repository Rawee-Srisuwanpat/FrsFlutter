import 'package:get/get.dart';

class FilterController extends GetxController {
  
  RxBool isSelectedAll = false.obs;
  RxBool isSelectedContractNo = false.obs;
  RxBool isSelectedName = false.obs;
  RxBool isSelectedAddress = false.obs;

 

  void setSelectedAll(bool isSelectedAll ) {
     this.isSelectedAll.value = isSelectedAll ;
  }

  void setSelectedContractNo(bool isSelectedContractNo) {
     this.isSelectedContractNo.value = isSelectedContractNo;
  }

  void setSelectedName(bool isSelectedName) {
     this.isSelectedName.value = isSelectedName;
  }

  void setSelectedAddress(bool isSelectedAddress) {
     this.isSelectedAddress.value = isSelectedAddress;
  }

   void reset() {
    isSelectedAll.value = false;
    isSelectedContractNo.value = false;
    isSelectedName.value = false ;
    isSelectedAddress.value = false;

  }

}