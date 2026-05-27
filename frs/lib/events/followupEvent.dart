import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:frs/comm/showDialogScal.dart';
import 'package:frs/constants/DbConfig.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/models/AddContactNoteReqModel.dart';
import 'package:frs/models/ContactNoteCentralizationLoginModel.dart';
import 'package:frs/models/FollowUpReqModel.dart';
import 'package:frs/models/FollowupMasterModel.dart';
import 'package:frs/models/dropdownMaster/PayloadActionCodeDetailModel.dart';
import 'package:frs/models/dropdownMaster/PayloadActionCodeModel.dart';
import 'package:frs/models/dropdownMaster/PayloadCommonModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeDetailModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeModel.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:frs/utils/followupProvider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';



getDropDownListMasterDataService(BuildContext context, String username1) async {
  try {
    FollowupProvider followupProvider = context.read<FollowupProvider>();

    String isConnected = await checkInternet(context);

    if (isConnected == 'connected') {
      var result = await followupProvider.getDropDownListMaster(username1);

      
      // for(int i =0 ; i< result.action_code_detail.length; i++) {
      //   storeActionDetailToDB(result.action_code_detail[i].action_code , result.action_code_detail[i].result_code);
      // }

      //debugPrint('result : $result');
      //debugPrint('action_code_detail : ${result.action_code_detail}');
      return result;
    } else {
      return getDropDownListMasterFromDbService();
    }
  } catch (ex) {
    debugPrint('ex : ${ex.toString()}');

    if (ex.toString() == '401') {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute<void>(
            builder: (BuildContext context) => LoginScreen(title: appName)),
        ModalRoute.withName('/login'),
      );
    }
  }
}

getDropDownListMasterFromDbService() async {
  try {
    final database = await DbConfig.instance.database;
    FollowupmasterModel ressult_all = FollowupmasterModel();

    List<Map> list = await database.rawQuery('SELECT * FROM action_Code');
    ressult_all.action_code = [];
    for (int i = 0; i < list.length; i++) {
      PayloadactioncodeModel ressult = PayloadactioncodeModel();
      ressult.action_code = list[i]['code'];
      ressult.action_name = list[i]['value'];
      ressult_all.action_code.add(ressult);
    }

    List<Map> list_resultDetail =
        await database.rawQuery('SELECT * FROM result_Code_detail');
    ressult_all.result_code_detail = [];
    for (int i = 0; i < list_resultDetail.length; i++) {
      Payloadresultcodedetailmodel ressult = Payloadresultcodedetailmodel();
      //ressult.action_code = list_resultDetail[i]['code'];
      ressult.result_code = list_resultDetail[i]['code'];
      ressult.a_system_code = '';
      ressult.r_system_code = '18CBE0CC-368E-4A76-96BB-39386542AA55';

      ressult.action_code = list_resultDetail[i]['action_code'];
      ressult_all.result_code_detail.add(ressult);
    }

    List<Map> list_action_Detail =
        await database.rawQuery('SELECT * FROM action_Code_detail');
    ressult_all.action_code_detail = [];
    for (int i = 0; i < list_action_Detail.length; i++) {
      Payloadactioncodedetailmodel ressult = Payloadactioncodedetailmodel();
      ressult.action_code = list_action_Detail[i]['code'];
      ressult.a_system_code = '18CBE0CC-368E-4A76-96BB-39386542AA55';

      ressult.result_code = list_action_Detail[i]['result_code'];
      //ressult. = list[i]['value'];
      ressult_all.action_code_detail.add(ressult);
    }

    List<Map> list_result =
        await database.rawQuery('SELECT * FROM result_Code');
    ressult_all.result_code = [];
    for (int i = 0; i < list_result.length; i++) {
      Payloadresultcodemodel ressult = Payloadresultcodemodel();
      ressult.result_code = list_result[i]['code'];
      ressult.result_name = list_result[i]['value'];
      ressult.PTPOptionYN = 'Y';
      ressult_all.result_code.add(ressult);
    }

    List<Map> list_mode_of_contact =
        await database.rawQuery('SELECT * FROM mode_of_contact');
    ressult_all.mode_of_contact = [];
    for (int i = 0; i < list_mode_of_contact.length; i++) {
      Payloadcommonmodel ressult = Payloadcommonmodel();
      ressult.code = list_mode_of_contact[i]['code'];
      ressult.value = list_mode_of_contact[i]['value'];
      //ressult.valueTh = 'Y';
      ressult_all.mode_of_contact.add(ressult);
    }

    List<Map> list_place_of_contact =
        await database.rawQuery('SELECT * FROM place_of_contact');
    ressult_all.place_of_contact = [];
    for (int i = 0; i < list_place_of_contact.length; i++) {
      Payloadcommonmodel ressult = Payloadcommonmodel();
      ressult.code = list_place_of_contact[i]['code'];
      ressult.value = list_place_of_contact[i]['value'];
      //ressult.valueTh = 'Y';
      ressult_all.place_of_contact.add(ressult);
    }

    List<Map> list_party_of_contact =
        await database.rawQuery('SELECT * FROM party_of_contact');
    ressult_all.party_of_contact = [];
    for (int i = 0; i < list_party_of_contact.length; i++) {
      Payloadcommonmodel ressult = Payloadcommonmodel();
      ressult.code = list_party_of_contact[i]['code'];
      ressult.value = list_party_of_contact[i]['value'];
      //ressult.valueTh = 'Y';
      ressult_all.party_of_contact.add(ressult);
    }

    List<Map> list_delinquency_reason =
        await database.rawQuery('SELECT * FROM delinquency_reason');
    ressult_all.delinquency_reason = [];
    for (int i = 0; i < list_delinquency_reason.length; i++) {
      Payloadcommonmodel ressult = Payloadcommonmodel();
      ressult.code = list_delinquency_reason[i]['code'];
      ressult.value = list_delinquency_reason[i]['value'];
      //ressult.valueTh = 'Y';
      ressult_all.delinquency_reason.add(ressult);
    }

    database.close();
    return ressult_all;
  } catch (e) {
    debugPrint(e.toString());
  }
}

