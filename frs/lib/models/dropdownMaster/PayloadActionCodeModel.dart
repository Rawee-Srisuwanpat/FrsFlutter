import 'package:flutter/material.dart';

class PayloadactioncodeModel {
  String? action_code ;
  String?  action_name;

  PayloadactioncodeModel({
    this.action_code ,
    this.action_name
  });

  PayloadactioncodeModel.fromJson(Map<String,dynamic> json)
  {
    // debugPrint('json : $json');
     //debugPrint('json : ${json['action_code']}');
    action_code = json['action_code'];
    action_name = json['action_name'];
  }

}