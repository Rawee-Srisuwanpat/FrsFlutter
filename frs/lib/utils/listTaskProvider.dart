import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/constants/apiPath.dart';
import 'package:frs/models/AccountDetailModel.dart';
import 'package:frs/models/AddContactNoteReqModel.dart';
import 'package:frs/models/AddressDetailModel.dart';
import 'package:frs/models/Base64Model.dart';
import 'package:frs/models/BillingInvoiceDetailModel.dart';
import 'package:frs/models/CollectionAddressDetailModel.dart';
import 'package:frs/models/ContactNoteCentralizationLoginModel.dart';
import 'package:frs/models/DocushareModel.dart';
import 'package:frs/models/FollowupHistoryModel.dart';
import 'package:frs/models/InquiryContactNoteReqModel.dart';
import 'package:frs/models/ListTaskModel.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ListTaskProvider with ChangeNotifier {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<String> getUsername() async {
    final SharedPreferences prefs = await _prefs;
    String username = prefs.getString("username")!;
    return username;
  }

  Future<String> getEmpFullName() async {
    final SharedPreferences prefs = await _prefs;
    String username = prefs.getString("empfullname")!;
    return username;
  }

  Future<String> getEmpCode() async {
    final SharedPreferences prefs = await _prefs;
    String username = prefs.getString("empcode")!;
    return username;
  }

  Future<String> getTokenString() async {
    final SharedPreferences prefs = await _prefs;
    String token = prefs.getString("token_verify")!;
    return token;
  }

  Map<String, String> getHeader(String token) {
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    };
  }

  Future<List<ListTaskModel>> getCollectionsNew(
      String loginId, String username) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    var result;

    String url = "${ApiUrl.getCollectionsNew}?user_name=$username";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        final List body = result['data'];

        //debugPrint('success1 : ${result['data']}');

        return body.map((e) => ListTaskModel.fromJson(e)).toList();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<ListTaskModel>?> searchCollectionsNew(
      String username, String searchText) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    var result;

    String url =
        "${ApiUrl.searchCollectionsNew}?user_name=$username&searchText=$searchText";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        final List body = result['data'];

        debugPrint('success1 : ${result['data']}');

        return body.map((e) => ListTaskModel.fromJson(e)).toList();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<AccountDetailModel> getAccountDetail(
      String username, String contract_no) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    debugPrint('token : $token');

    var result;

    String url =
        "${ApiUrl.getAccountDetail}?user_name=$username&contract_no=$contract_no";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        debugPrint(
            'getAccountDetail success1 : ${result['data']['data']['fields']}');
        //final List  body = result['data']['data']['fields'];

        //debugPrint('success1 : ${result['data']}');

        //******************************************* */
        //Tab Address Details
        dynamic body_address = result['data']['data']['grids'] as List<dynamic>;

        //debugPrint('getAccountDetail body : ${body_address.toString()}');

        List filter = body_address.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'addrgrid';
        }).toList();
        //debugPrint('getAddressDetail  filter: ${filter.toString()}');

        List<AddressDetailModel> list_address_detail = filter
            .map((e) => AddressDetailModel.fromJson(e['fields']))
            .toList();

        //******************************************* */
        //Tab Collection Address Details
        dynamic body_collection_address =
            result['data']['data']['grids'] as List<dynamic>;

        debugPrint(
            'getAccountDetail body : ${body_collection_address.toString()}');

        List filter_collection = body_collection_address.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'addresstab1';
        }).toList();
        debugPrint('getAddressDetail  filter: ${filter.toString()}');

        List<CollectionAddressDetailModel> list_collection_address_detail =
            filter_collection
                .map((e) => CollectionAddressDetailModel.fromJson(e['fields']))
                .toList();

        debugPrint(
            'list_collection_address_detail : ${list_collection_address_detail.length}');

        //******************************************* */
        //Tab Follow up History

        dynamic body_followup_history =
            result['data']['data']['grids'] as List<dynamic>;

        //debugPrint('getFollowupHistory body : ${body_followup_history.toString()}');

        List filter_followup_history = body_followup_history.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'followupgrid';
        }).toList();

        debugPrint(
            'filter_followup_history  filter: ${filter_followup_history.length}');
        List<FollowupHistoryModel> list_followup_history =
            filter_followup_history
                .map((e) => FollowupHistoryModel.fromJson(e['fields']))
                .toList();

        debugPrint(
            'list_followup_history  filter: ${list_followup_history.length}');

        //******************************************* */
        //Tab BillingInvoice

        dynamic body_billing_invoice =
            result['data']['data']['grids'] as List<dynamic>;

        //debugPrint('body_billing_invoice body : ${body_billing_invoice.toString()}');

        List filter_billing_invoice = body_billing_invoice.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'pmtgrid';
        }).toList();
        debugPrint('getFollowupHistory  filter: ${filter.toString()}');

        List<BillingInvoiceDetailModel> list_billing_invoice =
            filter_billing_invoice
                .map((e) => BillingInvoiceDetailModel.fromJson(e['fields']))
                .toList();

        //******************************************* */
        AccountDetailModel res =
            AccountDetailModel.fromJson(result['data']['data']['fields']);

        res.list_address_detail = list_address_detail;
        res.list_collection_address_detail = list_collection_address_detail;
        res.list_followup_history = list_followup_history;
        res.list_billing_invoice = list_billing_invoice;

        return res;

        //return AccountDetailModel.fromJson(result['data']['data']['fields'] , tmp2);
        //getUser();
        //notifyListeners();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<FollowupHistoryModel>> getContactNoteInquiry(
      ContactNoteCentralizationLoginModel req,
      InquiryContactNoteReqModel note,
      String token) async {
    String url = ApiFollowupUrl.InquirycontactNoteCentralizationEndpoint;

    debugPrint(url);

    final Map<String, dynamic> listNote = {
      'contract_no': note.contract_no,
      'request_no': note.request_no,
      'telephone_no': note.telephone_no,
      'note': note.note,
      'action_code': note.action_code,
      'related_dept_code': note.related_dept_code,
      'related_dept_name': note.related_dept_name,
      'result_code': note.result_code,
      'contact_date': note.contact_date,
      'remind_date': note.remind_date,
      'remind_date_from': note.remind_date_from,
      'remind_date_to': note.remind_date_to,
      'contact_type_name': note.contact_type_name,

      'PTP_Amount': note.PTP_Amount,
      'next_action_code': note.next_action_code,
      'next_result_code': note.next_result_code,
      'collector_code': note.collector_code,
      'collector_team_code': note.collector_team_code,
      'request_doc_flag': note.request_doc_flag,
      'request_doc_other': note.request_doc_other,
      'note_dept_code': note.note_dept_code,
      'create_by': note.create_by,
      //'create_date': note.create_date,
      'update_by': note.update_by,
      'update_date': note.update_date,
      'payment_no': note.payment_no,
      'tel_sms': note.tel_sms,
      'system_code': note.system_code,

      'create_date_from': note.create_date_from,
      'create_date_to': note.create_date_to,
      'contact_date_from': note.contact_date_from,
      'contact_date_to': note.contact_date_to,

      'action_group_code': note.action_group_code,
      'result_group_code': note.result_group_code,
      'user_name': note.user_name,
      'request_doc_flag_index': note.request_doc_flag_index,
    };

    // final List<Map<String, dynamic>> mapList = [];
    // mapList.add(listNote);

    final Map<String, dynamic> page = {'page_no': "1", 'page_size': "20"};

    final Map<String, dynamic> dataJson = {
      'transaction_id': req.transaction_id,
      'data': listNote,
      'page': page,
    };

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode(dataJson));

    debugPrint("req : ${json.encode(dataJson)}");
    debugPrint("response statusCode : ${response.statusCode}");
    if (response.statusCode == 200) {
      var parsed = await json.decode(response.body);

      debugPrint('parsed : ${parsed.toString()}');

      List<FollowupHistoryModel> res = [];

      if (parsed['status']['status_code'] == '00') {
        debugPrint('Success');

        List data = parsed['data'] as List<dynamic>;
        for (int i = 0; i < data.length; i++) {
          debugPrint('Start callInquiry');
          FollowupHistoryModel item = FollowupHistoryModel();

          String tmp = data[i]['create_date'];

          if (tmp != '') {
            DateTime tempDate = DateTime.parse(tmp);

            DateTime newDate = DateTime(
                tempDate.year, tempDate.month, tempDate.day, tempDate.hour +7,tempDate.minute);

            //String? system_code =  data[i]['system_code'] ?? '';
            //if (system_code != '')
             // tmp = DateFormat('yyyy-MM-dd HH:mm').format(newDate);

            debugPrint('tmp : $tmp');

            item.DTA = tmp.split(' ')[0];
            item.DTA_Time = tmp.split(' ')[1].substring(0, 5);
          } else {
            item.DTA = '';
            item.DTA_Time = '';
          }

          item.AC = data[i]['action_code'];

          item.RCD = data[i]['result_code'];
          item.NA = data[i]['next_action_code'];
          item.DNA = data[i]['remind_date'];
          item.RMK = data[i]['note'];
          res.add(item);
        }

        String page = parsed['page']['total_rows'] as String;
        int total_rows = int.parse(page);
        if (total_rows > 20) {
          //debugPrint('page : $page');
          int totalLoop = (total_rows / 20).ceil() - 1;
          int nextPage = 2;

          debugPrint('totalLoop : $totalLoop');

          for (int i = 0; i < totalLoop; i++) {
            debugPrint('Start callInquiryAgain');
            List<FollowupHistoryModel> tmp_result = await callInquiryAgain(
                token, url, nextPage.toString(), req.transaction_id, listNote);

            debugPrint('tmp_result : ${tmp_result.length}');
            for (int j = 0; j < tmp_result.length; j++) {
              res.add(tmp_result[j]);
            }

            nextPage = nextPage + 1;
          }
        }
      } else {
        debugPrint('not Success : ${parsed['status']['status_code']}');
      }

      return res;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<AddressDetailModel>> getAddressDetail(
      String username, String contract_no) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    var result;

    String url =
        "${ApiUrl.getAccountDetail}?user_name=$username&contract_no=$contract_no";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        debugPrint(
            'getAccountDetail success1 : ${result['data']['data']['grids']}');
        dynamic body = result['data']['data']['grids'] as List<dynamic>;

        debugPrint('getAccountDetail body : ${body.toString()}');

        List filter = body.where((element) {
          //element.id == 'addrgrid'
          debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'addrgrid';
        }).toList();
        debugPrint('getAddressDetail  filter: ${filter.toString()}');

        return filter
            .map((e) => AddressDetailModel.fromJson(e['fields']))
            .toList();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<CollectionAddressDetailModel>> getCollectionAddressDetail(
      String username, String contract_no) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    var result;

    String url =
        "${ApiUrl.getAccountDetail}?user_name=$username&contract_no=$contract_no";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        debugPrint(
            'getAccountDetail success1 : ${result['data']['data']['grids']}');
        dynamic body = result['data']['data']['grids'] as List<dynamic>;

        debugPrint('getAccountDetail body : ${body.toString()}');

        List filter = body.where((element) {
          debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'addresstab1';
        }).toList();
        debugPrint('getAddressDetail  filter: ${filter.toString()}');

        return filter
            .map((e) => CollectionAddressDetailModel.fromJson(e['fields']))
            .toList();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<FollowupHistoryModel>> getFollowupHistory(
      String username, String contract_no) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    var result;

    String url =
        "${ApiUrl.getAccountDetail}?user_name=$username&contract_no=$contract_no";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        debugPrint(
            'getFollowupHistory success1 : ${result['data']['data']['grids']}');
        dynamic body = result['data']['data']['grids'] as List<dynamic>;

        debugPrint('getFollowupHistory body : ${body.toString()}');

        List filter = body.where((element) {
          debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'followupgrid';
        }).toList();
        debugPrint('getFollowupHistory  filter: ${filter.toString()}');

        return filter
            .map((e) => FollowupHistoryModel.fromJson(e['fields']))
            .toList();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<BillingInvoiceDetailModel>> getBillingInvoice(
      String username, String contract_no) async {
    // final SharedPreferences prefs = await _prefs;
    // String? token = prefs.getString("token_verify")!;
    String token = await getTokenString();

    var result;

    String url =
        "${ApiUrl.getAccountDetail}?user_name=$username&contract_no=$contract_no";

    debugPrint('url : $url');

    final response = await http.get(
      Uri.parse(url),
      headers: getHeader(token),
    );

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        // await prefs.setString("token_verify", result['data']);
        // await prefs.setBool("loginSuccess", true);

        debugPrint(
            'getFollowupHistory success1 : ${result['data']['data']['grids']}');
        dynamic body = result['data']['data']['grids'] as List<dynamic>;

        debugPrint('getFollowupHistory body : ${body.toString()}');

        List filter = body.where((element) {
          debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'pmtgrid';
        }).toList();
        debugPrint('getFollowupHistory  filter: ${filter.toString()}');

        return filter
            .map((e) => BillingInvoiceDetailModel.fromJson(e['fields']))
            .toList();

        //return AddressDetailModel.fromJson(filter);
        //getUser();
        //notifyListeners();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<AccountDetailModel> getAccountDetailMulti(
      String username, List<ListTaskModel> listTask) async {
    String token = await getTokenString();

    var result;

    String url = "${ApiUrl.getAccountDetailMulti}";

    debugPrint('url : $url');

    List<dynamic> ListData = [];

    for (int i = 0; i < listTask.length; i++) {
      final Map<String, dynamic> dataJson = {
        "username": username,
        "contract_no": listTask[i].applicationid,
      };
      ListData.add(dataJson);
    }
    // ยังไม่เสร็จ

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode(ListData));

    debugPrint('response.statusCode : ${response.statusCode}');

    if (response.statusCode == 200) {
      var body = response.body;
      result = await json.decode(body);
      if (result['data'] != null) {
        debugPrint(
            'getAccountDetail success1 : ${result['data']['data']['fields']}');
        //final List  body = result['data']['data']['fields'];

        //debugPrint('success1 : ${result['data']}');

        //******************************************* */
        //Tab Address Details
        dynamic body_address = result['data']['data']['grids'] as List<dynamic>;

        //debugPrint('getAccountDetail body : ${body_address.toString()}');

        List filter = body_address.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'addrgrid';
        }).toList();
        //debugPrint('getAddressDetail  filter: ${filter.toString()}');

        List<AddressDetailModel> list_address_detail = filter
            .map((e) => AddressDetailModel.fromJson(e['fields']))
            .toList();

        //******************************************* */
        //Tab Collection Address Details
        dynamic body_collection_address =
            result['data']['data']['grids'] as List<dynamic>;

        debugPrint(
            'getAccountDetail body : ${body_collection_address.toString()}');

        List filter_collection = body_collection_address.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'addresstab1';
        }).toList();
        debugPrint('getAddressDetail  filter: ${filter.toString()}');

        List<CollectionAddressDetailModel> list_collection_address_detail =
            filter_collection
                .map((e) => CollectionAddressDetailModel.fromJson(e['fields']))
                .toList();

        debugPrint(
            'list_collection_address_detail : ${list_collection_address_detail.length}');

        //******************************************* */
        //Tab Follow up History

        dynamic body_followup_history =
            result['data']['data']['grids'] as List<dynamic>;

        //debugPrint('getFollowupHistory body : ${body_followup_history.toString()}');

        List filter_followup_history = body_followup_history.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'followupgrid';
        }).toList();

        debugPrint(
            'filter_followup_history  filter: ${filter_followup_history.length}');
        List<FollowupHistoryModel> list_followup_history =
            filter_followup_history
                .map((e) => FollowupHistoryModel.fromJson(e['fields']))
                .toList();

        debugPrint(
            'list_followup_history  filter: ${list_followup_history.length}');

        //******************************************* */
        //Tab BillingInvoice

        dynamic body_billing_invoice =
            result['data']['data']['grids'] as List<dynamic>;

        //debugPrint('body_billing_invoice body : ${body_billing_invoice.toString()}');

        List filter_billing_invoice = body_billing_invoice.where((element) {
          //debugPrint('element : ${element['id']}');
          return element['id'].toString() == 'pmtgrid';
        }).toList();
        debugPrint('getFollowupHistory  filter: ${filter.toString()}');

        List<BillingInvoiceDetailModel> list_billing_invoice =
            filter_billing_invoice
                .map((e) => BillingInvoiceDetailModel.fromJson(e['fields']))
                .toList();

        //******************************************* */
        AccountDetailModel res =
            AccountDetailModel.fromJson(result['data']['data']['fields']);

        res.list_address_detail = list_address_detail;
        res.list_collection_address_detail = list_collection_address_detail;
        res.list_followup_history = list_followup_history;
        res.list_billing_invoice = list_billing_invoice;

        return res;

        //return AccountDetailModel.fromJson(result['data']['data']['fields'] , tmp2);
        //getUser();
        //notifyListeners();
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }
    return result;
  }

  Future<List<FollowupHistoryModel>> callInquiryAgain(
      String token,
      String url,
      String nextPage,
      String? transaction_id,
      Map<String, dynamic> listNote) async {
    final Map<String, dynamic> page = {'page_no': nextPage, 'page_size': "20"};

    final Map<String, dynamic> dataJson = {
      'transaction_id': transaction_id,
      'data': listNote,
      'page': page,
    };

    final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: json.encode(dataJson));
    List<FollowupHistoryModel> res = [];

    debugPrint("req : ${json.encode(dataJson)}");
    debugPrint("response statusCode : ${response.statusCode}");

    if (response.statusCode == 200) {
      var parsed = await json.decode(response.body);

      if (parsed['status']['status_code'] == '00') {
        List data = parsed['data'] as List<dynamic>;
        for (int i = 0; i < data.length; i++) {
          FollowupHistoryModel item = FollowupHistoryModel();

          String tmp = data[i]['create_date'];

          

          if (tmp != '') {
            DateTime tempDate = DateTime.parse(tmp);

            DateTime newDate = DateTime(
                tempDate.year, tempDate.month, tempDate.day, tempDate.hour +7,tempDate.minute);


            //String? system_code =  data[i]['system_code'] ?? '';
            // if (system_code != '')
             // tmp = DateFormat('yyyy-MM-dd HH:mm').format(newDate);

             debugPrint('tmp : $tmp');

            item.DTA = tmp.split(' ')[0];

            item.DTA_Time = tmp.split(' ')[1].substring(0, 5);
          } else {
            item.DTA = '';
            item.DTA_Time = '';
          }

          item.AC = data[i]['action_code'];

          item.RCD = data[i]['result_code'];
          item.NA = data[i]['next_action_code'];
          item.DNA = data[i]['remind_date'];
          item.RMK = data[i]['note'];
          res.add(item);
        }

        debugPrint("response length : ${res.length}");
      } else {
        debugPrint('not Success : ${parsed['status']['status_code']}');
        debugPrint('not Success : ${parsed['status']['status_desc']}');
      }
    } else {
      debugPrint('not Success');
    }
    return res;
  }

/*
  Future<DocushareModel> getDocushare(String contract_no) async {
    
    var result;

    final Map<String, dynamic> contractJson = {
      'contract_no': '$contract_no',
    };

    final Map<String, dynamic> dataJson = {
      'user_name': 'FRS|adminfx|G2iOJxmBmQPHhFhL/+7+C3JSQflDl8x+ev642DrGFdQ=',
      'data': contractJson
    };

    String url = ApiUrl.getDocushare;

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


  */
}
