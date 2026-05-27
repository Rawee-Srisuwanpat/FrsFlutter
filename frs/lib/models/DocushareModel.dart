import 'package:flutter/material.dart';
import 'package:frs/models/Base64Model.dart';

class DocushareModel {

  

  String? contract_no;
  String? name;

  List<Base64model> list_contract_photos = [] ;
  List<Base64model> list_map_house = [] ;
  List<Base64model> list_other = [] ;
  List<Base64model> list_field_customer = [] ;

  DocushareModel({
    this.contract_no ,
    this.name,
  });

  DocushareModel.fromJson(Map<String, dynamic> json ) 
  {
    debugPrint('json DocushareModel : $json');

    //debugPrint('json DocushareModel 2 : ${json['contract']['contract_photos']['0']['name']}');
    // name = json['name'] ;
    // base64Img = json['base64Img'] ;
    // PathFile = json['PathFile'] ;

    contract_no = json['contract_no'];
    //name = json['contract']['contract_photos'].name;
  }

}