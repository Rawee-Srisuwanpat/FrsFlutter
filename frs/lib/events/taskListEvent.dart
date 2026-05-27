import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:frs/constants/DbConfig.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/events/followupEvent.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/models/AccountDetailModel.dart';
import 'package:frs/models/AddContactNoteReqModel.dart';
import 'package:frs/models/ContactNoteCentralizationLoginModel.dart';
import 'package:frs/models/InquiryContactNoteReqModel.dart';
import 'package:frs/models/ListTaskModel.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:frs/utils/followupProvider.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';

getCollectionsNewService(BuildContext context, String username1) async {
  try {
    String isConnected = await checkInternet(context);
    if (isConnected == 'connected') {
      ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
      var username = await listTaskProvider.getUsername();
      var result = await listTaskProvider.getCollectionsNew('id', username);
      return result;
    } else {
      throw ("Please Connect Internet");
      return getPostsFromDbService();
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

searchCollectionsNewService(
    BuildContext context, String username1, String searchText) async {
  try {
    String isConnected = await checkInternet(context);

    if (isConnected == 'connected') {
      ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

      var username = await listTaskProvider.getUsername();
      var result =
          await listTaskProvider.searchCollectionsNew(username, searchText);
      return result;
    } else {
      throw ("Please Connect Internet");
      return searchPostsFromDbService(username1, searchText);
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

getAccountDetailDataService(
    BuildContext context, String username1, String contract_no) async {
  try {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

    String isConnected = await checkInternet(context);
    debugPrint('isConnected : $isConnected');
    if (isConnected == 'connected') {
      var result =
          await listTaskProvider.getAccountDetail(username1, contract_no);

      FollowupProvider followupProvider = context.read<FollowupProvider>();
      ContactNoteCentralizationLoginModel req = ContactNoteCentralizationLoginModel(
      transaction_id: getTransaction_id(), data: null);
      String token = await followupProvider.loginContactNoteCentralization(req);

      InquiryContactNoteReqModel note = InquiryContactNoteReqModel();
      note.contract_no = contract_no ;  //contract_no;  //'0503700095341'
      note.request_no = "";
      note.telephone_no = "";
      note.note = "";
      note.action_code = "";
      note.related_dept_code = "";
      note.related_dept_name = "";

      note.result_code = "";
      note.remind_date = "";
      note.remind_date_from = "";
      note.remind_date_to = "";
      note.contact_type_name = "";
      
      
      note.PTP_Amount = "";
      note.next_action_code = "";
      note.next_result_code = "";
      note.collector_code = "";
      note.collector_team_code = "";
      note.request_doc_flag = "";
      note.request_doc_other = "";
      note.note_dept_code = "";
      
      note.create_by = "";
      note.update_by = "";
      note.update_date = "";
      note.payment_no = "";
      note.tel_sms = "";
      note.system_code = "";
      note.create_date_from = "";
      note.create_date_to = "";
      note.contact_date_from = "";
      note.contact_date_to = "";


      note.action_group_code = "";
      note.result_group_code = "";
      note.user_name = "";
      note.request_doc_flag_index = "";



      //var resultContactNote =await listTaskProvider.getContactNoteInquiry(req,note,token);
      //debugPrint('resultContactNote.length : ${resultContactNote.length}');

      //result.list_followup_history =[];
      // if (resultContactNote.length != 0) {
      //   result.list_followup_history = resultContactNote;
      // }

        for(int i =0; i< result.list_followup_history.length; i++){
          var inputFormat = DateFormat('dd/MM/yyyy');
          var date1 = inputFormat.parse(result.list_followup_history[i].DTA ?? '');

          var outputFormat = DateFormat('yyyy-MM-dd');
          var date2 = outputFormat.format(date1); // 2019-08-18
          
          result.list_followup_history[i].DTA = date2.toString();
        }

      result.list_followup_history.sort( (a,b) {
           int compare = a.DTA!.compareTo(b.DTA ?? '') ;

           if (compare == 0 ){

            return a.DTA_Time!.compareTo(b.DTA_Time ?? '');

           }else {
             return compare;
           }
      });

      //   result.list_followup_history.sort( (a,b) => 
      //       a.DTA_Time!.compareTo(b.DTA_Time ?? '') 
      //   );

      result.list_followup_history = result.list_followup_history.reversed.toList();

        for(int i =0; i< result.list_followup_history.length; i++){
          var inputFormat = DateFormat('yyyy-MM-dd');
          var date1 = inputFormat.parse(result.list_followup_history[i].DTA ?? '');

          var outputFormat = DateFormat('dd/MM/yyyy');
          var date2 = outputFormat.format(date1); // 2019-08-18
          
          result.list_followup_history[i].DTA = date2.toString();
        }

        


        for(int i =0; i< result.list_billing_invoice.length; i++){
          var inputFormat = DateFormat('dd/MM/yyyy');
          var date1 = inputFormat.parse(result.list_billing_invoice[i].DTTR ?? '');

          var outputFormat = DateFormat('yyyy-MM-dd');
          var date2 = outputFormat.format(date1); // 2019-08-18
          
          result.list_billing_invoice[i].DTTR = date2.toString();
        }


        result.list_billing_invoice.sort( (a,b) {
             return a.DTTR!.compareTo(b.DTTR ?? '');
        });

        result.list_billing_invoice = result.list_billing_invoice.reversed.toList();

         for(int i =0; i< result.list_billing_invoice.length; i++){
          var inputFormat = DateFormat('yyyy-MM-dd');
          var date1 = inputFormat.parse(result.list_billing_invoice[i].DTTR ?? '');

          var outputFormat = DateFormat('dd/MM/yyyy');
          var date2 = outputFormat.format(date1); // 2019-08-18
          
          result.list_billing_invoice[i].DTTR = date2.toString();
        }

      storeAccountDetailToDbService(result);

      debugPrint('contract_no : $contract_no');
      return result;
    } else {
      throw ("Please Connect Internet");
      return getAccountDetailDataFromDbService(username1, contract_no);
    }

    //debugPrint('result getAccountDetailDataService : ${result.ADDR}');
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

Future<String?> getAccountDetailDataServiceForStoreinDB(
    BuildContext context, String username1, String contract_no) async {
  try {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

    String isConnected = await checkInternet(context);
    if (isConnected == 'connected') {
      String result0 = await checlExistsAccountDetailDataFromDbService(
          username1, contract_no);

      debugPrint('checlExistsAccountDetailDataFromDbService : ${result0}');

      if (result0 == 'not found') {
        var result =
            await listTaskProvider.getAccountDetail(username1, contract_no);

        //storeAccountDetailToDbService(result);

        //return result0;
      }

      debugPrint('contract_no : $contract_no');
      return result0;
    } else {
      //return getAccountDetailDataFromDbService(username1, contract_no);
    }

    //debugPrint('result getAccountDetailDataService : ${result.ADDR}');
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

getAddressDetailDataService(
    BuildContext context, String username1, String contract_no) async {
  try {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

    var result =
        await listTaskProvider.getAddressDetail(username1, contract_no);

    //debugPrint('result address : ${result.length}');

    return result;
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

getCollectionAddressDetailDataService(
    BuildContext context, String username1, String contract_no) async {
  try {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    var result = await listTaskProvider.getCollectionAddressDetail(
        username1, contract_no);
    //debugPrint('getCollectionAddressDetailDataService result address : ${result.length}');
    return result;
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

getFollowUpHistoryDataService(
    BuildContext context, String username1, String contract_no) async {
  try {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

    var result =
        await listTaskProvider.getFollowupHistory(username1, contract_no);

    //debugPrint('result address : ${result.length}');

    return result;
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

getBillingInvoiceDataService(
    BuildContext context, String username1, String contract_no) async {
  try {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

    var result =
        await listTaskProvider.getBillingInvoice(username1, contract_no);

    //debugPrint('result address : ${result.length}');

    return result;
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

storePostsToDbService(ListTaskModel post) async {
  try {
    final database = await DbConfig.instance.database;

    var result = await database.rawQuery(
        "SELECT COUNT(*) FROM task_list WHERE applicationid = ? ",
        [post.applicationid]);
    int? count = Sqflite.firstIntValue(result);

    if (count == 0) {
      await database.transaction((txn) async {
        int id1 = await txn.rawInsert(
            'INSERT INTO task_list(applicationid ,OSAMT,ODAMT ,NM ,IsActive ,ADDR,AsOfDate) VALUES(?,?,?,?,?,?,?)',
            [
              post.applicationid,
              post.OSAMT,
              post.ODAMT,
              post.NM,
              post.IsActive,
              post.ADDR,
              getDateFormat()
            ]);

        debugPrint('inserted1: $id1');
      });
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

deleteAllPostsToDbService() async {
  try {
    final database = await DbConfig.instance.database;
    // int count = await database.rawDelete(
    //     "DELETE FROM task_list WHERE AsOfDate <> '${getDateFormat()}' ");

    int count = await database.rawDelete("DELETE FROM task_list  ");
    debugPrint('deleted : $count');
  } catch (e) {
    debugPrint(e.toString());
  }
}

deleteAllAccountDetailToDbService() async {
  try {
    final database = await DbConfig.instance.database;
    // int count = await database.rawDelete(
    //     "DELETE FROM account_detail WHERE AsOfDate <> '${getDateFormat()}' ");

    int count = await database.rawDelete("DELETE FROM account_detail  ");
    debugPrint('deleted : $count');
  } catch (e) {
    debugPrint(e.toString());
  }
}

deletePostsToDbService() async {
  try {
    final database = await DbConfig.instance.database;
    int count = await database.rawDelete(
        "DELETE FROM task_list WHERE AsOfDate <> '${getDateFormat()}' ");

    //int count = await database.rawDelete("DELETE FROM task_list  ");
    debugPrint('deleted : $count');
  } catch (e) {
    debugPrint(e.toString());
  }
}

deleteAccountDetailToDbService() async {
  try {
    final database = await DbConfig.instance.database;
    int count = await database.rawDelete(
        "DELETE FROM account_detail WHERE AsOfDate <> '${getDateFormat()}' ");

    //int count = await database.rawDelete("DELETE FROM account_detail  ");
    debugPrint('deleted : $count');
  } catch (e) {
    debugPrint(e.toString());
  }
}

storeAccountDetailToDbService(AccountDetailModel post) async {
  try {
    final database = await DbConfig.instance.database;

    var result = await database.rawQuery(
        "SELECT COUNT(*) FROM account_detail WHERE LANO = ? ", [post.LANO]);
    int? count = Sqflite.firstIntValue(result);

    if (count == 0) {
      await database.transaction((txn) async {
        int id1 = await txn.rawInsert("""
        INSERT INTO account_detail(
        LANO,LCNO,FN,LN,GEN,
        CMS,OCC,INCOMEDATE,ADDR,nnnnnn,
        nnnn,PHONE1,PHONE2,PHONE3,PHONE4,
        
        ITYPE,IGROUPCUSTOMER,
        SZRULE1,SZRULE2,SZRULE3,SZRULE4,SZRULE5,
        SZRULE6,SZRULE7,SZRULE8,SZRULE9,SZRULE10,

        OSAMT,ODAMT,LNAMT  ,ODPERIOD  ,PDC  ,
        PF  ,DD  ,BC  ,CTRUNK  ,LATLONG  ,
        DS  ,CYDAY  ,PDESC  ,LICNUM  ,CARPROV  ,
        ENGNUM  ,CHASISNUM  ,BRAND  ,MODEL  ,APPCOL  ,
        INSTALLMENT_AMOUNT  ,INTEREST_OVERDUE  ,FVISITFEE  ,FMINDUEVISITFEE  ,FMINODAMOUNT  ,
        SZLATESTVISITFEETYPE  ,TPENALCHRG  ,CANCELFEE  ,DISDATE  ,LSTPMTDT  ,
        LSTAMTPAID  ,INSTDT  ,
        
        TYP  ,
        AD1  ,
        AD2  ,
        CT  ,
        AsOfDate 

        ) VALUES(
         ?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,
         ?,?,?,?,?,?,?,?,?,?,?,?,?,
         ?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,
         ?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,
         ?,?,?,?
         )
        """, [
          post.LANO,
          post.LCNO,
          post.FN,
          post.LN,
          post.GEN,
          post.CMS,
          post.OCC,
          post.INCOMEDATE,
          post.ADDR,
          post.nnnnnn,
          post.nnnn,
          post.PHONE1,
          post.PHONE2,
          post.PHONE3,
          post.PHONE4,
          post.ITYPE,
          post.IGROUPCUSTOMER,
          post.SZRULE1,
          post.SZRULE2,
          post.SZRULE3,
          post.SZRULE4,
          post.SZRULE5,
          post.SZRULE6,
          post.SZRULE7,
          post.SZRULE8,
          post.SZRULE9,
          post.SZRULE10,
          post.OSAMT,
          post.ODAMT,
          post.LNAMT,
          post.ODPERIOD,
          post.PDC,
          post.PF,
          post.DD,
          post.BC,
          post.CTRUNK,
          post.LATLONG,
          post.DS,
          post.CYDAY,
          post.PDESC,
          post.LICNUM,
          post.CARPROV,
          post.ENGNUM,
          post.CHASISNUM,
          post.BRAND,
          post.MODEL,
          post.APPCOL,
          post.INSTALLMENT_AMOUNT,
          post.INTEREST_OVERDUE,
          post.FVISITFEE,
          post.FMINDUEVISITFEE,
          post.FMINODAMOUNT,
          post.SZLATESTVISITFEETYPE,
          post.TPENALCHRG,
          post.CANCELFEE,
          post.DISDATE,
          post.LSTPMTDT,
          post.LSTAMTPAID,
          post.INSTDT,
          post.TYP,
          post.AD1,
          post.AD2,
          post.CT,
          getDateFormat()
        ]);

        debugPrint('inserted1: $id1');
      });
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

searchPostsFromDbService(String username, String searchText) async {
  try {
    debugPrint('username : $username');
    final database = await DbConfig.instance.database;
    List<Map> list = await database.rawQuery(
        "SELECT * FROM task_list WHERE applicationid LIKE '%$searchText%'");

    List<ListTaskModel> ressult_list = [];
    for (int i = 0; i < list.length; i++) {
      ListTaskModel ressult = ListTaskModel();
      ressult.applicationid = list[i]['applicationid'];
      ressult.OSAMT = list[i]['OSAMT'];
      ressult.ODAMT = list[i]['ODAMT'];
      ressult.NM = list[i]['NM'];
      ressult.IsActive = list[i]['IsActive'];
      ressult.ADDR = list[i]['ADDR'];

      ressult_list.add(ressult);
    }
    database.close();
    return ressult_list;
  } catch (e) {
    debugPrint(e.toString());
  }
}

getPostsFromDbService() async {
  try {
    final database = await DbConfig.instance.database;
    List<Map> list = await database.rawQuery('SELECT * FROM task_list');

    List<ListTaskModel> ressult_list = [];
    for (int i = 0; i < list.length; i++) {
      ListTaskModel ressult = ListTaskModel();
      ressult.applicationid = list[i]['applicationid'];
      ressult.OSAMT = list[i]['OSAMT'];
      ressult.ODAMT = list[i]['ODAMT'];
      ressult.NM = list[i]['NM'];
      ressult.IsActive = list[i]['IsActive'];
      ressult.ADDR = list[i]['ADDR'];

      ressult_list.add(ressult);
    }
    database.close();
    return ressult_list;
  } catch (e) {
    debugPrint(e.toString());
  }
}

checlExistsAccountDetailDataFromDbService(
    String username1, String contract_no) async {
  try {
    final database = await DbConfig.instance.database;
    List<Map> list = await database
        .rawQuery("SELECT * FROM account_detail where LANO ='${contract_no}' ");

    debugPrint('contract_no : ${contract_no}');
    if (list.isNotEmpty) {
      debugPrint('list.isNotEmpty');
      /*
      AccountDetailModel ressult = AccountDetailModel();
      ressult.LANO = list[0]['LANO'];
      ressult.LCNO = list[0]['LCNO'];
      ressult.FN = list[0]['FN'];
      ressult.LN = list[0]['LN'];
      ressult.GEN = list[0]['GEN'];
      ressult.CMS = list[0]['CMS'];
      ressult.OCC = list[0]['OCC'];

      ressult.INCOMEDATE = list[0]['INCOMEDATE'];
      ressult.ADDR = list[0]['ADDR'];
      ressult.nnnnnn = list[0]['nnnnnn'];
      ressult.nnnn = list[0]['nnnn'];

      ressult.PHONE1 = list[0]['PHONE1'];
      ressult.PHONE2 = list[0]['PHONE2'];
      ressult.PHONE3 = list[0]['PHONE3'];
      ressult.PHONE4 = list[0]['PHONE4'];

      //Tab2
      ressult.ITYPE = list[0]['ITYPE'];
      ressult.IGROUPCUSTOMER = list[0]['IGROUPCUSTOMER'];
      ressult.SZRULE1 = list[0]['SZRULE1'];
      ressult.SZRULE2 = list[0]['SZRULE2'];
      ressult.SZRULE3 = list[0]['SZRULE3'];
      ressult.SZRULE4 = list[0]['SZRULE4'];
      ressult.SZRULE5 = list[0]['SZRULE5'];
      ressult.SZRULE6 = list[0]['SZRULE6'];
      ressult.SZRULE7 = list[0]['SZRULE7'];
      ressult.SZRULE8 = list[0]['SZRULE8'];
      ressult.SZRULE9 = list[0]['SZRULE9'];
      ressult.SZRULE10 = list[0]['SZRULE10'];

      //Tab3
      ressult.OSAMT = list[0]['OSAMT'];
      ressult.ODAMT = list[0]['ODAMT'];
      ressult.LNAMT = list[0]['LNAMT'];
      ressult.ODPERIOD = list[0]['ODPERIOD'];
      ressult.PDC = list[0]['PDC'];
      ressult.PF = list[0]['PF'];
      ressult.DD = list[0]['DD'];
      ressult.BC = list[0]['BC'];
      ressult.CTRUNK = list[0]['CTRUNK'];
      ressult.LATLONG = list[0]['LATLONG'];
      ressult.DS = list[0]['DS'];
      ressult.CYDAY = list[0]['CYDAY'];
      ressult.PDESC = list[0]['PDESC'];
      ressult.LICNUM = list[0]['LICNUM'];
      ressult.CARPROV = list[0]['CARPROV'];
      ressult.ENGNUM = list[0]['ENGNUM'];
      ressult.CHASISNUM = list[0]['CHASISNUM'];
      ressult.BRAND = list[0]['BRAND'];
      ressult.MODEL = list[0]['MODEL'];
      ressult.APPCOL = list[0]['APPCOL'];
      ressult.INSTALLMENT_AMOUNT = list[0]['INSTALLMENT_AMOUNT'];
      ressult.INTEREST_OVERDUE = list[0]['INTEREST_OVERDUE'];
      ressult.FVISITFEE = list[0]['FVISITFEE'];
      ressult.FMINDUEVISITFEE = list[0]['FMINDUEVISITFEE'];
      ressult.FMINODAMOUNT = list[0]['FMINODAMOUNT'];
      ressult.SZLATESTVISITFEETYPE = list[0]['SZLATESTVISITFEETYPE'];
      ressult.TPENALCHRG = list[0]['TPENALCHRG'];
      ressult.CANCELFEE = list[0]['CANCELFEE'];
      ressult.DISDATE = list[0]['DISDATE'];
      ressult.LSTPMTDT = list[0]['LSTPMTDT'];
      ressult.LSTAMTPAID = list[0]['LSTAMTPAID'];
      ressult.INSTDT = list[0]['INSTDT'];

      ressult.TYP = list[0]['TYP'];
      ressult.AD1 = list[0]['AD1'];
      ressult.AD2 = list[0]['AD2'];
      ressult.CT = list[0]['CT'];

      //return ressult;
      */
      return 'found';
    } else {
      return 'not found';
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

countExistsAccountDetailDataFromDbService() async {
  try {
    final database = await DbConfig.instance.database;

    var result = await database.rawQuery(
      "SELECT COUNT(*) FROM M_Location_Tracking  ",
    );
    int? count = Sqflite.firstIntValue(result);

    return count;
  } catch (e) {
    debugPrint(e.toString());
  }
}

getAccountDetailDataFromDbService(String username1, String contract_no) async {
  try {
    final database = await DbConfig.instance.database;
    List<Map> list = await database
        .rawQuery("SELECT * FROM account_detail where LANO ='${contract_no}' ");

    if (list.isNotEmpty) {
      debugPrint('list.isNotEmpty');

      AccountDetailModel ressult = AccountDetailModel();
      ressult.LANO = list[0]['LANO'];
      ressult.LCNO = list[0]['LCNO'];
      ressult.FN = list[0]['FN'];
      ressult.LN = list[0]['LN'];
      ressult.GEN = list[0]['GEN'];
      ressult.CMS = list[0]['CMS'];
      ressult.OCC = list[0]['OCC'];

      ressult.INCOMEDATE = list[0]['INCOMEDATE'];
      ressult.ADDR = list[0]['ADDR'];
      ressult.nnnnnn = list[0]['nnnnnn'];
      ressult.nnnn = list[0]['nnnn'];

      ressult.PHONE1 = list[0]['PHONE1'];
      ressult.PHONE2 = list[0]['PHONE2'];
      ressult.PHONE3 = list[0]['PHONE3'];
      ressult.PHONE4 = list[0]['PHONE4'];

      //Tab2
      ressult.ITYPE = list[0]['ITYPE'];
      ressult.IGROUPCUSTOMER = list[0]['IGROUPCUSTOMER'];
      ressult.SZRULE1 = list[0]['SZRULE1'];
      ressult.SZRULE2 = list[0]['SZRULE2'];
      ressult.SZRULE3 = list[0]['SZRULE3'];
      ressult.SZRULE4 = list[0]['SZRULE4'];
      ressult.SZRULE5 = list[0]['SZRULE5'];
      ressult.SZRULE6 = list[0]['SZRULE6'];
      ressult.SZRULE7 = list[0]['SZRULE7'];
      ressult.SZRULE8 = list[0]['SZRULE8'];
      ressult.SZRULE9 = list[0]['SZRULE9'];
      ressult.SZRULE10 = list[0]['SZRULE10'];

      //Tab3
      ressult.OSAMT = list[0]['OSAMT'];
      ressult.ODAMT = list[0]['ODAMT'];
      ressult.LNAMT = list[0]['LNAMT'];
      ressult.ODPERIOD = list[0]['ODPERIOD'];
      ressult.PDC = list[0]['PDC'];
      ressult.PF = list[0]['PF'];
      ressult.DD = list[0]['DD'];
      ressult.BC = list[0]['BC'];
      ressult.CTRUNK = list[0]['CTRUNK'];
      ressult.LATLONG = list[0]['LATLONG'];
      ressult.DS = list[0]['DS'];
      ressult.CYDAY = list[0]['CYDAY'];
      ressult.PDESC = list[0]['PDESC'];
      ressult.LICNUM = list[0]['LICNUM'];
      ressult.CARPROV = list[0]['CARPROV'];
      ressult.ENGNUM = list[0]['ENGNUM'];
      ressult.CHASISNUM = list[0]['CHASISNUM'];
      ressult.BRAND = list[0]['BRAND'];
      ressult.MODEL = list[0]['MODEL'];
      ressult.APPCOL = list[0]['APPCOL'];
      ressult.INSTALLMENT_AMOUNT = list[0]['INSTALLMENT_AMOUNT'];
      ressult.INTEREST_OVERDUE = list[0]['INTEREST_OVERDUE'];
      ressult.FVISITFEE = list[0]['FVISITFEE'];
      ressult.FMINDUEVISITFEE = list[0]['FMINDUEVISITFEE'];
      ressult.FMINODAMOUNT = list[0]['FMINODAMOUNT'];
      ressult.SZLATESTVISITFEETYPE = list[0]['SZLATESTVISITFEETYPE'];
      ressult.TPENALCHRG = list[0]['TPENALCHRG'];
      ressult.CANCELFEE = list[0]['CANCELFEE'];
      ressult.DISDATE = list[0]['DISDATE'];
      ressult.LSTPMTDT = list[0]['LSTPMTDT'];
      ressult.LSTAMTPAID = list[0]['LSTAMTPAID'];
      ressult.INSTDT = list[0]['INSTDT'];

      ressult.TYP = list[0]['TYP'];
      ressult.AD1 = list[0]['AD1'];
      ressult.AD2 = list[0]['AD2'];
      ressult.CT = list[0]['CT'];

      return ressult;
    } else {
      //return 'not found';
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

String getDateFormat() {
  DateTime d = DateTime.now();
  String month =
      (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
  String day = (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();

  String dateStr = '${d.year}-$month-$day';
  return dateStr;
}

callGetCollectionsMultiService(BuildContext context ,List<ListTaskModel> listTask) async {
  try {
    UserProvider userProvider = context.read<UserProvider>();
    var username = await userProvider.getUsername();

     ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();

    // var result =
    //       await listTaskProvider.getAccountDetailMulti(username, listTask);

  } catch (e) {
    debugPrint(e.toString());
  }
}
