import 'dart:async';
import 'dart:io';

import 'package:another_flushbar/flushbar.dart';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:frs/comm/text.dart';
import 'package:frs/comm/textFormField.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/controller/CloseSystemController.dart';
import 'package:frs/events/getConfigCloseSystemEvent.dart';
import 'package:frs/models/UserStoreModel.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:toast/toast.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../comm/alertHelper.dart';
import '../comm/elevatedButton.dart';
import '../events/loginEvent.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.title,
  });

  final String title;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();

  final _suggestionBoxUserNameController = SuggestionsController();
  final _suggestionBoxPasswordController = SuggestionsController();
  String? jwtName;
  String? jwtPass;
  final _focus = FocusNode();

  List<Userstoremodel> list_pass = [];

  String VersionApp = '';

  // กำหนดสถานะการแสดงแบบรหัสผ่าน
  bool _authenticatingStatus = false;
  final GlobalKey flushBarKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    final appName = dotenv.get('APP_NAME', fallback: 'fail');

    final loginUrl = dotenv.get('LOGIN', fallback: 'fail');

    final VERSION = dotenv.get('VERSION', fallback: 'fail');

    debugPrint('appName : $appName');
    debugPrint('loginUrl : $loginUrl');
    debugPrint('VERSION : $VERSION');

    configDB();

    initPlatformState();

    EasyLoading.instance.dismissOnTap = false;
    //EasyLoading.instance.maskColor  = const Color.fromARGB(255, 198, 207, 214).withOpacity(0.5);
    //EasyLoading.instance.userInteractions = false;

    _focus.addListener(_onFocusChange);

    //  getUserPassInDB() ;
  }

  @override
  void dispose() {
    _username.dispose(); // ยกเลิกการใช้งานที่เกี่ยวข้องทั้งหมดถ้ามี
    _password.dispose();
    super.dispose();

    _focus.removeListener(_onFocusChange);
    _focus.dispose();
  }

  _onFocusChange() async {
    await getUserPassInDB();
    debugPrint("Focus: ${_focus.hasFocus.toString()}");
    debugPrint("list_pass: ${list_pass.length}");

    if (list_pass.isNotEmpty && _username.text != '' && _password.text == '') {
      debugPrint("_password: ${_password.text}");

      var result = list_pass.where((item) {
        return item.userName == _username.text.trim();
      });

      debugPrint("result: ${result.length}");

      if (result.isNotEmpty) {
        _password.text = result.first.password ?? '';
      }
    }
  }

  login() async {
    //loading bar
    EasyLoading.show(status: 'Loading...');

    String IsConnected = await checkInternet(context);
    debugPrint('IsConnected : $IsConnected');
    if (IsConnected == 'connected') {
      await getConfigFromApi(context);

      await checkService().then((result) async {
        String uName = _username.text;
        String pass = _password.text;

        if (uName.isEmpty) {
          throw Exception("Please Enter Username");
        } else if (pass.isEmpty) {
          throw Exception("Please Enter Password");
        } else {
          // เปลี่ยนสถานะเป็นกำลังล็อกอิน
          setState(() {
            _authenticatingStatus = !_authenticatingStatus;

            jwtName = "fielduser1";
            jwtPass = "field@@1";
          });

          //authen
          await authenService(context, jwtName!, jwtPass!)
              .then((response) {})
              .catchError((error) {
            //alertDialog(context, error.toString());
            throw Exception(error.toString());
          });

          debugPrint('uName : $uName');
          debugPrint('uName : $pass');

          await loginService(context, uName.trim(), pass.trim())
              .then((response) {})
              .catchError((error) {
            throw Exception(error.toString());
          });

          //check authen
          await checkAuthenService(context, uName.trim(), pass.trim())
              .then((response) {})
              .catchError((error) {
            throw Exception(error.toString());
          });

          debugPrint('STEP : getLocation');
          EasyLoading.show(status: 'Loading Location GPS...');
          await getLocation(context).then((res) {});

          //verify token
          debugPrint('STEP : verifyTokenService');
          await verifyTokenService(context).then((response) {
            EasyLoading.dismiss();

            debugPrint('STEP : storeInformationLogin');
            storeInformationLogin(_username.text.trim(), _password.text.trim());

            // final closeSystemController = Get.put(CloseSystemController());
            // if (closeSystemController.IsShowRemind.value){
            //    Navigator.popUntil(context, ModalRoute.withName('/'));
            // }

            //(flushBarKey.currentWidget as Flushbar).dismiss();

            Navigator.popAndPushNamed(context, '/home');
          }).catchError((error) {
            throw Exception(error.toString());
          });
        }
      }).catchError((error) {
        alertDialog(context, error.toString().replaceAll('Exception:', ''));
      });
    } else {
      await loginViaDbService(context, _username.text, _password.text)
          .then((response) {
        EasyLoading.dismiss();

        Navigator.popAndPushNamed(context, '/home');
      }).catchError((error) {
        alertDialog(context, error.toString().replaceAll('Exception:', ''));
      });
    }
  }

  OpenLocationService() async {
    bool _serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!_serviceEnabled) {
      await Geolocator.openLocationSettings();
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission.name.toString() != 'always') {
      await Geolocator.openLocationSettings();
      //return;
    } else {
      debugPrint('else : ${permission.name}');
      debugPrint('else : ${LocationPermission.always.name}');
    }

    //  bool _serviceEnabled = await Geolocator.isLocationServiceEnabled();
    // _serviceEnabled = false ;
    // if (!_serviceEnabled) {
    //   await Geolocator.openLocationSettings();
    //   //await Geolocator.openAppSettings();
    //   //Geolocator.
    // }
  }

  configDB() async {
    configDatabase2();
  }

  Future<void> getLocation(BuildContext context) async {
    // bool _serviceEnabled = await Geolocator.isLocationServiceEnabled();

    // if (!_serviceEnabled) {
    //   await Geolocator.requestPermission();
    //   // if (!_serviceEnabled) {
    //   //   return;
    //   // }

    // }
    Position? p = null;
    try {
      p =  await getLocationFromAPI();
      Position _currentPosition = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(
          accuracy: LocationAccuracy.low,
          distanceFilter: 15,
          timeLimit: const Duration(seconds: 10),
        ),
      );
      await storeLocationService(context, _currentPosition.latitude.toString(),
          _currentPosition.longitude.toString(), 'CLICKED LOGIN');
    } catch (e) {
      if (e is TimeoutException) {
        debugPrint('STEP : Timeout');
        if(p == null)
          throw Exception('ตรวจพบสัญญาณ GPS อ่อน โปรดลองใหม่อีกครั้ง');
      } else {
        throw Exception(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    //widget call toast
    ToastContext().init(context);

    //checkIsShowRemind();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              //width: width * 0.8,
              child: Image.asset("assets/img/headMain.png"),
              // CurvedListItem(
              //   title: 'Login',
              //   color: Colors.blue,
              //   radius: height * 0.8,
              //   pLeft: width * 0.05,
              //   pTop: height * 0.05,
              //   pBottom: height * 0.05,
              //   tColor: Colors.white,
              //   tSize: font_veryBig,
              //   tWeight: font_bold,
              // ),
            ),
            Center(
                child: Column(
              children: [
                Image.asset(
                  "assets/img/logoMain.png",
                  height: 200,
                ),
                // text(
                //   msg: widget.title,
                //   color: Colors.grey,
                //   weight: font_bold,
                //   size: font_normall,
                // ),
              ],
            )),
            Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.1),
              child: Column(
                children: [
                  TypeAheadField(
                    itemBuilder: (context, suggestion) {
                      return Container(
                        color: Colors.grey[200],
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Saved passwords'),
                                Container(
                                    alignment: Alignment.bottomRight,
                                    child: IconButton(
                                        onPressed: () {
                                          _suggestionBoxUserNameController
                                              .close();
                                        },
                                        icon: const Icon(Icons.close))),
                              ],
                            ),
                            Text('${suggestion.userName}'),
                            Row(
                              children: [
                                for (int i = 0;
                                    i < suggestion.password!.length;
                                    i++)
                                  const Text('•'),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    onSelected: (value) {
                      debugPrint('value : ${value.userName}');
                      _username.text = value.userName ?? '';
                      _password.text = value.password ?? '';
                      FocusScope.of(context).unfocus();
                    },
                    suggestionsCallback: (pattern) async {
                      return await getSuggestions(pattern);
                    },
                    suggestionsController: _suggestionBoxUserNameController,
                    builder: (context, controller, focusNode) => textFormField(
                        controller: _username,
                        //controller: controller,
                        focusNode: focusNode,
                        hintName: "รหัสผู้ใช้งาน",
                        icon: Icons.person,
                        obsecureText: false,
                        inputType: TextInputType.text,
                        labelName: "Username"),
                  ),

                  TypeAheadField(
                    itemBuilder: (context, suggestion) {
                      return Container(
                        color: Colors.grey[200],
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Saved passwords'),
                                Container(
                                    alignment: Alignment.bottomRight,
                                    child: IconButton(
                                        onPressed: () {
                                          _suggestionBoxPasswordController
                                              .close();
                                        },
                                        icon: const Icon(Icons.close))),
                              ],
                            ),
                            Text('${suggestion.userName}'),
                            Row(
                              children: [
                                for (int i = 0;
                                    i < suggestion.password!.length;
                                    i++)
                                  const Text('•'),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    onSelected: (value) {
                      debugPrint('value : ${value.userName}');
                      _username.text = value.userName ?? '';
                      _password.text = value.password ?? '';
                      FocusScope.of(context).unfocus();
                    },
                    suggestionsCallback: (pattern) async {
                      return await getSuggestions(pattern);
                    },
                    suggestionsController: _suggestionBoxPasswordController,
                    builder: (context, controller, focusNode) => textFormField(
                        controller: _password,
                        //controller: controller,
                        focusNode: focusNode,
                        hintName: "รหัสผ่านผู้ใช้งาน",
                        icon: Icons.lock_outline,
                        obsecureText: true,
                        inputType: TextInputType.text,
                        labelName: "Password"),
                  ),

                  // textFormField(
                  //     controller: _username,
                  //     focusNode: _focusUserName,
                  //     hintName: "รหัสผู้ใช้งาน",
                  //     icon: Icons.person,
                  //     obsecureText: false,
                  //     inputType: TextInputType.text,
                  //     labelName: "Username"),
                  // textFormField(
                  //   controller: _password,
                  //   focusNode: _focus,
                  //   hintName: "รหัสผ่านผู้ใช้งาน",
                  //   icon: Icons.lock_outline,
                  //   obsecureText: true,
                  //   inputType: TextInputType.text,
                  //   labelName: "Password",
                  // ),
                  Container(
                    //margin: EdgeInsets.symmetric(vertical: height * 0.1),
                    margin: EdgeInsets.symmetric(vertical: height * 0.03),
                    width: double.infinity,
                    child: elevatedButton(
                      text: "login",
                      event: login,
                      color: Colors.white,
                      bColor: const Color(0xff1543CE),
                      radius: width * 0.01,
                      fSize: font_normall,
                    ),
                  ),
                  Container(
                    //margin: EdgeInsets.symmetric(vertical: height * 0.1),
                    margin: EdgeInsets.symmetric(vertical: height * 0.001),
                    width: double.infinity,
                    child: elevatedButton(
                      text: "Check Location Service",
                      event: OpenLocationService,
                      color: Colors.white,
                      bColor: const Color.fromARGB(255, 132, 134, 130),
                      radius: width * 0.01,
                      fSize: font_normall,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 50.0,
            ),
            Center(
              child: text(
                msg:
                    'Forgot password / User Lock , please contact @SummitConnect', //version,
                color: Colors.grey,
                size: font_small,
                weight: font_bold,
              ),
            ),
            const SizedBox(
              height: 40.0,
            ),
            Stack(children: [
              Positioned.fill(
                child: Image.asset(
                  "assets/img/buttonMain.png",
                  fit: BoxFit.fitWidth,
                ),
              ),
              Center(
                widthFactor: MediaQuery.sizeOf(context).width,
                heightFactor: 4.5,
                child: text(
                  msg:
                      'Copyright version $VersionApp SCAL Corporation All right reserved',
                  color: Colors.grey,
                  size: font_small,
                  weight: font_bold,
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Future<void> initPlatformState() async {
    String deviceName;
    String deviceVersion;
    String identifier;
    final DeviceInfoPlugin deviceInfoPlugin = new DeviceInfoPlugin();
    try {
      if (Platform.isAndroid) {
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        String version = packageInfo.version;

        setState(() {
          VersionApp = version;
        });
        debugPrint('version : ${version.toString()}');

        // AndroidDeviceInfo build = await deviceInfoPlugin.androidInfo;
        // deviceName = build.model;
        // deviceVersion = build.version.release;
        // identifier = build.androidId; //UUID for Android

        // debugPrint('deviceName : $deviceName');
        //debugPrint('deviceVersion : ${deviceVersion.toString()}');
        // debugPrint('identifier : $identifier');

        // debugPrint('manufacturer : ${build.manufacturer}');
        // debugPrint('fingerprint : ${build.fingerprint}');
        // debugPrint('board : ${build.board}');
        // debugPrint('device : ${build.device}');
        // debugPrint('display : ${build.display}');
        // debugPrint('hardware : ${build.hardware}');
        // debugPrint('id : ${build.id}');
        // debugPrint('model : ${build.model}');
      }
    } on PlatformException {
      debugPrint('Failed to get platform version');
    }

    //if (!mounted) return;
    //debugPrint(identifier);
  }

  Map<String, dynamic> _readAndroidBuildData(AndroidDeviceInfo build) {
    return <String, dynamic>{
      'version.securityPatch': build.version.securityPatch,
      'version.sdkInt': build.version.sdkInt,
      'version.release': build.version.release,
      'version.previewSdkInt': build.version.previewSdkInt,
      'version.incremental': build.version.incremental,
      'version.codename': build.version.codename,
      'version.baseOS': build.version.baseOS,
      'board': build.board,
      'bootloader': build.bootloader,
      'brand': build.brand,
      'device': build.device,
      'display': build.display,
      'fingerprint': build.fingerprint,
      'hardware': build.hardware,
      'host': build.host,
      'id': build.id,
      'manufacturer': build.manufacturer,
      'model': build.model,
      'product': build.product,
      'supported32BitAbis': build.supported32BitAbis,
      'supported64BitAbis': build.supported64BitAbis,
      'supportedAbis': build.supportedAbis,
      'tags': build.tags,
      'type': build.type,
      'isPhysicalDevice': build.isPhysicalDevice,
      'androidId': build.androidId,
      'systemFeatures': build.systemFeatures,
    };
  }

  getUserPassInDB() async {
    list_pass = await getUserPassInDBService();
    debugPrint('list_pass getUserPassInDB : ${list_pass.length}');
  }

  Future<List<Userstoremodel>> getSuggestions(String pattern) async {
    debugPrint('getSuggestions : $pattern');

    list_pass = await getUserPassInDBService();

    List<Userstoremodel> suggest = [];

    suggest = list_pass;

    // Userstoremodel a = Userstoremodel();
    // a.userName = 'aaa';
    // a.password = 'bbbb';

    // suggest.add(a);

    return Future<List<Userstoremodel>>.delayed(
        const Duration(milliseconds: 0),
        () => suggest.where((product) {
              final result = product.userName != '';

              return result;
            }).toList());

    // return suggest.toList() ;
  }

  void checkIsShowRemind() async {
    if (flushBarKey.currentWidget == null) {
      ConfigSystemClose a = ConfigSystemClose();

      await getConfigFromApi(context);
      final closeSystemController = Get.put(CloseSystemController());
      if (closeSystemController.IsShowRemind.value) {
        if (a.configController!.config!.remind_message != null) {
          Flushbar(
            key: flushBarKey,
            flushbarPosition: FlushbarPosition.TOP,
            flushbarStyle: FlushbarStyle.FLOATING,
            //isDismissible: false,
            backgroundColor: Colors.red,
            title: "",
            message: a.configController.config.remind_message,
            //duration: Duration(seconds: 3),
          ).show(context);
        }
      }
    }
  }
  
  Future<Position?> getLocationFromAPI()  async {
    try{
      debugPrint('***getLocationFromAPI');
      return await getLocationFromAPIService(context);
    }catch(e) {
      return null;
    }
     
  }
}
