import 'package:flutter/material.dart';
import 'package:frs/controller/GetConfigCloaseSystemController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ConfigSystemClose {
  final configController = Get.put(Getconfigcloasesystemcontroller());

  bool getIsSystemClose() {
    DateTime currentdate = DateTime.now();
    int cobfigTimeHourEnd = 0;
    int cobfigTimeMinuteEnd = 0;

    cobfigTimeHourEnd =
        int.parse(configController.config.end_time!.split(':')[0]);
    cobfigTimeMinuteEnd =
        int.parse(configController.config.end_time!.split(':')[1]);

    DateTime CloseSystemdate = DateTime(currentdate.year, currentdate.month,
        currentdate.day, cobfigTimeHourEnd, cobfigTimeMinuteEnd, 0, 0);

    int configWorkingdayHourStart =
        int.parse(configController.config.start_time!.split(':')[0]);
    int configWorkingdayMinuteStart =
        int.parse(configController.config.start_time!.split(':')[1]);

    DateTime StartSystemdate = DateTime(
        currentdate.year,
        currentdate.month,
        currentdate.day,
        configWorkingdayHourStart,
        configWorkingdayMinuteStart,
        0,
        0);

    if (currentdate.isAfter(CloseSystemdate)) {
      return true;
    } else {
      if (currentdate.isAfter(StartSystemdate))
        return false;
      else
        return true;
    }
  }

  String get_message_close_system() {
    return configController.config.message_close_system ?? 'System is Closed';
  }

  bool get_IsRemindBefore_SystemClose() {
    DateTime currentdate = DateTime.now();
    int cobfigTimeHourEnd = 0;
    int cobfigTimeMinuteEnd = 0;

    cobfigTimeHourEnd =
        int.parse(configController.config.end_time!.split(':')[0]);
    cobfigTimeMinuteEnd =
        int.parse(configController.config.end_time!.split(':')[1]);

    DateTime CloseSystemdate = DateTime(currentdate.year, currentdate.month,
        currentdate.day, cobfigTimeHourEnd, cobfigTimeMinuteEnd, 0, 0);

     DateTime hideDate = DateTime(currentdate.year, currentdate.month,
        currentdate.day, cobfigTimeHourEnd, cobfigTimeMinuteEnd, 0, 0);

    debugPrint('hideDate : ${configController.config.remind_time_mins}');

    CloseSystemdate =CloseSystemdate.subtract( Duration(minutes: int.parse('${configController.config.remind_time_mins ?? 0}')));

    debugPrint('CloseSystemdate : $CloseSystemdate');

    debugPrint('hideDate : $hideDate');

    if (currentdate.compareTo(CloseSystemdate) >= 0  && currentdate.compareTo(hideDate) <= 0) {
      debugPrint('true');
      return true ;
    }else {
      debugPrint('false');
      return false;
    }
  }
}
