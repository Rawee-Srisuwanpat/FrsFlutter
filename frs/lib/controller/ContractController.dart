import 'package:get/get.dart';

class Contractcontroller extends GetxController {
  RxString contract_no = ''.obs;

  RxString contract_name = ''.obs;

  void setContract(String contract_no ,String contract_name) {
     this.contract_no.value = contract_no ;
     this.contract_name.value = contract_name;
  }

   void reset() {
    contract_no.value = "";
    contract_name.value = "";
  }

}