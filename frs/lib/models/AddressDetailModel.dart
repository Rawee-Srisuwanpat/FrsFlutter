import 'package:flutter/material.dart';

class AddressDetailModel {
  String? TYP;
  String? AD1;
  String? AD2;
  String? CT;

  // constructor
  AddressDetailModel({
    //Tab 4
    this.TYP,
    this.AD1,
    this.AD2,
    this.CT,
  });

  AddressDetailModel.fromJson(Map<String, dynamic> json) {

      //debugPrint('json : $json');


        //Tab4
        TYP = json['TYP'];
        AD1 = json['AD1'];
        AD2 = json['AD2'];
        CT  = json['CT'];

        //debugPrint('json : $TYP');


  }


}