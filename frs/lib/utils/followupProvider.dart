import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/constants/apiPath.dart';
import 'package:frs/models/AddContactNoteReqModel.dart';
import 'package:frs/models/ContactNoteCentralizationLoginModel.dart';
import 'package:frs/models/FollowUpReqModel.dart';
import 'package:frs/models/FollowupMasterModel.dart';
import 'package:frs/models/UploadFileModel.dart';
import 'package:frs/models/VisitFeeModel.dart';
import 'package:frs/models/dropdownMaster/PayloadActionCodeDetailModel.dart';
import 'package:frs/models/dropdownMaster/PayloadActionCodeModel.dart';
import 'package:frs/models/dropdownMaster/PayloadCommonModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeDetailModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:http/http.dart' as http;

class FollowupProvider with ChangeNotifier {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<String> getUsername() async {
    final SharedPreferences prefs = await _prefs;
    String username = prefs.getString("username")!;
    return username;
  }

  Future<FollowupmasterModel> getDropDownListMaster(
    String user_name,
  ) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    String url = ApiUrl.getDropDownListMaster;

    debugPrint(url);

    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
      //body: json.encode(dataJson)
    );

    debugPrint("response statusCode : ${response.statusCode}");
    if (response.statusCode == 200) {
      //debugPrint("Uploaded!");

      //var parsed = jsonDecode(response.body);

      var parsed = await json.decode(response.body);

      List<Payloadactioncodedetailmodel> list_action_detail =
          getActionDetail(parsed);
      //debugPrint('list_action_detail : ${list_action_detail.length}');

      List<Payloadresultcodedetailmodel> list_result_detail =
          getResultDetail(parsed);
      //debugPrint('list_result_detail : ${list_result_detail.length}');

      List<PayloadactioncodeModel> list_action_code = getActionCode(parsed);
      //debugPrint('list_action_code : ${list_action_code.length}');

      List<Payloadresultcodemodel> list_result_code = getResultCode(parsed);
      //debugPrint('list_result_code : ${list_result_code.length}');

      List<Payloadcommonmodel> list_delinquency_reason =
          getDelinquency_reason(parsed);
      //debugPrint('list_delinquency_reason : ${list_delinquency_reason.length}');

      List<Payloadcommonmodel> list_ModeOfContact = getModeOfContact(parsed);
      List<Payloadcommonmodel> list_PlaceOfContact = getPlaceOfContact(parsed);
      List<Payloadcommonmodel> list_PartyContacted = getPartyContacted(parsed);

      List<Payloadresultcodemodel> list_resultCode_toShowPTP =
          getResultCode_toShowPTP(parsed);

      var res = FollowupmasterModel.fromJson();

      res.action_code_detail = list_action_detail;
      res.result_code_detail = list_result_detail;
      res.action_code = list_action_code;
      res.result_code = list_result_code;

      res.next_action_code = list_action_code;

      res.delinquency_reason = list_delinquency_reason;
      res.mode_of_contact = list_ModeOfContact;
      res.place_of_contact = list_PlaceOfContact;
      res.party_of_contact = list_PartyContacted;
      res.resultCode_toShowPTP = list_resultCode_toShowPTP;

      //debugPrint('res.action_code : ${res.action_code}');

      return res;

      //debugPrint(response.data);
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }

    return result;
  }

  List<PayloadactioncodeModel> getActionCode(parsed) {
    dynamic body_action_code = parsed['payload_action_code'] as List<dynamic>;

    List<PayloadactioncodeModel> list_action_code = [];
    for (int i = 0; i < body_action_code.length; i++) {
      PayloadactioncodeModel a =
          PayloadactioncodeModel.fromJson(body_action_code[i]);
      list_action_code.add(a);
    }
    return list_action_code;
  }

  List<Payloadresultcodemodel> getResultCode(parsed) {
    dynamic body_result_code = parsed['payload_result_code'] as List<dynamic>;
    List<Payloadresultcodemodel> list_result_code = [];
    for (int i = 0; i < body_result_code.length; i++) {
      Payloadresultcodemodel a =
          Payloadresultcodemodel.fromJson(body_result_code[i]);
      list_result_code.add(a);
      //debugPrint('a : ${a.action_code}');
    }
    return list_result_code;
  }

  List<Payloadactioncodedetailmodel> getActionDetail(parsed) {
    dynamic body_action_code_detail =
        parsed['payload_action_code_detail'] as List<dynamic>;
    //debugPrint('c : ${body_action_code_detail.length}');

    List<Payloadactioncodedetailmodel> list_action_code_detail = [];
    for (int i = 0; i < body_action_code_detail.length; i++) {
      Payloadactioncodedetailmodel a =
          Payloadactioncodedetailmodel.fromJson(body_action_code_detail[i]);
      //debugPrint('a : ${a.id}');
      list_action_code_detail.add(a);
    }
    //debugPrint('a : ${list_action_code_detail.length}');

    return list_action_code_detail;
  }

  List<Payloadresultcodedetailmodel> getResultDetail(parsed) {
    dynamic body_result_code_detail =
        parsed['payload_result_code_detail'] as List<dynamic>;
    List<Payloadresultcodedetailmodel> list_result_code_detail = [];
    for (int i = 0; i < body_result_code_detail.length; i++) {
      Payloadresultcodedetailmodel a =
          Payloadresultcodedetailmodel.fromJson(body_result_code_detail[i]);
      list_result_code_detail.add(a);
    }
    return list_result_code_detail;
  }

  List<Payloadcommonmodel> getDelinquency_reason(parsed) {
    dynamic body_Delinquency_reason =
        parsed['payload_delinquency_reason'] as List<dynamic>;
    List<Payloadcommonmodel> list_Delinquency_reason = [];
    for (int i = 0; i < body_Delinquency_reason.length; i++) {
      Payloadcommonmodel a =
          Payloadcommonmodel.fromJson(body_Delinquency_reason[i]);
      list_Delinquency_reason.add(a);
    }
    return list_Delinquency_reason;
  }

  List<Payloadcommonmodel> getModeOfContact(parsed) {
    dynamic body_ModeOfContact =
        parsed['payload_mode_of_contact'] as List<dynamic>;
    List<Payloadcommonmodel> list_ModeOfContact = [];
    for (int i = 0; i < body_ModeOfContact.length; i++) {
      Payloadcommonmodel a = Payloadcommonmodel.fromJson(body_ModeOfContact[i]);
      list_ModeOfContact.add(a);
    }
    return list_ModeOfContact;
  }

  List<Payloadcommonmodel> getPlaceOfContact(parsed) {
    dynamic body_PlaceOfContact =
        parsed['payload_place_of_contact'] as List<dynamic>;
    List<Payloadcommonmodel> list_PlaceOfContact = [];
    for (int i = 0; i < body_PlaceOfContact.length; i++) {
      Payloadcommonmodel a =
          Payloadcommonmodel.fromJson(body_PlaceOfContact[i]);
      list_PlaceOfContact.add(a);
    }
    return list_PlaceOfContact;
  }

  List<Payloadcommonmodel> getPartyContacted(parsed) {
    dynamic body_PartyContacted =
        parsed['payload_party_contacted'] as List<dynamic>;
    List<Payloadcommonmodel> list_PartyContacted = [];
    for (int i = 0; i < body_PartyContacted.length; i++) {
      Payloadcommonmodel a =
          Payloadcommonmodel.fromJson(body_PartyContacted[i]);
      list_PartyContacted.add(a);
    }
    return list_PartyContacted;
  }

  List<Payloadresultcodemodel> getResultCode_toShowPTP(parsed) {
    dynamic body_result_code = parsed['payload_result_code'] as List<dynamic>;
    List<Payloadresultcodemodel> list_result_code = [];
    for (int i = 0; i < body_result_code.length; i++) {
      Payloadresultcodemodel a =
          Payloadresultcodemodel.fromJson(body_result_code[i]);

      if (a.PTPOptionYN == 'Y') list_result_code.add(a);
      //debugPrint('a : ${a.action_code}');
    }
    return list_result_code;
  }

  Future<String> saveFollowup(String user_name, Followupreqmodel req) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    String url = ApiUrl.saveFollowUP;

    debugPrint(url);

    final Map<String, dynamic> dataJson = {
      'contract_no': req.contract_no,
      'Action': req.Action,
      'Result': req.Result,
      'NextAction': req.NextAction,
      'NextActionDate': req.NextActionDate,
      'DelinquencyReason': req.DelinquencyReason,
      'Remarks': req.Remarks,
      'ModeOfContact': req.ModeOfContact,
      'PlaceOfContact': req.PlaceOfContact,
      'PartyContacted': req.PartyContacted,
      'ContactNumber': req.ContactNumber,
      'Geo': req.Geo,
      'SubDistrict': req.SubDistrict,
      'District': req.District,
      'Province': req.Province,
      'ZipCode': req.ZipCode,
      'Create_By': user_name,
      'PTP_DT': req.PTP_DT,
      'PTP_AMT': req.PTP_AMT,
      'OS_AMT': req.OS_AMT,
      'OD_AMT': req.OD_AMT,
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

      if (parsed['status_code'].toString() == '00') {
        List res = parsed['payload'] as List;
        return res.first['contact_id'].toString();
      } else {
        throw Exception('Failed to load data');
      }
    } else if (response.statusCode == 401) {
      throw Exception('401');
    } else {
      throw Exception('Failed to load data');
    }

    return result;
  }

  Future<String> loginContactNoteCentralization(
      ContactNoteCentralizationLoginModel req) async {
    final SharedPreferences prefs = await _prefs;
    String? token = prefs.getString("token_verify")!;

    var result;

    String url = ApiFollowupUrl.login;

    debugPrint(url);

    String username = 'hirun_s';
    String password = 'Summit2027';
    String authen_type = 'System';

    // Login login = Login(
    //   username: username,
    //   password:  password ,
    //   authen_type:  authen_type
    // );

    // req.data = login;

    final Map<String, dynamic> login = {
      'username': '$username',
      'password': '$password',
      'authen_type': '$authen_type',
    };

    final Map<String, dynamic> dataJson = {
      'transaction_id': req.transaction_id,
      'data': login,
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

      if (parsed['status']['status_code'].toString() == '00') {
        //debugPrint('parsed : ${parsed['token'].toString()}');
        return '${parsed['token'].toString()}';
      } else {
        throw Exception('Failed to load data');
      }
    } else {
      throw Exception('Failed to load data');
    }

    return result;
  }

  Future<void> callContactNoteCentralizationFollowUp(
      ContactNoteCentralizationLoginModel req,
      Addcontactnotereqmodel note,
      String token) async {
    String url = ApiFollowupUrl.contactNoteCentralizationEndpoint;

    debugPrint(url);

    final Map<String, dynamic> listNote = {
      'contract_no': note.contract_no,
      'request_no': note.request_no,
      'telephone_no': note.telephone_no,
      'note': note.note,
      'action_code': note.action_code,
      'related_dept_code': note.related_dept_code,
      'result_code': note.result_code,
      'contact_date': note.contact_date,
      'remind_date': note.remind_date,
      'PTP_Amount': note.PTP_Amount,
      'next_action_code': note.next_action_code,
      'next_result_code': note.next_result_code,
      'collector_code': note.collector_code,
      'collector_team_code': note.collector_team_code,
      'request_doc_flag': note.request_doc_flag,
      'request_doc_other': note.request_doc_other,
      'note_dept_code': note.note_dept_code,
      'create_by': note.create_by,
      'create_date': note.create_date,
      'update_by': note.update_by,
      'update_date': note.update_date,
      'payment_no': note.payment_no,
      'tel_sms': note.tel_sms,
      'REF_ID': note.REF_ID!.toInt(),
      'action_group_code': note.action_group_code,
      'result_group_code': note.result_group_code,
      'contact_type_name': note.contact_type_name,
      'emp_Code': note.emp_Code,
      'cus_full_name': note.cus_full_name,
      'action_code_desc': note.action_code_desc,
      'result_code_desc': note.result_code_desc,
      'collector_name': note.collector_name,
      'related_dept_name': note.related_dept_name,
      'legal_act': note.legal_act,
      'actual_cc': note.actual_cc,
      'membership_status': note.membership_status,
      'member_code': note.member_code,
      'membership_date_from': note.membership_date_from,
      'membership_date_to': note.membership_date_to,
      'membership_date_cancel': note.membership_date_cancel,
    };

    final List<Map<String, dynamic>> mapList = [];
    mapList.add(listNote);

    final Map<String, dynamic> dataJson = {
      'transaction_id': req.transaction_id,
      'data': mapList,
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
    } else {
      throw Exception('Failed to load data');
    }
  }
}
