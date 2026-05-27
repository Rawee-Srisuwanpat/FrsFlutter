//home screen & dash board screen not show icon menu
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../utils/userProvider.dart';
import 'package:badges/badges.dart' as badges;

class appBarHome extends StatefulWidget implements PreferredSizeWidget {
  const appBarHome({
    super.key,
    required this.username,
    required this.page,
  });

  final String username;
  final String page;

  @override
  State<appBarHome> createState() => _appBarHomeState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _appBarHomeState extends State<appBarHome> {
  late bool isShowNotify = false;

  String showText = '';

  @override
  void initState() {
    super.initState();
    countExistsAccountDetailDataFromDb();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue,
      elevation: 0,
      title: const Row(
        children: [
          // Text(
          //   "Collection",
          //   style: TextStyle(
          //     color: Colors.white,R
          //     fontWeight: font_bold,
          //     fontSize: font_normall,
          //   ),
          // ),
          // Text(
          //   " [$username]",
          //   style: TextStyle(
          //     color: Colors.white,
          //     fontWeight: font_bold,
          //     fontSize: font_small,
          //   ),
          // ),
        ],
      ),
      actions: [
        // badges.Badge(
        //   showBadge: isShowNotify,
        //   position: badges.BadgePosition.topEnd(top: -1, end: -1),
        //   badgeStyle: badges.BadgeStyle(
        //     badgeColor: Colors.red.shade600,
        //   ),
        //   badgeContent: Text(showText),
        //   child: IconButton(
        //       icon: const Icon(
        //         Icons.sync,
        //         color: Colors.white,
        //       ),
        //       onPressed: () async {
        //         showDialog(
        //           context: context,
        //           builder: (BuildContext context) {
        //             return AlertDialog(
        //               title: const Text('Confirm'),
        //               content: const Text('Are you sure !'),
        //               actions: [
        //                 TextButton(
        //                     onPressed: () async {
        //                       Navigator.pop(context, true);
        //                     },
        //                     child: const Text('OK')),
        //                 TextButton(
        //                   onPressed: () {
        //                     debugPrint('Cancel');
        //                     Navigator.pop(context, false);
        //                   },
        //                   child: const Text('Cancel'),
        //                 ),
        //               ],
        //             );
        //           },
        //         ).then((exit) {
        //           if (exit) {
        //             EasyLoading.show(status: 'Processing...');
        //             onClickSync();
        //           }
        //         });
        //       }),
        // ),
        IconButton(
            icon: const Icon(
              Icons.bar_chart_outlined,
              color: Colors.white,
            ),
            onPressed: () async {
              debugPrint('page 1 : ${widget.page}');
              if (widget.page != 'DashboardScreen') {
                //await getLocation(context, 'CLICKED DASHBOARD').then((res) {});
                Navigator.pushReplacementNamed(context, '/DashBoard');
              }
            }),
        IconButton(
            icon: const Icon(
              Icons.home,
              color: Colors.white,
            ),
            onPressed: () async {
              //debugPrint('page 2: ${widget.page}');

              if (widget.page == 'DashboardScreen') {
                // Navigator.pushAndRemoveUntil(
                //   context,
                //   MaterialPageRoute<void>(
                //       builder: (BuildContext context) => const HomeScreen()),
                //   ModalRoute.withName('/home'),
                // );

                //await getLocation(context, 'CLICKED HOME').then((res) {});
                Navigator.pushReplacementNamed(context, '/home');
              }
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
        int status = await storeLocationService(
            context,
            _currentPosition.latitude.toString(),
            _currentPosition.longitude.toString(),
            remasks);
      }
    }
  }

  countExistsAccountDetailDataFromDb() async {
    int amount = await countExistsAccountDetailDataFromDbService() ?? 0;

    showText = amount.toString();

    debugPrint('showText : $showText');

    setState(() {
      isShowNotify = true;
    });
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
