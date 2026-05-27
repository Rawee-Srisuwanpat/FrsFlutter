import 'dart:async';

import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:cron/cron.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/screens/dashBoard.dart';
import 'package:frs/screens/detailsScreen.dart';
import 'package:frs/screens/detailsScreens/Base64PdfViewer.dart';
import 'package:frs/screens/detailsScreens/accountDetailScreen.dart';
import 'package:frs/screens/detailsScreens/appChatEx1.dart';
import 'package:frs/screens/detailsScreens/appChatEx2.dart';
import 'package:frs/screens/detailsScreens/barCodeScreen.dart';
import 'package:frs/screens/detailsScreens/docuShareScreen.dart';
import 'package:frs/screens/detailsScreens/followUpScreen.dart';
import 'package:frs/screens/detailsScreens/paymentCodeScreen.dart';
// import 'package:frs/screens/detailsScreens/pdfScreen.dart';
import 'package:frs/screens/detailsScreens/qrCodeScreen.dart';
import 'package:frs/screens/detailsScreens/visitDetailScreen.dart';
import 'package:frs/screens/homeScreen.dart';
import 'package:frs/screens/loginScreen.dart';
import 'package:frs/screens/pinScreen.dart';
import 'package:frs/utils/dashboardProvider.dart';
import 'package:frs/utils/docuShareProvider.dart';
import 'package:frs/utils/followupProvider.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:frs/utils/loginProvider.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:frs/utils/visitfeeProvider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:screen_state/screen_state.dart';

//import 'package:firebase_analytics/firebase_analytics.dart';

