import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/constants/apiPath.dart';
import 'package:frs/models/UploadFileModel.dart';
import 'package:frs/models/VisitFeeModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:http/http.dart' as http;

class VisitFeeProvider with ChangeNotifier {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<String> getUsername() async {
    final SharedPreferences prefs = await _prefs;
    String username = prefs.getString("username")!;
    return username;
  }

  Future<VisitFeeModel> saveVisitfee(
      String contract_no,
      String user_name,
      String remasks,
      String latlong,
      Uploadfilemodel? file1,
      Uploadfilemodel? file2,
      Uploadfilemodel? file3) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    String url = ApiUrl.saveVisitFee;

    debugPrint(url);

    Map<String, String> header = {'Authorization': 'Bearer $token'};

    var request = http.MultipartRequest("POST", Uri.parse(url));

    request.headers.addAll(header);

    request.fields['contract_no'] = contract_no;
    request.fields['user_name'] = user_name;
    request.fields['action'] = 'VS';
    request.fields['result'] = 'EVID';
    request.fields['contact_number'] = '';
    request.fields['remark'] = remasks;
    //request.fields['subDistrict'] = null;
    // request.fields['district'] = null;
    // request.fields['province'] = null;
    // request.fields['zipCode'] = null;
    request.fields['latlong'] = latlong;

    if (file1 != null) {
      request.files.add(http.MultipartFile.fromBytes(
          'inputFile', file1.byte!.toList(),
          filename: file1.fileName));
    }

    if (file2 != null) {
      request.files.add(http.MultipartFile.fromBytes(
          'inputFile', file2.byte!.toList(),
          filename: file2.fileName));
    }

    if (file3 != null) {
      request.files.add(http.MultipartFile.fromBytes(
          'inputFile', file3.byte!.toList(),
          filename: file3.fileName));
    }

    final streamedResponse = await request.send();

    var response = await http.Response.fromStream(streamedResponse);

    debugPrint("response statusCode : ${response.statusCode}");
    if (response.statusCode == 200) {
      debugPrint("Uploaded!");

      var parsed = jsonDecode(response.body);

      return VisitFeeModel.fromJson(parsed);

      //debugPrint(response.data);
    }else if (response.statusCode == 401)  {
      throw Exception('401');
    }
    else {
      throw Exception('Failed to load data');
    }

    return result;
  }

  Future<VisitFeeModel> saveDraftVisitfee(
      String contract_no,
      String user_name,
      String remasks,
      String latlong,
      Uploadfilemodel? file1,
      Uploadfilemodel? file2,
      Uploadfilemodel? file3) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    String url = ApiUrl.saveVisitFee;

    debugPrint(url);

    Map<String, String> header = {'Authorization': 'Bearer $token'};

    var request = http.MultipartRequest("POST", Uri.parse(url));

    request.headers.addAll(header);

    request.fields['contract_no'] = contract_no;
    request.fields['user_name'] = user_name;
    request.fields['action'] = 'VS';
    request.fields['result'] = 'EVID';
    request.fields['contact_number'] = '';
    request.fields['remark'] = remasks;
    //request.fields['subDistrict'] = null;
    // request.fields['district'] = null;
    // request.fields['province'] = null;
    // request.fields['zipCode'] = null;
    request.fields['latlong'] = latlong;

    if (file1 != null) {
      request.files.add(http.MultipartFile.fromBytes(
          'inputFile', file1.byte!.toList(),
          filename: file1.fileName));
    }

    if (file2 != null) {
      request.files.add(http.MultipartFile.fromBytes(
          'inputFile', file2.byte!.toList(),
          filename: file2.fileName));
    }

    if (file3 != null) {
      request.files.add(http.MultipartFile.fromBytes(
          'inputFile', file3.byte!.toList(),
          filename: file3.fileName));
    }

    final streamedResponse = await request.send();

    var response = await http.Response.fromStream(streamedResponse);

    debugPrint("response statusCode : ${response.statusCode}");
    if (response.statusCode == 200) {
      debugPrint("Uploaded!");

      var parsed = jsonDecode(response.body);

      return VisitFeeModel.fromJson(parsed);

      //debugPrint(response.data);
    }else if (response.statusCode == 401)  {
      throw Exception('401');
    }
    else {
      throw Exception('Failed to load data');
    }

    return result;
  }


}
