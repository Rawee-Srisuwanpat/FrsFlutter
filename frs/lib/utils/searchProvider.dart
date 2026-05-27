import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../constants/apiPath.dart';

class SearchProvider with ChangeNotifier {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  String? applicationId;
  String? nm;
  String? osamt;
  String? odamt;
  String? addr;
  String? isActive;

  String token = "";
  bool dataNotFound = true;

  notSearch() {
    dataNotFound = true;
    //notifyListeners();
  }

  getToken() async {
    final SharedPreferences prefs = await _prefs;
    token = prefs.getString("token_verify")!;
    return token;
  }

  //search by default first time open HomeScreen
  Future<Map<String, dynamic>> searchCollection(
      String token, String username, String searchText) async {
    var result;
    return result;
  }

  //search by user
  Future<Map<String, dynamic>> searchCollectionNew(
      String token, String username, String searchText) async {
    var result;

    debugPrint(searchText);

    final response = await http.get(
      Uri.parse("${ApiUrl.searchCollectionsNew}?user_name=$username&searchText=$searchText"),

      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    print(response.body);

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      if (result['data'] != null) {
        dataNotFound = false;
        //เก็บค่าเข้า database SearchCollectionField

      } else {
        dataNotFound = true;
      }
      //notifyListeners();
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }
}
