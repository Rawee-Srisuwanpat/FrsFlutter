import 'package:flutter/material.dart';

class Payloadactioncodedetailmodel {

  String? id;
  String? action_code;
  String? result_code;
  String? create_by;
  String? create_date;
  String? update_by;
  String? update_date;
  String? is_delete;
  String? a_system_code;
  String? r_system_code;

  Payloadactioncodedetailmodel({
      this.id,
      this.action_code,
      this.result_code,
      this.create_by,
      this.create_date,
      this.update_by,
      this.update_date,
      this.is_delete,
      this.a_system_code,
      this.r_system_code,
  });

  Payloadactioncodedetailmodel.fromJson(Map<String,dynamic> json)
  {
    // debugPrint('json id : ${json['id']}');
    // debugPrint('json id : $json');
    
    id = json['id'].toString();
    action_code = json['action_code'].toString();
    result_code = json['result_code'].toString();
    create_by = json['create_by'].toString();
    create_date = json['create_date'].toString();
    update_by = json['update_by'].toString();
    update_date = json['update_date'].toString();
    is_delete = json['is_delete'].toString();
    a_system_code = json['a_system_code'].toString();
    r_system_code = json['r_system_code'].toString();

  }

}