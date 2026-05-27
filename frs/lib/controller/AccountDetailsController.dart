import 'package:frs/models/AccountDetailModel.dart';
import 'package:get/get.dart';

class AccountDetailsController extends GetxController {

    RxString contractNo1 = ''.obs;
    RxString contractId = ''.obs;
    RxString first_name = ''.obs;
    RxString last_name = ''.obs;
    RxString gender = ''.obs;
    RxString marital_status = ''.obs;
    RxString occupation = ''.obs;

    RxString income_date = ''.obs;

    RxString address = ''.obs;
    RxString area = ''.obs;
    RxString email_id = ''.obs;
    RxString phone1  = ''.obs;
    RxString phone2  = ''.obs;
    RxString phone3  = ''.obs;
    RxString phone4  = ''.obs;

    late AccountDetailModel posts;


  void setTab1(String contractNo1 ,String contractId , String first_name ,String last_name , String gender ,String  marital_status ,String occupation
     ,String income_date , String address , String area ,String email_id , String phone1,String phone2, String phone3,String phone4) {
     
     this.contractNo1.value = contractNo1 ;
     this.contractId.value = contractId;
     this.first_name.value = first_name;
     this.last_name.value = last_name;
     this.gender.value = gender;
     this.marital_status.value = marital_status;
     this.income_date.value = income_date;
     this.address.value = address;
     this.area.value = area;
     this.email_id.value = email_id;
     this.phone1.value = phone1;
     this.phone2.value = phone2;
     this.phone3.value = phone3;
     this.phone4.value = phone4;
  }

  void setValue(AccountDetailModel posts) {
    this.posts = posts ;
  }
   void reset() {

    contractNo1.value = '';
    contractId.value = '';
    first_name.value = '';
    last_name.value = '';
    gender.value = '';
    marital_status.value = '';
    occupation.value = '';

    income_date.value = '';

    address.value = '';
    area.value = '';
    email_id.value = '';
    phone1.value  = '';
    phone2.value  = '';
    phone3.value  = '';
    phone4.value  = '';
  }

}