import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:frs/comm/showDialogScal.dart';
import 'package:frs/constants/DbConfig.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/events/followupEvent.dart';
import 'package:frs/models/AddContactNoteReqModel.dart';
import 'package:frs/models/FollowUpReqModel.dart';
import 'package:frs/models/UploadFileModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeModel.dart';
import 'package:frs/utils/visitfeeProvider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';

saveVisitFeeService(
  BuildContext context,
  String contact_number,
  String remasks,
  String latlong,
  Uploadfilemodel? file1,
  Uploadfilemodel? file2,
  Uploadfilemodel? file3,
  List<Payloadresultcodemodel> resultCode_toShowPTP,
  String emp_code,
  String emp_fullname,
) async {
  VisitFeeProvider visitfeeProvider = context.read<VisitFeeProvider>();
  var username = await visitfeeProvider.getUsername();

  debugPrint('username : $username');
  //debugPrint('byte : ${file1.toString()}');
  var result = await visitfeeProvider.saveVisitfee(
      contact_number, username, remasks, latlong, file1, file2, file3);

  debugPrint('result : ${result.data}');
  if (result.data != null) {
    //   if (!context.mounted) return;
    String contactNote_id = result.data ?? '';

    Followupreqmodel req = Followupreqmodel();
    req.contract_no = contact_number;
    req.ContactNumber = '';
    req.Remarks = remasks;
    req.Action = 'VS';
    req.Result = 'EVID';
    req.PTP_AMT = '';
    req.Create_By = username;

    Addcontactnotereqmodel noteReq =
        createNoteRequest(resultCode_toShowPTP, req, emp_code, emp_fullname);
    noteReq.REF_ID = BigInt.parse(contactNote_id); //contactNote_id
    noteReq.action_code_desc = 'Visit Fee';
    noteReq.result_code_desc = 'Evident';

    loginContactNoteCentralization(context, noteReq);

    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(content: Text('บันทึกข้อมูลสำเร็จ')),
    // );

    openDialogSuccessScal(context, 'Success', 'บันทึกข้อมูลสำเร็จ');
    return;
    // Navigator.popUntil(context,  ModalRoute.withName('/') );
    // Navigator.pushNamed(context, '/home');
  } else {
    //   if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('บันทึกข้อมูลไม่สำเร็จ  try again!'),
      ),
    );
  }
}

saveDraftVisitFeeService(
  BuildContext context,
  String contact_number,
  String remasks,
  String latlong,
  Uploadfilemodel? file1,
  Uploadfilemodel? file2,
  Uploadfilemodel? file3,
  List<Payloadresultcodemodel> resultCode_toShowPTP,
  String emp_code,
  String emp_fullname,
) async {
  VisitFeeProvider visitfeeProvider = context.read<VisitFeeProvider>();
  var username = await visitfeeProvider.getUsername();
  debugPrint('Json 0 ');
  String json = """
  {
    "contract_no" : "$contact_number" ,
    "user_name"   : "$username" ,
    "action"      : "VS",
    "result"      : "EVID" ,
    "contact_number" : "",
    "remark"      : "$remasks" ,
    "subDistrict" : null,
    "district" : null ,
    "province" : null ,
    "zipCode"  : null ,
    "latlong"     : "$latlong" ,
    "inputFile1_byte"  : ${file1?.byte.toString()} ,
    "inputFile1_name"  : "${file1?.fileName.toString() ?? ""}" ,
    "inputFile2_byte"  : ${file2?.byte.toString() ?? null} ,
    "inputFile2_name"  : "${file2?.fileName.toString() ?? ""}" ,
    "inputFile3_byte"  : ${file3?.byte.toString() ?? null} ,
    "inputFile3_name"  : "${file3?.fileName.toString() ?? ""}" 
  }
  """;
  debugPrint('Json');
  storeToDB(json);

  // debugPrint('username : $username');
  // //debugPrint('byte : ${file1.toString()}');
  // var result = await visitfeeProvider.saveVisitfee(
  //     contact_number, username, remasks, latlong, file1, file2, file3);

  // debugPrint('result : ${result.data}');
  // if (result.data != null) {
  //   //   if (!context.mounted) return;
  //   String contactNote_id = result.data ?? '';

  //   Followupreqmodel req = Followupreqmodel();
  //   req.contract_no = contact_number;
  //   req.ContactNumber = '';
  //   req.Remarks = remasks;
  //   req.Action = 'VS';
  //   req.Result = 'EVID';
  //   req.PTP_AMT = '';
  //   req.Create_By = username;

  //   Addcontactnotereqmodel noteReq =
  //       createNoteRequest(resultCode_toShowPTP, req, emp_code, emp_fullname);
  //   noteReq.REF_ID = BigInt.parse(contactNote_id); //contactNote_id
  //   noteReq.action_code_desc = 'Visit Fee';
  //   noteReq.result_code_desc = 'Evident';

  //   loginContactNoteCentralization(context, noteReq);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('บันทึกข้อมูลสำเร็จ')),
  );

  openDialogSuccessScal(context, 'Success', 'บันทึกข้อมูลสำเร็จ');
  return;
  // } else {
  //   //   if (!context.mounted) return;
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text('บันทึกข้อมูลไม่สำเร็จ  try again!'),
  //     ),
  //   );
  // }
}

