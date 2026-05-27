class ContactNoteCentralizationLoginModel {
  String? transaction_id;
  Login? data;

  ContactNoteCentralizationLoginModel({
    this.transaction_id ,
    this.data,
  });
}

class Login {
  String?  username;
  String?  password ;
  String?  authen_type;

  Login({
    this.username ,
    this.password ,
    this.authen_type,
  });

}