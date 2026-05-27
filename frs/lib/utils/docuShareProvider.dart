import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/constants/apiPath.dart';
import 'package:frs/models/Base64Model.dart';
import 'package:frs/models/DocushareModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class DocuShareProvider  with ChangeNotifier {
  //final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  
  Future<DocushareModel> getDocushare(String contract_no) async {
    
    var result;

    final Map<String, dynamic> contractJson = {
      'contract_no': '$contract_no',
    };

    final Map<String, dynamic> dataJson = {
      'user_name': 'FRS|adminfx|G2iOJxmBmQPHhFhL/+7+C3JSQflDl8x+ev642DrGFdQ=',
      'data': contractJson
    };

    String url = ApiDoushareUrl.getDocushare ;//ApiUrl.getDocushare;

    debugPrint('url : $url');
    debugPrint('param : $dataJson');

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          //'Authorization': 'Bearer $token'
        },
        body: json.encode(dataJson));

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['result'] != null) {
        List<dynamic> list_contact_photos =
            result['result']['contract']['contract_photos'] as List;
        debugPrint('list_contact_photos : ${list_contact_photos.length}');

        List<Base64model> contact_photos =
            list_contact_photos.map((e) => Base64model.fromJson(e)).toList();
        if (contact_photos.length == 0) {
          Base64model a = Base64model();
          contact_photos.add(a);
        }

        List<dynamic> list_map_house =
            result['result']['contract']['map_house']['map_photos'] as List;
        List<Base64model> map_house =
            list_map_house.map((e) => Base64model.fromJson(e)).toList();
        if (map_house.length == 0) {
          Base64model a = Base64model();
          map_house.add(a);
        }

        List<dynamic> list_other =
            result['result']['contract']['other']['other_photos'] as List;
        List<Base64model> other =
            list_other.map((e) => Base64model.fromJson(e)).toList();
        if (other.length == 0) {
          Base64model a = Base64model();
          other.add(a);
        }

        List<dynamic> list_field_customer = result['result']['contract']
            ['field_customer']['field_photos'] as List<dynamic>;
        List<Base64model> field_customer =
            list_field_customer.map((e) => Base64model.fromJson(e)).toList();
        debugPrint('field_customer : ${field_customer.length}');
        if (field_customer.length == 0) {
          Base64model a = Base64model();
          field_customer.add(a);
        }

        //DocushareModel res = DocushareModel.fromJson(result['result']['contract_no']) ;
        DocushareModel res = DocushareModel.fromJson(result['result']);

        //res.name = list_contact_photos[0].name ?? '555';

        res.list_contract_photos = contact_photos;
        res.list_map_house = map_house;
        res.list_other = other;
        res.list_field_customer = field_customer;

        //debugPrint('res : ${res.list_contract_photos}');

        return res;
      }
    } else if (response.statusCode == 401) {
      debugPrint('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }



}