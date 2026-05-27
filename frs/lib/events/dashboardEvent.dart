import 'package:flutter/material.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:frs/utils/dashboardProvider.dart';
import 'package:provider/provider.dart';

getDashBoardDataService(BuildContext context) async {
  try 
  {
    DashBoardProvider dashBoardProvider = context.read<DashBoardProvider>();
    var username = await dashBoardProvider.getUsername();
    //var result = await dashBoardProvider.getDashBoard(username);

    var result = await dashBoardProvider.getDashBoardNew(username);

    debugPrint('result getDashBoardDataService : ${result.length}');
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
