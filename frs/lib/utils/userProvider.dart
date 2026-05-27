import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/apiService/ApiClient.dart';
import 'package:frs/constants/DbConfig.dart';
import 'package:frs/controller/GetConfigCloaseSystemController.dart';
import 'package:frs/models/GetConfigCloseSystemModel.dart';
import 'package:frs/models/M_Location_Tracking.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/apiPath.dart';

class UserProvider with ChangeNotifier {
  String username = "";

  // ใช้งานข้อมูล SharedPreferences
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  final configController = Get.put(Getconfigcloasesystemcontroller());

  void getUser() async {
    final SharedPreferences prefs = await _prefs;
    username = prefs.getString("username")!;
  }

  // ฟังก์ชั่นดึงสถานะการล็อกอิน จากข้อมูล SharedPreferences
  Future<bool> getLoginStatus() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getBool('loginSuccess') ?? false;
  }

  // ฟังก์ชั่นดึงข้อมูล token จากข้อมูล SharedPreferences
  Future<String> getToken() async {
    final SharedPreferences prefs = await _prefs;
    String token = prefs.getString("token_authen")!;
    return token;
  }

  Future<String> getUsername() async {
    final SharedPreferences prefs = await _prefs;
    //String username = prefs.getString("usernamelogin")!;

    String username = prefs.getString("username")!;

    return username.toUpperCase();
  }

  Future<String> getLoginId() async {
    final SharedPreferences prefs = await _prefs;
    //String loginId = prefs.getString("user_type_id")!;
    String loginId = prefs.getString("loginid")!;

    return loginId;
  }

  //  ฟังก์ชั่นล็อกเอาท์ออกจากระบบ ล้างค่าข้อมูล SharedPreferences
  Future<bool> logout() async {
    final SharedPreferences prefs = await _prefs;
    return await prefs.clear();
  }

  // authen เพื่อ get token จาก server
  Future<Map<String, dynamic>> authen(String username, String password) async {
    final SharedPreferences prefs = await _prefs;
    var result;

    final Map<String, dynamic> authenData = {
      'JWTUsername': 'fielduser1',
      'JWTPassword': 'field@@1'
    };

    debugPrint('url  : ${ApiUrl_Verify.authen}');

    // ทำการดึงข้อมูลจาก server ตาม url ที่กำหนด
    final response = await http.post(
      Uri.parse(ApiUrl_Verify.authen),
      body: json.encode(authenData),
      headers: {'Content-Type': 'application/json'},
    );

    //  final response = await ApiClient.instance.post(
    //   Uri.parse(ApiUrl_Verify.authen),
    //   body: json.encode(authenData),
    //   headers: {'Content-Type': 'application/json'},
    // );

    debugPrint('response.statusCode  : ${response.statusCode}');
    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['token_val'] != null) {
        // บันทึก token ลงใน SharedPreferences
        await prefs.setString("token_authen", result['token_val']);

        debugPrint('token : ${prefs.getString('token_authen')}');
        //notifyListeners();
      }
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  // ฟังก์ชั่นสำหรับทำการล็อกอิน โดยส่งค่าไปยัง server
  // use token from authenService
  Future<Map<String, dynamic>> verifyUser(
      String username, String password, String token) async {
    final SharedPreferences prefs = await _prefs;
    var result;

    final Map<String, dynamic> loginData = {
      'username': username.trim(),
      'userpassword': password.trim()
    };

    debugPrint('url verifyUser :${ApiUrl_Verify.verifyuser}');
    debugPrint('req verifyUser :${json.encode(loginData)}');
    final response = await http.post(
      Uri.parse(ApiUrl_Verify.verifyuser),
      body: json.encode(loginData),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    );

    // final response = await ApiClient.instance.post(
    //   Uri.parse(ApiUrl_Verify.verifyuser),
    //   body: json.encode(loginData),
    //   headers: {
    //     'Content-Type': 'application/json',
    //     'Authorization': 'Bearer $token'
    //   },
    // );



    debugPrint('response.statusCode:${response.statusCode}');
    // เมื่อมีข้อมูลกลับมา
    var body = response.body;
    result = await json.decode(body);
    if (response.statusCode == 200) {
      debugPrint('response :${result.toString()}');
      if (result['usernamelogin'] != null) {
        // บันทึกข้อมูลเบื้องต้นลงใน SharedPreferences
        var tagObjsJson = jsonDecode(body)['data'] as List;
        // List<Data> tagObjs = tagObjsJson.map((tagJson) => Data.fromJson(tagJson)).toList();

        // print(tagObjs[0].firstname);
        // await prefs.setString("user_first_name", tagObjs[0].firstname);
        // await prefs.setString("user_last_name", tagObjs[0].lasname);
        // await prefs.setString("last_login", tagObjs[0].lastlogindate);
        // await prefs.setString("user_type_id", tagObjs[0].usertypeid);
        // await prefs.setString("empcode", tagObjs[0].empCode);

        // await prefs.setString("usernamelogin", result['usernamelogin']);
      } else {
        // กรณี wrong pass
        throw Exception('User name or password invalid');
      }
    } else {
      // กรณี error
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<Map<String, dynamic>> checkAuthen(
      String token, String username, String password) async {
    final SharedPreferences prefs = await _prefs;
    var result;

    debugPrint('url : checkAuthen');
    debugPrint('url : ${ApiUrl_Verify.checkAuthen}');

    DateTime d = DateTime.now();
    final map = <String, dynamic>{};
    map['UserName'] = username;
    map['UserPassword'] = password;

    String month =
        (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
    String day =
        (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
    map['lastSynDate'] = '${d.year}-$month-$day'; //'2024-11-29';

    final response = await http.post(
      Uri.parse(ApiUrl_Verify.checkAuthen),
      body: map,
      // headers: {
      //   'Content-Type': 'application/json',
      //   'Authorization': 'Bearer $token'
      // },
    );

    // final response = await ApiClient.instance.post(
    //   Uri.parse(ApiUrl_Verify.checkAuthen),
    //   body: map,
    // );



    debugPrint('response.statusCode : ${response.statusCode}');
    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      //debugPrint('body : $result');

      //  debugPrint('body2 : ${result.loginid}');

      //   debugPrint('body3 : ${result['msgcode']}');

      if (result['msgcode'] == "201") {
        await prefs.setString("username", result['username']);
        await prefs.setString(
            "loginid", '1322B8B8-28ED-4E8E-B0BE-0008B773FD98');

        await prefs.setString("empcode", result['empcode']);
        await prefs.setString("empfullname", result['empfullname']);

        //debugPrint('Added');
        //debugPrint('Added : ${result['empcode']}');
        //debugPrint('Added : ${result['empfullname']}');
      } else {
        throw Exception('Failed to load data');
      }
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<Map<String, dynamic>> verifyToken(
      String loginId, String username) async {
    final SharedPreferences prefs = await _prefs;
    var result;

    final Map<String, dynamic> dataJson = {
      'loginid': loginId,
      'usrname': username
    };

    final response = await http.post(
      Uri.parse(ApiUrl.verifyToken),
      body: json.encode(dataJson),
      headers: {'Content-Type': 'application/json'},
    );

    // final response = await ApiClient.instance.post(
    //   Uri.parse(ApiUrl.verifyToken),
    //   body: json.encode(dataJson),
    //   headers: {'Content-Type': 'application/json'},
    // );

    debugPrint('url:${ApiUrl.verifyToken}');
    debugPrint('body:${json.encode(dataJson)}');
    debugPrint('response.statusCode:${response.statusCode}');
    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      debugPrint('result : ${result['data']}');
      if (result['data'] != null) {
        await prefs.setString("token_verify", result['data']);
        await prefs.setBool("loginSuccess", true);

        getUser();
        //notifyListeners();
      } else {
        //Object data = Object.fromJson(jsonDecode(body)['data']);
        //throw Exception(data.msgth);
      }
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<Map<String, dynamic>> getConfigFromApi() async {
    var result;

    final Map<String, dynamic> dataJson = {
      'dateFromMobile': DateTime.now().toIso8601String().split('T')[0]
    };

    final response = await http.post(
      Uri.parse(ApiUrl.getConfigFromApi),
      body: json.encode(dataJson),
      headers: {'Content-Type': 'application/json'},
    );

    debugPrint('ApiClient.instance : ${ApiClient.instance}');

    // final response = await ApiClient.instance.post(
    //   Uri.parse(ApiUrl.getConfigFromApi),
    //   body: json.encode(dataJson),
    //   headers: {'Content-Type': 'application/json'},
    // );

    debugPrint('url:${ApiUrl.getConfigFromApi}');
    //debugPrint('body:${json.encode(dataJson)}');
    debugPrint('response.statusCode:${response.statusCode}');
    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      //debugPrint('result : ${result}');
      if (result['status_code'] == '00') {
        //debugPrint('result : ${result['payload']}');
        DateTime currentdate = DateTime.now();

        dynamic payload = result['payload'] as List<dynamic>;

        List is_specialDay = payload.where((element) {
          return element['day_type_code'].toString() == '003';
        }).toList();

        String day_type_code = '';
        if (is_specialDay.length > 0) {
          day_type_code = '003';
        } else {
          if (currentdate.day == 0 || currentdate.day == 6) {
            // Sunday or Saturday
            day_type_code = '002';
          } else {
            day_type_code = '001';
          }
        }

        List workingDay = await payload.where((element) {
          return element['day_type_code'].toString() == day_type_code;
        }).toList();

        debugPrint('workingDay : ${workingDay.length}');

        if (workingDay.isEmpty) {
          debugPrint('day_type_code : $day_type_code');
        } else {
          Getconfigclosesystemmodel res =
              Getconfigclosesystemmodel.fromJson(workingDay[0]);

          //debugPrint('res : ${res.day_type_code}');

          configController.setValue(res);

          debugPrint('res : done');
        }
      }
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<int> storeLocation(
      String username, String lat, String long, String remasks) async {
    var result;

    String token =
        'eyJ1bmlxdWVfbmFtZSI6ImZpZWxkdXNlcjEiLCJuYmYiOjE3MDQ5NDExOTYsImV4cCI6MTcwNDk0NDc5NiwiaWF0IjoxNzA0OTQxMTk2fQ';

    String url =
        "${ApiUrl.addLocationTracking}?username=$username&lat=$lat&lng=$long&remasks=$remasks&token=$token";

    final response = await http.get(
      Uri.parse(url),
    );

    debugPrint(
        'addLocationTracking response.statusCode:${response.statusCode}');
    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      return 200;
    } else {
      return response.statusCode;
    }
    // } else {
    //   //throw Exception('Failed to load data');
    // }
  }

  Future<int> storeLocationInDB(
      String username, String lat, String long, String remasks) async {
    try {
      final database = await DbConfig.instance.database;

      final f = DateFormat('yyyy-MM-dd hh:mm:ss');
      String createdAt = f.format(DateTime.now());

      debugPrint('createdAt : $createdAt');

      int id1 = await database.rawInsert(
          'INSERT INTO M_Location_Tracking(lat ,lng,createdBy,createdAt,remasks) VALUES(?,?,?,?,?)',
          [lat, long, username.trim(), createdAt, remasks]);
      debugPrint('inserted1: $id1');

      return id1;
    } catch (e) {
      debugPrint(e.toString());
      return 0;
    }
  }

  Future<int> callApiToSubmitLog(
      List<MLocationTracking> list_MLocationTracking) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;
    var result;

    String url = "${ApiUrl.addLocationTrackingMulti}";

    debugPrint(
        'addLocationTracking URL :${url}');

    List<dynamic> ListData = [];

    for(int i=0; i < list_MLocationTracking.length; i++) {

      final Map<String, dynamic> dataJson = {
           "username" : list_MLocationTracking[i].username,
            "lat": list_MLocationTracking[i].lat,
            "lng": list_MLocationTracking[i].lng,
            "CreatedBy": list_MLocationTracking[i].createdBy,
            "CreatedAt": list_MLocationTracking[i].createdAt,
            "remasks" : list_MLocationTracking[i].remasks
      };
      ListData.add(dataJson);

    }
    // final Map<String, dynamic> dataJson = {
    //   'contract_no': req.contract_no,
    //   'Action': req.Action,
    //   'Result': req.Result,
    //   'NextAction': req.NextAction,
    //   'NextActionDate': req.NextActionDate,
    //   'DelinquencyReason': req.DelinquencyReason,
    //   'Remarks': req.Remarks,
    //   'ModeOfContact': req.ModeOfContact,
    //   'PlaceOfContact': req.PlaceOfContact,
    //   'PartyContacted': req.PartyContacted,
    //   'ContactNumber': req.ContactNumber,
    //   'Geo': req.Geo,
    //   'SubDistrict': req.SubDistrict,
    //   'District': req.District,
    //   'Province': req.Province,
    //   'ZipCode': req.ZipCode,
    //   'Create_By': user_name,
    //   'PTP_DT': req.PTP_DT,
    //   'PTP_AMT': req.PTP_AMT,
    //   'OS_AMT': req.OS_AMT,
    //   'OD_AMT': req.OD_AMT,
    // };

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode(ListData));

    debugPrint(
        'addLocationTracking response.statusCode:${response.statusCode}');
    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);

      return 200;
    } else {
      return response.statusCode;
    }
  }
}
