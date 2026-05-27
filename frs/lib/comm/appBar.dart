//home screen & dash board screen not show icon menu
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/screens/dashBoard.dart';
import 'package:frs/screens/homeScreen.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../utils/userProvider.dart';

class appBar extends StatefulWidget implements PreferredSizeWidget {
  const appBar({
    super.key,
    required this.username,
    required this.page,
  });

  final String username;
  final String page;

  @override
  State<appBar> createState() => _appBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _appBarState extends State<appBar> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Contractcontroller());
    return AppBar(
      backgroundColor: Colors.blue,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${controller.contract_name}",
            style: TextStyle(
              color: Colors.white,
              fontWeight: font_bold,
              fontSize: font_normall,
            ),
          ),
          Text(
            " ${controller.contract_no}",
            style: TextStyle(
              color: Colors.white,
              fontWeight: font_bold,
              fontSize: font_small,
            ),
          ),
        ],
      ),
      leading: Builder(
        builder: (context) {
          return IconButton(
            icon: const Icon(Icons.menu),
            color: Colors.white,
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          );
        },
      ),
      actions: [
        IconButton(
            icon: const Icon(
              Icons.bar_chart_outlined,
              color: Colors.white,
            ),
            onPressed: () async {
              if (widget.page != 'DashboardScreen') {
                //await getLocation(context, 'CLICKED DASHBOARD').then((res) {});

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          const DashboardScreen()),
                  ModalRoute.withName('/'),
                );

                Navigator.pushReplacementNamed(context, '/DashBoard');
              }
            }),
        IconButton(
            icon: const Icon(
              Icons.home,
              color: Colors.white,
            ),
            onPressed: () async {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute<void>(
                    builder: (BuildContext context) => const HomeScreen()),
                ModalRoute.withName('/'),
              );

              //await getLocation(context, 'CLICKED HOME').then((res) {});

              Navigator.pushReplacementNamed(context, '/home');
            }),
        IconButton(
            icon: const Icon(
              Icons.output_outlined,
              color: Colors.white,
            ),
            onPressed: () async {
              EasyLoading.show(status: 'Processing...');
              UserProvider userProvider = context.read<UserProvider>();
              await getLocation(context, 'CLICKED LOGOUT').then((res) {});
              await onClickSync();
              await userProvider.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute<void>(
                    builder: (BuildContext context) =>
                        LoginScreen(title: appName)),
                ModalRoute.withName('/login'),
              );
            }),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Future<void> getLocation(BuildContext context, String remasks) async {
    try {
      Position _currentPosition = await Geolocator.getCurrentPosition(
          locationSettings: AndroidSettings(
        accuracy: LocationAccuracy.low,
        distanceFilter: 10,
        timeLimit: const Duration(seconds: 5),
      ));
      int status = await storeLocationService(
          context,
          _currentPosition.latitude.toString(),
          _currentPosition.longitude.toString(),
          remasks);
    } catch (e) {
      // if (e is TimeoutException) {
      //   throw Exception('ตรวจพบสัญญาณ GPS อ่อน โปรดลองใหม่อีกครั้ง');
      // } else {
      //   throw Exception(e.toString());
      // }

      debugPrint('ตรวจพบสัญญาณ GPS อ่อน โปรดลองใหม่อีกครั้ง');
      Position? _currentPosition = await Geolocator.getLastKnownPosition();

      if (_currentPosition != null) {
         debugPrint('getLastKnownPosition');
        int status = await storeLocationService(
            context,
            _currentPosition.latitude.toString(),
            _currentPosition.longitude.toString(),
            remasks);
      }
    }
  }

  onClickSync() async {
    try {
      //await getLocation(context, 'CLICKED SYNC').then((res) {});
      // List<ListTaskModel> listTask =
      //     await getCollectionsNewService(
      //         context, widget.username);
      // if (listTask.isNotEmpty) {
      //   debugPrint(
      //       'listTask.length ${listTask.length}');

      //     await callGetCollectionsMultiService(context,listTask);

      // }

      // return;

      // await deleteAllPostsToDbService();
      // await deleteAllAccountDetailToDbService();

      //await submitLocationService(context);
      //countExistsAccountDetailDataFromDb();
    } catch (e) {
      debugPrint('error : ${e.toString()}');
    } finally {
      // setState(() {
      //   isShowNotify = false;
      // });
      EasyLoading.dismiss();

      //Navigator.pop(context);
    }
  }
}
