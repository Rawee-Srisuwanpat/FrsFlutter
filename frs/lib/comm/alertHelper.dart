import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:frs/comm/showDialogScal.dart';

alertDialog(BuildContext context, String msg) {
  EasyLoading.dismiss();
  // Toast.show(
  //   msg,
  //   duration: Toast.lengthShort,
  //   gravity: Toast.bottom,
  // );

  openDialogScal(context,'',msg);
}