saveFollowupDataService(
    BuildContext context,
    String username1,
    Followupreqmodel req,
    List<Payloadresultcodemodel> resultCode_toShowPTP,
    String emp_code,
    String emp_fullname,
    String action_code,
    String result_code) async {
  FollowupProvider followupProvider = context.read<FollowupProvider>();

  var result = await followupProvider.saveFollowup(username1, req);
  debugPrint('result : $result');

  if (result != null) {
    Addcontactnotereqmodel noteReq =
        createNoteRequest(resultCode_toShowPTP, req, emp_code, emp_fullname);
    noteReq.REF_ID = BigInt.parse(result); //contactNote_id

    final actiontext = action_code.split(' ');
    noteReq.action_code_desc = actiontext.last;

    final resulttext = result_code.split(' ');
    noteReq.result_code_desc = resulttext.last;
    loginContactNoteCentralization(context, noteReq);

    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(content: Text('บันทึกข้อมูลสำเร็จ')),
    // );

    openDialogSuccessScal(context, 'Success', 'บันทึกข้อมูลสำเร็จ');
    return;

    // Navigator.popUntil(context, ModalRoute.withName('/'));
    // Navigator.pushNamed(context, '/home');
  } else {
    //   if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('บันทึกข้อมูลไม่สำเร็จ  try again!'),
      ),
    );
  }

  //return result;
}

saveDraftFollowupDataService(
    BuildContext context,
    String username1,
    Followupreqmodel req,
    List<Payloadresultcodemodel> resultCode_toShowPTP,
    String emp_code,
    String emp_fullname,
    String action_code,
    String result_code) async {
  FollowupProvider followupProvider = context.read<FollowupProvider>();

  String json = """
  {
      "contract_no" : "${req.contract_no}",
      "Action" : "${req.Action}",
      "Result" : "${req.Result}",
      "NextAction" : "${req.NextAction ?? "0"}",
      "NextActionDate" : "${req.NextActionDate ?? "Optional"}",
      "DelinquencyReason" : "${req.DelinquencyReason}",
      "Remarks" : "${req.Remarks}",
      "ModeOfContact" : "${req.ModeOfContact}",
      "PlaceOfContact" : "${req.PlaceOfContact}",
      "PartyContacted" : "${req.PartyContacted}",
      "ContactNumber" :  "${req.ContactNumber ??  "" }",
      "Geo" : "${req.Geo}",
      "SubDistrict" : "${req.SubDistrict ?? ""}",
      "District" : "${req.District ?? ""}",
      "Province" : "${req.Province ?? ""}",
      "ZipCode" : "${req.ZipCode ?? ""}",
      "Create_By" : "$username1",
      "PTP_DT" : "${req.PTP_DT}",
      "PTP_AMT" : "${req.PTP_AMT}",
      "OS_AMT" : "${req.OS_AMT}",
      "OD_AMT" : "${req.OD_AMT}"
    }
    """;

  storeToDB(json,req);

  // var result = await followupProvider.saveFollowup(username1, req);
  // debugPrint('result : $result');

  //if (result != null) {
  // Addcontactnotereqmodel noteReq =
  //     createNoteRequest(resultCode_toShowPTP, req, emp_code, emp_fullname);
  // noteReq.REF_ID = BigInt.parse(result); //contactNote_id

  // final actiontext = action_code.split(' ');
  // noteReq.action_code_desc = actiontext.last;

  // final resulttext = result_code.split(' ');
  // noteReq.result_code_desc = resulttext.last;
  // loginContactNoteCentralization(context, noteReq);

  openDialogSuccessScal(context, 'Success', 'บันทึกข้อมูลสำเร็จ');
  return;

  // Navigator.popUntil(context, ModalRoute.withName('/'));
  // Navigator.pushNamed(context, '/home');
  // } else {
  //   //   if (!context.mounted) return;
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text('บันทึกข้อมูลไม่สำเร็จ  try again!'),
  //     ),
  //   );
  // }

  //return result;
}