void storeToDB(String json) async {
  try {
    Database database = await DbConfig.instance.database;

    debugPrint('database isOpen : ${database.isOpen}');

    // Insert some records in a transaction
    await database.transaction((txn) async {
      int id1 = await txn
          .rawInsert('INSERT INTO trans_visit_fee(json) VALUES(?)', [json]);
      debugPrint('inserted1: $id1');
    });

    // Get the records
    List<Map> list = await database.rawQuery('SELECT * FROM trans_visit_fee');

    debugPrint(list.toString());

    debugPrint(list[0]['json']);
    await database.close();
  } catch (e) {
    debugPrint(e.toString());
  }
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

processDraftVisitFee(BuildContext context) async {
  try {
    Database database = await DbConfig.instance.database;
    VisitFeeProvider visitfeeProvider = context.read<VisitFeeProvider>();

    // Get the records
    List<Map> list = await database.rawQuery('SELECT * FROM trans_visit_fee');
    debugPrint('trans_visit_fee : ${list.length}');
    String json = '';
    String message = '';
    for (int i = 0; i < list.length; i++) {
      json = list[i]['json'];

      debugPrint('json : ${json}');

      Map value = jsonDecode(json);
      debugPrint('json : ${value['contract_no']}');

      String contact_number = value['contract_no'];
      String username = value['user_name'];
      String remasks = value['remark'];
      String latlong = value['latlong'];

      Uploadfilemodel? file1 = null;
      if (value['inputFile1_byte'] != null) {
        List<int> intList = value['inputFile1_byte'].cast<int>().toList();
        Uint8List? byte = Uint8List.fromList(intList);

        String? fileName = value['inputFile1_name'];
        file1 = Uploadfilemodel(byte, fileName);
      }

      Uploadfilemodel? file2 = null;
      if (value['inputFile2_byte'] != null) {
        List<int> intList = value['inputFile2_byte'].cast<int>().toList();
        Uint8List? byte = Uint8List.fromList(intList);

        String? fileName = value['inputFile2_name'];
        file2 = Uploadfilemodel(byte, fileName);
      }

      Uploadfilemodel? file3 = null;
      if (value['inputFile3_byte'] != null) {
        List<int> intList = value['inputFile3_byte'].cast<int>().toList();
        Uint8List? byte = Uint8List.fromList(intList);

        String? fileName = value['inputFile3_name'];
        file3 = Uploadfilemodel(byte, fileName);
      }

      var result = await visitfeeProvider.saveVisitfee(
          contact_number, username, remasks, latlong, file1, file2, file3);

      if (result != null) {
        message += '${contact_number} Success';

        int count = await database.rawDelete(
            "DELETE FROM trans_visit_fee WHERE id = ?", [list[i]['id']]);

        debugPrint('deleteted : $count');
      } else {
        message += '${contact_number} Fail';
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
