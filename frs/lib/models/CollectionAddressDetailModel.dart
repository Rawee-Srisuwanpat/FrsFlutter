import 'package:flutter/material.dart';

class CollectionAddressDetailModel {
  String? TYP;
  String? AD1;
  String? AD2;
  String? CT;

  // constructor
  CollectionAddressDetailModel({
    //Tab 4
    this.TYP,
    this.AD1,
    this.AD2,
    this.CT,
  });

  CollectionAddressDetailModel.fromJson(Map<String, dynamic> json) {

      //debugPrint('json : $json');


        //Tab4
        TYP = json['TYP'];
        AD1 = json['AD1'];
        AD2 = json['AD2'];
        CT  = json['CT'];

        //debugPrint('json : $TYP');


  }


}