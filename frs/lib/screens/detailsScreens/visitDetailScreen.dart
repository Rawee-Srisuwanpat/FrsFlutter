import 'dart:io';
import 'dart:typed_data';

import 'package:another_flushbar/flushbar.dart';
import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frs/comm/alertHelper.dart';
import 'package:frs/comm/appBar.dart';
import 'package:frs/comm/drawer.dart';
import 'package:frs/comm/showDialogScal.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/controller/MapStateController.dart';
import 'package:frs/events/getConfigCloseSystemEvent.dart';
import 'package:frs/events/saveVisitfeeEvent.dart';
import 'package:frs/models/UploadFileModel.dart';
import 'package:frs/screens/detailsScreens/VisitFeeDetailTabScreen.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

class VisitFeeDetailScreen extends StatefulWidget {
  const VisitFeeDetailScreen({super.key});

  @override
  State<VisitFeeDetailScreen> createState() => _VisitFeeDetailScreenState();
}

class _VisitFeeDetailScreenState extends State<VisitFeeDetailScreen> {
  // late Future<Position> location_Future;
  // MapController _mapController = MapController();
  // final mapStateController = Get.put(MapStateController());

  // List<PlatformFile> files1 = [];
  // List<PlatformFile> files2 = [];
  // List<PlatformFile> files3 = [];

  // List<String> fileName = [];

  // final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // Position? _currentPosition;
  // double lat = 0.0;
  // double long = 0.0;

  // String emp_Code = '';
  // String emp_fullName = '';

  // TextEditingController remask_Controller = TextEditingController();
  @override
  void initState() {
    super.initState();

   

     WidgetsBinding.instance.addPostFrameCallback((_) => checkIsSystemClose(context));
  }

  @override
  void dispose() {
    // in the last line of the method:
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    ConfigSystemClose a = ConfigSystemClose();
    if (a.getIsSystemClose()) {
       
      return Scaffold(
        appBar: appBar(username: userProvider.username, page: 'NotHomeScreen'),
        drawer: const DrawerComp(),
        body: Container(
          color: Colors.white,
          child: DefaultTabController(
            length: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ButtonsTabBar(
                    backgroundColor: Colors.white,
                    //unselectedBackgroundColor: Colors.white,
                    labelStyle: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: TextStyle(
                      color: Colors.blue[600],
                      fontWeight: FontWeight.bold,
                    ),
                    //borderWidth: 1,
                    unselectedBorderColor:
                        const Color.fromARGB(255, 30, 136, 229),
                    radius: 0,
                    tabs: const [
                      Tab(text: 'Visit Detail'),
                    ]),
                const Expanded(
                    child: TabBarView(
                  children: [
                    Text(''),
                  ],
                ))
              ],
            ),
          ),
        ),
      );
    } else {


      return Scaffold(
        appBar: appBar(username: userProvider.username, page: 'NotHomeScreen'),
        drawer: const DrawerComp(),
        body: Container(
          color: Colors.white,
          child: DefaultTabController(
            length: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ButtonsTabBar(
                    backgroundColor: Colors.white,
                    //unselectedBackgroundColor: Colors.white,
                    labelStyle: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: TextStyle(
                      color: Colors.blue[600],
                      fontWeight: FontWeight.bold,
                    ),
                    //borderWidth: 1,
                    unselectedBorderColor:
                        const Color.fromARGB(255, 30, 136, 229),
                    radius: 0,
                    tabs: const [
                      Tab(text: 'Visit Detail'),
                    ]),
                const Expanded(
                    child: TabBarView(
                  children: [
                    VisitFeeDetailTabScreen(),
                  ],
                ))
              ],
            ),
          ),
        ),
      );
    }
  }
  
  checkIsSystemClose(BuildContext context) {
     ConfigSystemClose a = ConfigSystemClose();
     if (a.getIsSystemClose()) {
      openDialogScal(context, 'Warning', a.get_message_close_system());
     }else {
      //ConfigSystemClose a = ConfigSystemClose();

    if (a.get_IsRemindBefore_SystemClose()) {
      Flushbar(
        flushbarPosition: FlushbarPosition.TOP,
        flushbarStyle: FlushbarStyle.FLOATING,
        //isDismissible: false,
        backgroundColor: Colors.red,
        title: "",
        message:
            a.configController.config.remind_message,
        //duration: Duration(seconds: 3),
      ).show(context);
    }
     }
  }
}