void storeToDB(String json,Followupreqmodel req) async {
  try {
    Database database = await DbConfig.instance.database;

    debugPrint('database isOpen : ${database.isOpen}');

    // Insert some records in a transaction
    await database.transaction((txn) async {
      int id1 = await txn
          .rawInsert('INSERT INTO trans_follow_up(json) VALUES(?)' , [json]);
      debugPrint('inserted1: $id1');
    });

    // Get the records
    List<Map> list = await database.rawQuery('SELECT * FROM trans_follow_up');

    debugPrint(list.toString());

    debugPrint(list[0]['json']);
    await database.close();
  } catch (e) {
    debugPrint(e.toString());
  }
}

void loginContactNoteCentralization(
    BuildContext context, Addcontactnotereqmodel note) async {
  ContactNoteCentralizationLoginModel req = ContactNoteCentralizationLoginModel(
      transaction_id: getTransaction_id(), data: null);

  FollowupProvider followupProvider = context.read<FollowupProvider>();

  String token = await followupProvider.loginContactNoteCentralization(req);
  //debugPrint('token in  loginContactNoteCentralization : ${token}');

  if (token != null) {
    await followupProvider.callContactNoteCentralizationFollowUp(
        req, note, token);
  }
}

// void callContactNoteCentralization(BuildContext context ,Addcontactnotereqmodel note,String token) async {
//   ContactNoteCentralizationLoginModel req =
//   ContactNoteCentralizationLoginModel(transaction_id: getTransaction_id() ,data: null);

//   FollowupProvider followupProvider = context.read<FollowupProvider>();

//   //debugPrint('token in  loginContactNoteCentralization : ${token}');
// }

