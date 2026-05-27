import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:frs/constants/DbConfig.dart';
import 'package:frs/events/getConfigCloseSystemEvent.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/M_Location_Tracking.dart';
import 'package:frs/models/UserStoreModel.dart';
import 'package:frs/utils/loginProvider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/userProvider.dart';

//check internet
checkService() async {
  try {
    // ConfigSystemClose a = ConfigSystemClose();
    // if (a.getIsSystemClose()) throw Exception(a.get_message_close_system());

     return "connected";

    final loginUrl = dotenv.get('LOGIN', fallback: 'fail');

    debugPrint('checkService url : $loginUrl');

    final result = await InternetAddress.lookup(loginUrl);
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      return "connected";
    }
  } on SocketException catch (_) {
    throw Exception('Connection Internet Fail');
  }
}

checkInternet(BuildContext context) async {
  try {
    final loginUrl = dotenv.get('LOGIN', fallback: 'fail');
    debugPrint('checkInternet url :$loginUrl');

    final result = await InternetAddress.lookup(loginUrl);
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      // String? ss = ModalRoute.of(context)?.settings.name;
      // debugPrint('ss : $ss');

      // if (ss != null) {
      // Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

      // await _prefs.then((value) async {
      //   String token = value.getString("token_verify") ?? '';
      //   bool loginSuccess = value.getBool("loginSuccess") ?? false;

      //   //debugPrint('token : $token');

      //   if (token == '' && loginSuccess == false) {
      //     // UserProvider userProvider = context.read<UserProvider>();
      //     // var username = await userProvider.getUsername();
      //     // var loginId = await userProvider.getLoginId();
      //     // var result = await userProvider.verifyToken(loginId, username);

      //   }else {
      //     //debugPrint('token : $token');
      //      return "Not connected";
      //   }
      // });

      //  }
      // else{
      //   debugPrint('ss : null');
      //    return "Not connected";
      // }

      return "connected";
    } else {
      return "Not connected";
    }
  } on SocketException catch (_) {
    return "Error connecting to Server";
    //throw Exception('Connection Internet Fail');
  }
}

authenService(BuildContext context, String username, String password) async {
  // ใช้งาน provider
  UserProvider userProvider = context.read<UserProvider>();
  await userProvider.authen(username, password);
}

loginService(BuildContext context, String username, String password) async {
  // ใช้งาน provider
  UserProvider userProvider = context.read<UserProvider>();
  var token = await userProvider.getToken();
  await userProvider.verifyUser(username, password, token);
}

checkAuthenService(
    BuildContext context, String username, String password) async {
  UserProvider userProvider = context.read<UserProvider>();
  var token = await userProvider.getToken();
  var result = await userProvider.checkAuthen(token, username, password);
}

verifyTokenService(BuildContext context) async {
  UserProvider userProvider = context.read<UserProvider>();
  var username = await userProvider.getUsername();

  var loginId = await userProvider.getLoginId();

  // debugPrint(username);
  // debugPrint(loginId);

  debugPrint('***************************************************');

  var result = await userProvider.verifyToken(loginId, username);

  if (result['data'] != null) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Login Successful')),
    );
  } else {
    // ล็อกอินไม่ผ่าน อื่นๆ
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Error verify token..  try again!'),
      ),
    );
  }
}

getConfigFromApi(BuildContext context) async {
  UserProvider userProvider = context.read<UserProvider>();
  await userProvider.getConfigFromApi();
}

