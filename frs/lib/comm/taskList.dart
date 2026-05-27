// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:frs/models/DropDownListModel.dart';
import 'package:frs/models/FollowupMasterModel.dart';
import 'package:frs/models/ListTaskModel.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;
import 'package:direct_caller_sim_choice/direct_caller_sim_choice.dart';

import 'package:permission_handler/permission_handler.dart';

// import 'package:direct_flutter_sms/direct_flutter_sms.dart';
//import 'package:direct_sms/direct_sms.dart';
//import 'package:flutter_sms/flutter_sms.dart';
// import 'list_task_model.dart';
// export 'list_task_model.dart';

class ListTaskWidget extends StatefulWidget {
  late ListTaskModel _listTaskModel;
  ListTaskWidget(ListTaskModel listTaskModel, {super.key}) {
    this._listTaskModel = listTaskModel;
  }

  @override
  State<ListTaskWidget> createState() => _ListTaskWidgetState();
}

enum SampleItem { itemOne, itemTwo, itemThree }

List<DropdownListModel> dropdownList = [];

class _ListTaskWidgetState extends State<ListTaskWidget> {
  // late ListTaskModel _model;
  SampleItem? selectedItem;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    // _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    // _model = createModel(context, () => ListTaskModel());
  }

  @override
  void dispose() {
    // _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool IsShow = false;
    String applicationid = widget._listTaskModel.applicationid ?? '';
    String name = widget._listTaskModel.NM ?? '';
    String outstansding = widget._listTaskModel.OSAMT ?? '';
    String overdue = widget._listTaskModel.ODAMT ?? '';
    String address = widget._listTaskModel.ADDR ?? '';

    String point = (address.length > 70) ? '...' : '';
    address =
        address.substring(0, (address.length > 70) ? 70 : address.length) +
            point;

    return Container(
        decoration: BoxDecoration(
          border: const Border(
              bottom: BorderSide(color: Colors.yellow, width: 5.0)),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              color: Colors.grey,
              offset: Offset(
                0,
                2,
              ),
            )
          ],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.spaceAround,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                    child: Text(
                      applicationid, //'0503200116542',
                      style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 10.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w800,
                          color: Colors.grey),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                    child: Text(
                      name, // 'วรวัฒน์ พุทธศรี',
                      style: const TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w800,
                          color: Colors.lightBlue),
                    ),
                  ),
                  const Row(
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                        child: Text(
                          'OUTSTANDING',
                          style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 10.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w800,
                              color: Colors.grey),
                        ),
                      ),
                      Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                          child: Text(
                            'OVERDUE',
                            style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 10.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w800,
                                color: Colors.grey),
                          )),
                    ],
                  ),

                  // OS Value , OD value
                  Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                        child: Text(
                          outstansding, //'92,384.34',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                        child: Text(
                          overdue,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  //Address
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                    child: Text(
                      address, //'เลขที่ 4/1 หมู่ 10 ตำบลเบิกไพร อำเภอบ้านโป่ง จังหวัด ราชบุรี 70110',
                      style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 10.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w800,
                          color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: [
                      Visibility(
                        visible: IsShow,
                        child: const CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.lightGreenAccent,
                          child:
                              Text('M', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      Visibility(
                        visible: IsShow,
                        child: const Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(5, 0, 0, 0),
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.grey,
                            child: Text('3',
                                style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      )
                    ],
                  ),
                  TextButton(
                      onPressed: () {
                        MapsLauncher.launchQuery('${address}');
                        // MapsLauncher.launchCoordinates(37.4220041,
                        //     -122.0862462, 'Google Headquarters are here');
                      },
                      child: const Icon(
                        Icons.near_me,
                        color: Colors.blueAccent,
                      )),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    height: 120,
                    color: Colors.white,
                  ),
                  TextButton(
                      onPressed: () {
                        telClicked();
                      },
                      child: Text('Call')),
                  /*
                  TextButton(
                      onPressed: () {
                        debugPrint('b1');
                      },
                      child: Icon(Icons.discount_outlined)),
                  TextButton(
                      onPressed: () {
                        debugPrint('b1');
                      },
                      child: Icon(Icons.check_circle_outline)),
                  PopupMenuButton<SampleItem>(
                    initialValue: selectedItem,
                    onSelected: (SampleItem item) {
                      debugPrint('b3 : ${item.index}');
                      debugPrint('b3 : ${item.name}');
                      selectedItem = item;

                      // //    //debugPrint('b3');
                      if (item.index == 0)
                        smsClicked();
                      else if (item.index == 1) telClicked();
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<SampleItem>>[
                      const PopupMenuItem<SampleItem>(
                        value: SampleItem.itemOne,
                        child: Text('SMS'),
                      ),
                      const PopupMenuItem<SampleItem>(
                        value: SampleItem.itemTwo,
                        child: Text('Tel'),
                      ),
                    ],
                    //child: Icon(Icons.more_vert_outlined)
                  )
                  */
                ],
              ),
            ),
          ],
        ));
  }

  smsClicked() {
    final Uri phoneUrl = Uri(
      scheme: 'sms',
      path: '0944013863',
    );
    UrlLauncher.launchUrl(phoneUrl);
    //SmsService.sendSms('555-1234', 'Hello from direct_flutter_sms!');

    // var directSms = DirectSms();
    // directSms.sendSms(message: 'Hello from direct_flutter_sms!', phone: '0944013850');

    // String message = "This is a test message!";
    // List<String> recipents = ["1234567890", "5556787676"];
    // _sendSMS(message, recipents);
  }

  // void _sendSMS(String message, List<String> recipents) async {
  //   String _result = await sendSMS(message: message, recipients: recipents)
  //       .catchError((onError) {
  //           debugPrint(onError);
  //       });
  //     debugPrint(_result);
  //   }

  Future<void> requestCallPermission() async {
    var status = await Permission.phone.status;
    if (!status.isGranted) {
      await Permission.phone.request();
    }
  }

  telClicked() async {
    // final Uri phoneUrl = Uri(
    //   scheme: 'tel',
    //   path: '0944013863',
    // );

    // UrlLauncher.launchUrl(phoneUrl ,mode : UrlLauncher.LaunchMode.externalNonBrowserApplication );

    // final DirectCaller directCaller = DirectCaller();
    // directCaller.makePhoneCall('0944013863');

    showDialog(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, stfSetState) {
            return Dialog(
                backgroundColor: Colors.white,
                child: Container(
                  height: 150.0,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(
                            width: 20.0,
                          ),
                          // Container(
                          //   child: const Text(
                          //     'Call to customer',
                          //     style: TextStyle(
                          //         color: Colors.blue,
                          //         fontSize: 20.0,
                          //         fontWeight: FontWeight.bold),
                          //   ),
                          // ),
                          Container(
                              alignment: Alignment.bottomRight,
                              child: IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: const Icon(Icons.close))),
                        ],
                      ),
                      Container(
                        // CreateListCode(posts, title, stfSetState),
                        child: Text('โปรดกดยืนยัน เพื่อโทรออก'),
                      ),
                      const SizedBox(
                            height: 5.0,
                          ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            style: TextButton.styleFrom(
                               side: const BorderSide(color: Colors.blue, width: 2),
                               backgroundColor: Colors.blue
                            ),
                              onPressed: () {
                                // setState(() {});
                                Navigator.pop(context);
                                final DirectCaller directCaller =
                                    DirectCaller();
                                directCaller.makePhoneCall('0944013860',
                                    simSlot: 1);
                              },
                              child: const Text('ยืนยัน' ,
                                style: TextStyle(
                                  backgroundColor: Colors.blue ,
                                  color: Colors.white,
                                ),
                              )),
                          // TextButton(
                          //   child: Text('ปิด'),
                          //   onPressed: () => Navigator.pop(context),
                          // ),
                        ],
                      )
                    ],
                  ),
                ));
          });
        });
  }

  Widget CreateListCode(
      FollowupmasterModel posts, String title, StateSetter stfSetState) {
    return Container(
      // width: double.infinity,
      height: 300.0,
      //height: double.infinity,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerLeft,
                child: const Text('Select'),
                color: Colors.white,
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: dropdownList.length,
                itemBuilder: (context, index) {
                  final item = dropdownList[index];
                  return ListTile(
                    tileColor: Colors.white,
                    title: Text('${item.display}'),
                    onTap: () {
                      // Navigator.pop(context);
                      // setState(() {});
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
