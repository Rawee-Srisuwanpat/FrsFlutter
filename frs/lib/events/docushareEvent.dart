

import 'package:flutter/material.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:frs/utils/docuShareProvider.dart';
import 'package:provider/provider.dart';

getDocushareDataService(BuildContext context, String contract_no) async {
  try {
    DocuShareProvider docuShareProvider = context.read<DocuShareProvider>();

    var result = await docuShareProvider.getDocushare(contract_no);

    // debugPrint('result getDocushareDataService : ${result.contract_no}');
    // debugPrint('result getDocushareDataService : ${result.list_contract_photos.length}');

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