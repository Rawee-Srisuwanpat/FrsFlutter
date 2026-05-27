import 'package:flutter/cupertino.dart';

class Dashboardmodel {

  //List<TreeDataDtoModel> payload= [];

  //TreeDataDtoModel node = TreeDataDtoModel();

  Dashboardmodel();

  List<TreeDataDtoModel> level0 = [];
  List<TreeDataDtoModel> level1 = [] ;  
  List<TreeDataDtoModel> level2 = []; 
  List<TreeDataDtoModel> level3 = []; 
  List<TreeDataDtoModel> level4 = []; 
  TreeDataDtoModel level5 = TreeDataDtoModel();


  // Dashboardmodel.fromJson(Map<String, dynamic> json) {

  //   debugPrint('json : $json');

  //   node.name = json['name'];
  //   node.children = json['children'];
  //   node.D1 = json['D1'];
  //   node.D2 = json['D2'];
  //   node.D3 = json['D3'];
  //   node.D4 = json['D4'];
  //   node.D5 = json['D5'];
  //   node.D6 = json['D6'];

  //   node.Account = json['Account'];
  //   node.follow_up = json['follow_up'];
  //   node.visit_fee = json['visit_fee'];
  // }

}

class TreeDataDtoModel {
   
  String? name ;

  List<TreeDataDtoModel>? children ;

  String? upper_level_id ;

  String? D1 ;
  String? D2 ;
  String? D3 ;
  String? D4 ;
  String? D5 ;
  String? D6 ;  
  String? Account ;  
  String? follow_up ;
  String? visit_fee;

  TreeDataDtoModel({
    this.name ,
    this.children ,
    this.upper_level_id,
    this.D1,
    this.D2,
    this.D3,
    this.D4 ,
    this.D5 ,
    this.D6,
    this.Account,
    this.follow_up,
    this.visit_fee,
  });

  TreeDataDtoModel.fromJson(Map<String, dynamic> json) {

    //debugPrint('json : $json');

    name = json['name'];
    children = [];
    D1 = json['D1'];
    D2 = json['D2'];
    D3 = json['D3'];
    D4 = json['D4'];
    D5 = json['D5'];
    D6 = json['D6'];

    Account = json['Account'];
    follow_up = json['follow_up'];
    visit_fee = json['visit_fee'];
  }



}