Future main() async {
// const firebaseConfig = {
//   apiKey: "AIzaSyBinNGFar-uXO9paAneY6jvg0TX-u3gMKk",
//   authDomain: "deptcollectionscal.firebaseapp.com",
//   projectId: "deptcollectionscal",
//   storageBucket: "deptcollectionscal.firebasestorage.app",
//   messagingSenderId: "871233987529",
//   appId: "1:871233987529:web:7e3a20bb9b28c97a35be18",
//   measurementId: "G-K67X0GCSF3"
// };

//FirebaseAnalytics analytics = FirebaseAnalytics.instance;
//  WidgetsFlutterBinding.ensureInitialized();
// await Firebase.initializeApp(
//   options: DefaultFirebaseOptions.currentPlatform,
// );

  // ใช้งาน มีผลกับ URL call API
  await dotenv.load(fileName: "lib/env/dev.env");
  //await dotenv.load(fileName: "lib/env/prod.env");
  //********************************************/
  // WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  //runApp(const TestScreen());

  // final cron = Cron();
  // try {
  //   final closeSystemController = Get.put(CloseSystemController());
  //   cron.schedule(Schedule.parse('* 13-15 * * *'), () async {
  //     debugPrint("This code runs at 12am everyday");
  //     closeSystemController.setIsShowRemind(true);
  //   });

  // } on ScheduleParseException {
  //   // "ScheduleParseException" is thrown if cron parsing is failed.
  //   await cron.close();
  // }

  //debugPaintSizeEnabled = true;
  //runApp(const MyApp());
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => ListTaskProvider()),
        ChangeNotifierProvider(create: (context) => VisitFeeProvider()),
        ChangeNotifierProvider(create: (context) => FollowupProvider()),
        ChangeNotifierProvider(create: (context) => DashBoardProvider()),
        ChangeNotifierProvider(create: (context) => DocuShareProvider()),
        ChangeNotifierProvider(create: (context) => LoginProvider()),

      ],
      child : const MyApp(),
    ),
  );

  
}



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Timer _timer;

  final navigatorKey = GlobalKey<NavigatorState>();

  StreamSubscription<ScreenStateEvent>? _subscription;
   final Screen _screen = Screen();

  @override
  void initState() {
    super.initState();

    _initializeTimer();
    //initialization();

    startListening(); // เริ่มฟัง
  }

   void startListening() {
    try {
      _subscription = _screen.screenStateStream.listen(onData);
      
    } catch (exception) {
      print(exception);
    }
  }

  void onData(ScreenStateEvent event)  {
    if (event ==  ScreenStateEvent.SCREEN_OFF){
      debugPrint('SCREEN_OFF');
      onClickSync();

    }
  }

  void _initializeTimer() {
    //180
    //600
    // 900 = 15 min
    _timer = Timer.periodic(const Duration(seconds: 900), (_) {
      //debugPrint('logout');

      String? currentRoute = null;

      navigatorKey.currentState?.popUntil((route) {
        currentRoute = route.settings.name;
        //debugPrint('logout 0 : $currentRoute');
        return true;
      });

      debugPrint('logout : $currentRoute');
      _logOutUser(currentRoute);
    });
  }

  void _logOutUser(String? currentRoute) async {
    if (currentRoute != null || currentRoute == '/login') {
      debugPrint('Here In');
      onClickSync();

      await getLocation(context, 'CLICKED LOGOUT').then((res) {});

      
      //Clear All
      navigatorKey.currentState
          ?.pushNamedAndRemoveUntil('/login', (Route<dynamic> route) => false);

    }
    debugPrint('Here');
    //_timer.cancel();
  }

  Future<void> getLocation(BuildContext context, String remasks) async {
    Position _currentPosition = await Geolocator.getCurrentPosition(
      locationSettings : AndroidSettings(
        accuracy: LocationAccuracy.low,
        distanceFilter: 10,
      )
    );

    int status = await storeLocationService(
        context,
        _currentPosition.latitude.toString(),
        _currentPosition.longitude.toString(),
        remasks);
  }

  void _handleUserInteraction([_]) {
    //debugPrint('a');
    if (!_timer.isActive) {
      return;
    }

    _timer.cancel();
    _initializeTimer();
  }

  void initialization() async {
    // This is where you can initialize the resources needed by your app while
    // the splash screen is displayed.  Remove the following example because
    // delaying the user experience is a bad design practice!
    // ignore_for_file: avoid_print
    // print('ready in 3...');
    // await Future.delayed(const Duration(seconds: 1));
    print('ready in 2...');
    await Future.delayed(const Duration(seconds: 1));
    print('ready in 1...');
    await Future.delayed(const Duration(seconds: 1));
    print('go!');

    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => ListTaskProvider()),
        ChangeNotifierProvider(create: (context) => VisitFeeProvider()),
        ChangeNotifierProvider(create: (context) => FollowupProvider()),
        ChangeNotifierProvider(create: (context) => DashBoardProvider()),
        ChangeNotifierProvider(create: (context) => DocuShareProvider()),
        ChangeNotifierProvider(create: (context) => LoginProvider()),
      ],
      child: 
      Listener(
        //GestureDetector
        //  behavior: HitTestBehavior.opaque,
        // onTap: _handleUserInteraction,
        // onDoubleTap: _handleUserInteraction,
        // onPanDown: _handleUserInteraction,
        // onScaleStart: _handleUserInteraction,
        onPointerDown: _handleUserInteraction,
        onPointerMove: _handleUserInteraction,
        onPointerUp: _handleUserInteraction,
        child: MaterialApp(
            navigatorKey: navigatorKey,
            builder: EasyLoading.init(),
            debugShowCheckedModeBanner: false,
            title: appName,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
              textTheme: GoogleFonts.kanitTextTheme(
                Theme.of(context).textTheme,
              ),
            ),
            home: FlutterSplashScreen.scale(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.lightBlue,
                  Colors.blue,
                ],
              ),
              backgroundImage: Image.asset(
                "assets/img/splash1.png",
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
                alignment: Alignment.center,
              ),
              // childWidget: Image.asset(
              //   "assets/img/splash1.png",
              //   fit: BoxFit.cover,
              //   height: double.infinity,
              //   width: double.infinity,
              //   alignment: Alignment.center,
              //   ),
              childWidget: const Align(
                  alignment: Alignment.bottomCenter,
                  child: LinearProgressIndicator()),
              duration: const Duration(milliseconds: 3500),
              animationDuration: const Duration(milliseconds: 1000),
              onAnimationEnd: () => debugPrint("On Scale End"),
              nextScreen: LoginScreen(title: appName),
            ),
            routes: <String, WidgetBuilder>{
              '/login': (BuildContext context) => LoginScreen(
                    title: appName,
                  ),
              '/home': (BuildContext context) => const HomeScreen(),
              '/qr': (BuildContext context) => const QrCodeScreen(),
              '/barCode': (BuildContext context) => const BarCodeScreen(),
              '/paymentCode': (BuildContext context) =>
                  const PaymentCodeScreen(),
              '/details': (BuildContext context) => const DetailScreen(),
              '/chat': (BuildContext context) => const AppChatScreen(),
              '/pin': (BuildContext context) => const PinScreen(),
              '/chat2': (BuildContext context) => const AppChatEx2(),
              // '/pdf': (BuildContext context) => const PdfScreen(
              // ),
              '/pdf2': (BuildContext context) => Base64PdfViewer(),
              '/account_detais': (BuildContext context) =>
                  AccountDetailScreen('0'),
              '/docuShare': (BuildContext context) => const DocuShareScreen(),
              '/followUp': (BuildContext context) => const FollowerUpScreen(),
              '/visitFee': (BuildContext context) =>
                  const VisitFeeDetailScreen(),
              '/DashBoard': (BuildContext context) => const DashboardScreen()
            }),
      ),
    );
  }
  
  void onClickSync() async {
    try {
      //await getLocation(context, 'CLICKED SYNC').then((res) {});
      await submitLocationService(context);
      //countExistsAccountDetailDataFromDb();
    } catch (e) {
      debugPrint('error : ${e.toString()}');
    } finally {
      // setState(() {
      //   isShowNotify = false;
      // });
      //EasyLoading.dismiss();

    }
  }
}
