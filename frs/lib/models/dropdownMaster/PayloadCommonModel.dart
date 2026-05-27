import 'dart:convert';

class Payloadcommonmodel {
  String? code;
  String? value;
  String? valueTh;

  Payloadcommonmodel({
    this.code,
    this.value,
    this.valueTh
  });

  Payloadcommonmodel.fromJson(Map<String,dynamic> json)
  {
    code = json['code'];
    value = json['value'];
    valueTh = json['valueTh'];
  }
  
}