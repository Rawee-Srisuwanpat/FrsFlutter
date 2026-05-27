import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/constants/apiPath.dart';
import 'package:frs/models/DashBoardModel.dart';
import 'package:frs/models/DashBoardNewModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class DashBoardProvider with ChangeNotifier {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<String> getUsername() async {
    final SharedPreferences prefs = await _prefs;
    String username = prefs.getString("username")!;
    return username;
  }

  Future<Dashboardmodel> getDashBoard(String user_name) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    final Map<String, dynamic> req = {
      'sup_name':  'achira.c' , //user_name,
    };

    String url = ApiUrl.getDashBoard;

    debugPrint('url : $url');
    //debugPrint('req : ${json.encode(req)}');

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode(req));

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      if (result['payload'] != null) {

        Dashboardmodel res = Dashboardmodel();
        
        debugPrint('level1 : ${result['payload']}');
        //debugPrint('level1 : ${result['payload']['name']}');
        //debugPrint('children : ${result['payload']['children']}');

        List<dynamic> level0 = result['payload'] as List; // Head FCD
        List<TreeDataDtoModel>  list_level0 = level0.map((e) => TreeDataDtoModel.fromJson(e)).toList();


        //debugPrint('level0 : ${level0[0]['children']} ');
       
        


        List<dynamic> level1 = result['payload'][0]['children'] as List; // FCD

         //debugPrint('level1 : ${level1.length}');
       
         List<TreeDataDtoModel>  list_level1 = level1.map((e) => TreeDataDtoModel.fromJson(e)).toList();



         List<dynamic> level2 = result['payload'][0]['children'][0]['children'] as List; // Region
         List<TreeDataDtoModel>  list_level2 = level2.map((e) => TreeDataDtoModel.fromJson(e)).toList();


         List<dynamic> level3 = result['payload'][0]['children'][0]['children'][0]['children'] as List; // Zone
         List<TreeDataDtoModel>  list_level3 = level3.map((e) => TreeDataDtoModel.fromJson(e)).toList();

         List<dynamic> level4 = result['payload'][0]['children'][0]['children'][0]['children'][0]['children'] as List; // Team
         List<TreeDataDtoModel>  list_level4 = level4.map((e) => TreeDataDtoModel.fromJson(e)).toList();

        
         //List<dynamic> level5 = result['payload'][0]['children'][0]['children'][0]['children'][0]['children'][0] as List; // Team detail
         TreeDataDtoModel  list_level5 = TreeDataDtoModel.fromJson(result['payload'][0]['children'][0]['children'][0]['children'][0]['children'][0]['children'][0]);
        
          //debugPrint('level5 : ${result['payload'][0]['children'][0]['children'][0]['children'][0]['children'][0]['children'][0]}');
          
        debugPrint('level0 : ${list_level0.length}');
        debugPrint('level1 : ${list_level1.length}');
        debugPrint('level2 : ${list_level2.length}');
        debugPrint('level3 : ${list_level3.length}');
        debugPrint('level4 : ${list_level4.length}');
        //debugPrint('level5 : ${list_level5}');

        debugPrint('level5 : ${list_level5.name}');

        

        res.level0 = list_level0;
        res.level1 = list_level1;
        res.level2 = list_level2;
        res.level3 = list_level3;
        res.level4 = list_level4;
        res.level5 = list_level5;


        return res;
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<DashboardNewModel>> getDashBoardNew(String user_name) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    if (user_name == 'RAWEE.S') 
      user_name = 'SUPPAWAT.C';

    final Map<String, dynamic> req = {
      //'sup_name':  'achira.c' , //user_name,
      //'sup_name':  'THANINTHORN.S' , //sup,

      'sup_name':  user_name ,
    };

   String url = ApiUrl.getDashBoardNew;
     //String url = 'https://frsmobileapi.summitcapital.co.th/api/Dashboard/GetDashboardSummaryNew';

    debugPrint('url : $url');
    //debugPrint('req : ${json.encode(req)}');

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode(req));

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      if (result['payload'] != null) {

        List<DashboardNewModel> res;
        
        debugPrint('level1 : ${result['payload']}');

        List<dynamic> level0 = result['payload'] as List; 
        res = level0.map((e) => DashboardNewModel.fromJson(e)).toList();



        return res;
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }


}