void configDatabase() async {
  try {
    /*
      var databasesPath = await getDatabasesPath();
      String path = join(databasesPath, DbConfig.db_name);

      await deleteDatabase(path);

      // open the database
      Database database = await openDatabase(path, version: DbConfig.version,
          onCreate: (Database db, int version) async {
        // When creating the db, create the table
        await db.execute(
            'CREATE TABLE Test (id INTEGER PRIMARY KEY, name TEXT, value INTEGER, num REAL)'
        );

        await db.execute(
            'CREATE TABLE trans_visit_fee (id INTEGER PRIMARY KEY, json TEXT)'
        );

        await db.execute(
            'CREATE TABLE trans_follow_up (id INTEGER PRIMARY KEY, json TEXT)'
        );
      });
      */

    //final database = await DbConfig.instance.database;

    // Insert some records in a transaction
    // await database.transaction((txn) async {
    //   int id1 = await txn.rawInsert(
    //       "INSERT INTO action_Code(code ,value) VALUES('VS','Visit fee')");
    //   debugPrint('inserted1: $id1');
    // });

    //  List<Map> listA = await database.rawQuery('SELECT * FROM action_Code');
    //  debugPrint(listA[0]['json']);

    // Insert some records in a transaction
    // await database.transaction((txn) async {
    //   int id1 = await txn.rawInsert(
    //       'INSERT INTO Test(name, value, num) VALUES("some name", 1234, 456.789)');
    //   debugPrint('inserted1: $id1');
    //   int id2 = await txn.rawInsert(
    //       'INSERT INTO Test(name, value, num) VALUES(?, ?, ?)',
    //       ['another name', 12345678, 3.1416]);
    //   debugPrint('inserted2: $id2');
    // });

    // Update some record
    // int? count = await database.rawUpdate(
    //     'UPDATE Test SET name = ?, value = ? WHERE name = ?',
    //     ['updated name', '9876', 'some name']);
    // debugPrint('updated: $count');

    // Get the records
    // List<Map> list = await database.rawQuery('SELECT * FROM Test');
    // List<Map> expectedList = [
    //   {'name': 'updated name', 'id': 1, 'value': 9876, 'num': 456.789},
    //   {'name': 'another name', 'id': 2, 'value': 12345678, 'num': 3.1416}
    // ];

    // debugPrint(list.toString());
    // debugPrint(list[0]['name']);

    // Count the records
    // count = Sqflite.firstIntValue(
    //     await database.rawQuery('SELECT COUNT(*) FROM Test'));
    // debugPrint(count.toString());

    // Delete a record
    // count = await database
    //     .rawDelete('DELETE FROM Test WHERE name = ?', ['another name']);

    // Close the database
    //await database.close();
  } catch (e) {
    debugPrint(e.toString());
  }
}

void configDatabase2() async {
  try {
    final database = await DbConfig.instance.database;

    //final VERSION = dotenv.get('VERSION', fallback: 'fail');

    //storeVersionApp(VERSION);
    // Close the database
    await database.close();
  } catch (e) {
    debugPrint(e.toString());
  }
}

loginViaDbService(BuildContext context, String userName, String Pass) async {
  try {
    throw ("Please Connect Internet");

    UserProvider userProvider = context.read<UserProvider>();

    var result = await getLoginFromDbService(userName, Pass);

    if (result == 'Success') {
      var username = await userProvider.getUsername();

      var loginId = await userProvider.getLoginId();

      userProvider.username = userName;

      debugPrint('username : $username');
      debugPrint('loginId : $loginId');

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Successful')),
      );
    } else {
      throw Exception(result);
    }
  } catch (e) {
    debugPrint(e.toString());
    throw Exception(e);
  }
}

getUserPassInDBService() async {
  try {
    final database = await DbConfig.instance.database;

    List<Map> listAll = await database.rawQuery('SELECT * FROM user');

    List<Userstoremodel> list = [];
    for (int i = 0; i < listAll.length; i++) {
      Userstoremodel user = Userstoremodel();
      user.userName = listAll[i]['username'];
      user.password = listAll[i]['pass'];
      list.add(user);
    }

    database.close();
    return list;
  } catch (e) {
    debugPrint(e.toString());
    return [];
  }
}