String getTransaction_id() {
  DateTime d = DateTime.now();
  String month =
      (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
  String day = (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();

  String hour =
      (d.hour.toString().length == 1) ? "0${d.hour}" : d.hour.toString();

  String minutes =
      (d.minute.toString().length == 1) ? "0${d.minute}" : d.minute.toString();
  String dateStr =
      '${d.year}$month$day$hour$minutes${d.millisecond.toString()}';
  return dateStr;
}

Addcontactnotereqmodel createNoteRequest(
    List<Payloadresultcodemodel> resultCode_toShowPTP,
    Followupreqmodel req,
    String emp_Code,
    String emp_fullName) {
  String username = 'hirun_s';
  // username: string = 'hirun_s'
  // password: string = 'Summit2027'
  // authen_type: string = 'System'

  final AccountDetails_Controller = Get.put(AccountDetailsController());
  final posts = AccountDetails_Controller.posts;

  DateTime now = DateTime.now();

  if (now.isUtc) {
    //now = now.add(const Duration(hours: 7));
  }else {
     now = now.toUtc();
     //now = now.add(const Duration(hours: 7));
  }

  bool isExists = resultCode_toShowPTP.where((z) {
    return z.result_code == req.Result;
  }).isNotEmpty;

  Addcontactnotereqmodel note = Addcontactnotereqmodel(
      contract_no: req.contract_no,
      request_no: '',
      telephone_no: req.ContactNumber,
      note: req.Remarks,
      action_code: req.Action,
      related_dept_code: '',
      result_code: req.Result,
      contact_date: ConvertDateFormat(posts.DISDATE),
      remind_date: isExists ? req.PTP_DT : '1900-01-01 00:00:00',
      PTP_Amount:
          (req.PTP_AMT == '') ? '0.0' : req.PTP_AMT!.replaceAll(',', ''),
      next_action_code: req.NextAction,
      next_result_code: '',
      collector_code: req.Create_By,
      collector_team_code: '',
      request_doc_flag: '',
      request_doc_other: '',
      note_dept_code: '',
      create_by: username,
      create_date: now.toString(),
      update_by: username,
      update_date: now.toString(),
      payment_no: '',
      tel_sms: '',
      REF_ID: BigInt.zero,
      action_group_code: '',
      result_group_code: '',
      contact_type_name: '',
      emp_Code: emp_Code, // sessionStorage.getItem('empcode'),

      cus_full_name: '${posts.FN} ${posts.LN}',
      action_code_desc: req.Action,
      result_code_desc: req.Result,
      collector_name: emp_fullName, //sessionStorage.getItem('empName'),
      related_dept_name: '',
      legal_act: '',
      actual_cc: '',
      membership_status: '',
      member_code: '',
      membership_date_from: null,
      membership_date_to: null,
      membership_date_cancel: null);

  return note;
}

ConvertDateFormat(String? disdate) {
  String res = DateTime.now().toString();
  if (disdate != null && disdate.length == 10) {
    final contact_date = disdate.split('/');
    res =
        '${contact_date[2].toString()}-${contact_date[1].toString()}-${contact_date[0].toString()} 00:00:00';
  }
  return res;
}

processDraft( BuildContext context,String username1) async {
  try {
    Database database = await DbConfig.instance.database;

    FollowupProvider followupProvider = context.read<FollowupProvider>();

    // Get the records
    List<Map> list = await database.rawQuery('SELECT * FROM trans_follow_up');
     debugPrint('trans_follow_up : ${list.length}');

    String json = '';
    // String json = '''
    // {
    //  "contract_no" : 919000009222787
    // }
    // ''';

    // debugPrint('json : ${json}');
    //  Map value = jsonDecode(json);
    //   debugPrint('json : ${value['contract_no']}');
    String message = '';
    for (int i = 0; i < list.length; i++) {
      json = list[i]['json'];

      debugPrint('json : ${json}');

      Map value = jsonDecode(json);
      debugPrint('json : ${value['contract_no']}');

      Followupreqmodel req = Followupreqmodel();

       req.contract_no = value['contract_no'];
       req.Action = value['Action'];
       req.Result = value['Result'];
       req.NextAction = value['NextAction'];
       req.NextActionDate = value['NextActionDate'];
       req.DelinquencyReason = value['DelinquencyReason'];
       req.Remarks = value['Remarks'];
       req.ModeOfContact = value['ModeOfContact'];
       req.PlaceOfContact = value['PlaceOfContact'];
       req.PartyContacted = value['PartyContacted'];
       req.ContactNumber = value['ContactNumber'];
       req.Geo = value['Geo'];
       req.SubDistrict  = value['SubDistrict'];
       req.District  = value['District'];
       req.Province  = value['Province'];
       req.ZipCode  = value['ZipCode'];
       req.Create_By  = value['Create_By'];
       req.PTP_DT  = value['PTP_DT'];
       req.PTP_AMT  = value['PTP_AMT'];
       req.OS_AMT  = value['OS_AMT'];
       req.OD_AMT  = value['OD_AMT'];


      // debugPrint('req.contract_no : ${req.contract_no}');
      var result = await followupProvider.saveFollowup(username1, req);

      if (result != null) {
        message += '${req.contract_no} Success' ;
      }else {
        message += '${req.contract_no} Fail' ;
      }
    }

    // if (list.length > 0) {
    //    openDialogSuccessScal(context, 'Success', message);
    // }else {
    //   openDialogSuccessScal(context, 'Success ไม่มีรายการที่ Draft', message);
    // }

    await database.close();
  } catch (e) {
    debugPrint(e.toString());
  }
}

void storeActionDetailToDB(String? actionCode,String? resultCode) async {
  try {
    final database = await DbConfig.instance.database;

     var result = await database.rawQuery(
        "SELECT COUNT(*) FROM action_Code_detail WHERE code = ? and result_code = ? ",[actionCode , resultCode]);
    int? count = Sqflite.firstIntValue(result);

    if (count == 0) {
      
    
    await database.transaction((txn) async {
        int id1 = await txn.rawInsert("""
        INSERT INTO action_Code_detail(code ,result_code)
        VALUES(?,?)
        """,[actionCode , resultCode]);
        debugPrint('inserted1: $id1');
    });
    
    }

   
    await database.close();
  } catch (e) {
    debugPrint(e.toString());
  }
}