getLoginFromDbService(String userName, String Pass) async {
  try {
    final database = await DbConfig.instance.database;

    List<Map> listAll = await database.rawQuery('SELECT * FROM user');

    if (listAll.isEmpty) return 'ไม่มีข้อมูลในฐานข้อมูล';

    if (listAll.isNotEmpty) debugPrint('listAll : ${listAll.length}');

    // debugPrint('listAll : ${listAll[0]['username']}');
    // debugPrint('listAll : ${listAll[0]['pass']}');

    List<Map> list = await database.rawQuery(
        "SELECT * FROM user where username = ? and pass = ? ",
        [userName.trim(), Pass.trim()]);

    debugPrint('list : ${list.length}');
    database.close();
    if (list.isEmpty) {
      return 'Password Incorrect try again!';
    } else {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("username", userName);
      await prefs.setString("loginid", '1322B8B8-28ED-4E8E-B0BE-0008B773FD98');

      String empcode = list[list.length - 1]['empcode'] ?? '0';
      String empfullname = list[list.length - 1]['empfullname'] ?? '';
      await prefs.setString("empcode", empcode);
      await prefs.setString("empfullname", empfullname);
      return 'Success';
    }
  } catch (e) {
    debugPrint(e.toString());
    throw Exception(e);
  }
}

storeInformationLogin(String userName, String Pass) async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String empcode = prefs.getString('empcode') ?? '0';
    String empfullname = prefs.getString('empfullname') ?? '';
    final database = await DbConfig.instance.database;

    await database.rawDelete("Delete from user");

    debugPrint('empcode : $empcode');
    debugPrint('empfullname : $empfullname');

    int id1 = await database.rawInsert(
        'INSERT INTO user(username ,pass,empcode,empfullname) VALUES(?,?,?,?)',
        [userName.trim(), Pass.trim(), empcode.trim(), empfullname]);
    debugPrint('inserted1: $id1');
  } catch (e) {
    debugPrint(e.toString());
  }
}

storeLocationService(
    BuildContext context, String lat, String long, String remasks) async {
  UserProvider userProvider = context.read<UserProvider>();
  var username = await userProvider.getUsername();

  //int status = await userProvider.storeLocation(username, lat, long, remasks);

  int status =
      await userProvider.storeLocationInDB(username, lat, long, remasks);

  debugPrint('status : $status');
  //debugPrint('status : $status2');

  return status;
}

submitLocationService(BuildContext context) async {
  try {
    UserProvider userProvider = context.read<UserProvider>();
    var username = await userProvider.getUsername();

    int countAll = await countExistsAccountDetailDataFromDbService();

    int amountLoop = (countAll / 25).ceil();

    debugPrint('Loop : $amountLoop');

    for (int i = 0; i < amountLoop; i++) {
      List<MLocationTracking> list_MLocationTracking =
          await getLogLocationFromDb(username);

      debugPrint('list_MLocationTracking : ${list_MLocationTracking.length}');

      if (list_MLocationTracking.length > 0) {
        int status =
            await userProvider.callApiToSubmitLog(list_MLocationTracking);
        if (status == 200) {
          for (int i = 0; i < list_MLocationTracking.length; i++) {
            await deleteLogLocationInDb(list_MLocationTracking[i].id);
          }
        }
      }
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

deleteLogLocationInDb(String? idStr) async {
  try {
    final database = await DbConfig.instance.database;

    int id = int.parse(idStr ?? '0');
    int count = await database
        .rawDelete("DELETE FROM M_Location_Tracking WHERE id = $id ");

    debugPrint('deleted : $count');
  } catch (e) {
    debugPrint(e.toString());
  }
}

getLogLocationFromDb(String username) async {
  try {
    final database = await DbConfig.instance.database;

    List<Map> list =
        await database.rawQuery("SELECT * FROM M_Location_Tracking LIMIT 25 ");

    List<MLocationTracking> list_MLocationTracking = [];
    if (list.isNotEmpty) {
      for (int i = 0; i < list.length; i++) {
        MLocationTracking location = MLocationTracking();
        location.username = username;
        location.lat = list[i]['lat'];
        location.lng = list[i]['lng'];
        location.createdBy = list[i]['createdBy'];
        location.createdAt = list[i]['createdAt'];
        location.remasks = list[i]['remasks'];
        location.id = list[i]['id'].toString();

        list_MLocationTracking.add(location);
      }
      return list_MLocationTracking;
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

getLocationFromAPIService(BuildContext context) async {
  try {
    LoginProvider loginProvider = context.read<LoginProvider>();
    return await loginProvider.getLocationFromAPIProvide();
  } catch (e) {
    throw Exception('Failed to load location : ${e.toString()}');
  }

}