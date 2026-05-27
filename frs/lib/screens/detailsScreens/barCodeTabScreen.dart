import 'dart:io';
import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_screenshot/flutter_native_screenshot.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:get/get.dart';
import 'package:image/image.dart';
import 'package:images_picker/images_picker.dart';
import 'package:intl/intl.dart';
//import 'package:native_screenshot/native_screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';

class BarCodeTabScreen extends StatefulWidget {
  const BarCodeTabScreen({super.key});

  @override
  State<BarCodeTabScreen> createState() => _BarCodeTabScreenState();
}

class _BarCodeTabScreenState extends State<BarCodeTabScreen> {
  final controller = Get.put(Contractcontroller());
  ScreenshotController screenshotController = ScreenshotController();
  bool isShowDownloadButton = true;

  //  late  myLongWidget = Builder;

  @override
  void initState() {
    super.initState();

    // myLongWidget = Builder(builder: (context) {
    //     return buildListContentForDownload();
    // });
  }

  @override
  Widget build(BuildContext context) {
    // return Screenshot(
    //   controller: screenshotController,
    //   child: buildListContent(),
    // );

    return buildListContent();
  }

  void showFullDialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) => Dialog.fullscreen(
              backgroundColor: Colors.white,
              child: Column(
                children: [
                  const SizedBox(
                    height: 100.0,
                  ),
                  RotatedBox(
                    quarterTurns: 1,
                    child: BarcodeWidget(
                      //color: Colors.blue,
                      // padding:
                      //     const EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
                      //barcode: Barcode.aztec(),
                      barcode: Barcode.code128(escapes: false),
                      data: controller.contract_no.toString()[0] == '9'
                          ? '|010556608256301\r${controller.contract_no.toString().substring(1)}\r01\r000'
                          : '|010553705140001\r${controller.contract_no}\r01\r000',
                      width: 450,
                      //height: 100,
                      height: 80,
                    ),
                  ),
                  const SizedBox(
                    height: 90.0,
                  ),
                  TextButton(
                    style: ButtonStyle(
                        shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        side: const BorderSide(color: Colors.blue),
                      ),
                    )),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Close'),
                  ),
                ],
              ),
            ));
  }

  void SaveImage(Uint8List? capturedImage) async {
    Uint8List pngBytes = capturedImage ?? Uint8List(0);
    final tempPath = (await getTemporaryDirectory()).path;

    final String path = '$tempPath/barCode_${DateTime.now().millisecond}.png';
    //final path = tempPath + "qr.png";
    File imgFile = File(path);
    await imgFile.writeAsBytes(pngBytes);

     final image = decodeImage(imgFile.readAsBytesSync())!;
    
    await imgFile.writeAsBytes(encodeJpg(image));


    await ImagesPicker.saveImageToAlbum(imgFile, albumName: "barcode")
        .then((value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Download Successful')),
      );
    });
  }

  Widget buildListContent() {
    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts = AccountDetails_Controller.posts;

    String ODAMT = posts.ODAMT ?? '';
    //String FMINODAMOUNT = posts.FMINODAMOUNT ?? '';

    String TPENALCHRG = posts.TPENALCHRG ?? '0.0';
    String CANCELFEE = posts.CANCELFEE ?? '0.0';

    double OD_amt = double.parse(ODAMT.replaceAll(',', ''));
    double total_penalty_fee = double.parse(TPENALCHRG.replaceAll(',', ''));
    double total_collection_fee = double.parse(CANCELFEE.replaceAll(',', ''));

    //String FMINODAMOUNT =  ODAMT ;

    var f = NumberFormat("###,###.0#", "en_US");
    String FMINODAMOUNT =
        f.format(OD_amt - total_penalty_fee - total_collection_fee);

    DateTime d = DateTime.now(); // 30/09/2021 15:54:30

    String month =
        (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
    String day =
        (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
    String dateStr = '$day/$month/${d.year}'; //'2024-11-29
    String INSTDT = posts.INSTDT ?? '';

    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Back To home'),
      // ),
      backgroundColor: Colors.white,
      body: Screenshot(
        controller: screenshotController,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Card(
                color: Colors.white,
                child: Row(
                  children: [
                    //const SizedBox(width: 20.0,),
                    Expanded(
                        child: Column(
                      children: [
                        Text(controller.contract_no.toString()[0] == '9' ? 'Account Number' :'Contract Number'),
                        //Text('${controller.contract_no}')
                        Text('${controller.contract_no.toString()[0] == '9' ? controller.contract_no.toString().substring(1)  : controller.contract_no}')
                      ],
                    )),
                    Expanded(
                        child: Column(
                      children: [
                        const Text('Contract Name'),
                        Text('${controller.contract_name}'),
                      ],
                    )),
                  ],
                ),
              ),
          
              Card(
                color: Colors.white,
                child: Row(
                  children: [
                    //const SizedBox(width: 20.0,),
                    Expanded(
                        child: Column(
                      children: [const Text('ยอดชำระเต็มจำนวน'), Text(ODAMT)],
                    )),
                    const Expanded(
                        child: Column(
                      children: [
                        // const Text('ยอดชำระขั้นต่ำ'),
                        // Text('$FMINODAMOUNT'),
                      ],
                    )),
                  ],
                ),
              ),
          
              Card(
                color: Colors.white,
                child: Row(
                  children: [
                    //const SizedBox(width: 20.0,),
                    Expanded(
                        child: Column(
                      children: [const Text('วันสรุปยอดบัญชี'), Text('$dateStr')],
                    )),
                    Expanded(
                        child: Column(
                      children: [
                        const Text('วันครบกำหนดชำระ'),
                        Text('$INSTDT'),
                      ],
                    )),
                  ],
                ),
              ),
          
              const Center(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                  child: Text('Bar Code สำหรับการชำระเงิน'),
                ),
              ),
          
              //QRCode(data: "https://datadirr.com"),
              //Code(data: "https://datadirr.com", codeType: CodeType.qrCode()),
          
              BarcodeWidget(
                //backgroundColor: Colors.black,
                //color: Colors.blue,
                padding: const EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
                //barcode: Barcode.aztec(),
                barcode: Barcode.code128(escapes: false),
                data: controller.contract_no.toString()[0] == '9'
                    ? '|010556608256301\r${controller.contract_no.toString().substring(1)}\r01\r000'
                    : '|010553705140001\r${controller.contract_no}\r01\r000',
                 width: 350,
                // height: 100,
                height: 80,
              ),
          
              const SizedBox(
                height: 10.0,
              ),
              TextButton(
                  style: ButtonStyle(
                      shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0),
                      side: const BorderSide(color: Colors.blue),
                    ),
                  )),
                  onPressed: () {
                    debugPrint('ok');
                    showFullDialog();
                  },
                  child: const Text('ดูแบบเต็มจอ')),
          
              const SizedBox(
                height: 20.0,
              ),
              const Text('หลังจากชำระเงิน ยอดการชำระของคุณจะถูกปรับยอด'),
              const Text('ภายใน 1-2 วันทำการ ขึ้นอยู่กับช่องทางการชำระ'),
          
              Visibility(
                visible: isShowDownloadButton,
                child: TextButton(
                    style: ButtonStyle(
                        shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        side: const BorderSide(color: Colors.blue),
                      ),
                    )),
                    onPressed: () {
                      setState(() {
                        isShowDownloadButton = false;
                      });
          
          
                      double width1 = MediaQuery.sizeOf(context).width;
                      double height1 = MediaQuery.sizeOf(context).height;
          
                      screenshotController.captureFromLongWidget(
                        createWidget(),
                        pixelRatio: MediaQuery.of(context).devicePixelRatio * 2,
                        context: context,
                        delay: const Duration(milliseconds: 10),
                        constraints:  BoxConstraints(maxWidth: width1, minHeight: height1),
                      )  .then((capturedImage) async {
                        SaveImage(capturedImage);
                        setState(() {
                          isShowDownloadButton = true;
                        });
                      }).catchError((onError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(content: Text('${onError.toString()}')),
                        );
                      });
          
                      // screenshotController
                      //     .capture(delay: const Duration(milliseconds: 10))
                      //     .then((capturedImage) async {
                      //   SaveImage(capturedImage);
                      //   setState(() {
                      //     isShowDownloadButton = true;
                      //   });
                      // }).catchError((onError) {
                      //   debugPrint(onError);
                      //   ScaffoldMessenger.of(context).showSnackBar(
                      //     SnackBar(content: Text('${onError.toString()}')),
                      //   );
                      // });
                    },
                    child: const Text('Download')),
              ),
            ],
          ),
        ),
      
      ),
    );
  }


  Widget createWidget() {
    return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              color: Colors.white,
              child: Row(
                children: [
                  //const SizedBox(width: 20.0,),
                  Expanded(
                      child: Column(
                    children: [
                      const Text('Contract Number'),
                      //Text('${controller.contract_no}')
                      Text('${controller.contract_no.toString()[0] == '9' ? controller.contract_no.toString().substring(1)  : controller.contract_no}')
                    ],
                  )),
                  Expanded(
                      child: Column(
                    children: [
                      const Text('Contract Name'),
                      Text('${controller.contract_name}'),
                    ],
                  )),
                ],
              ),
            ),
        
           
          
            const Center(
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                child: Text('Bar Code สำหรับการชำระเงิน'),
              ),
            ),
        
        
            BarcodeWidget(
              //backgroundColor: Colors.black,
              padding: const EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
              //barcode: Barcode.aztec(),
              barcode: Barcode.code128( escapes: false),
              data: controller.contract_no.toString()[0] == '9'
                  ? '|010556608256301\r${controller.contract_no.toString().substring(1)}\r01\r000'
                  : '|010553705140001\r${controller.contract_no}\r01\r000',
              width: 350,
              //height: 100,
              height: 80,
            ),
        
            const SizedBox(
              height: 20.0,
            ),
           
            const SizedBox(
              height: 20.0,
            ),
            const Text('หลังจากชำระเงิน ยอดการชำระของคุณจะถูกปรับยอด'),
            const Text('ภายใน 1-2 วันทำการ ขึ้นอยู่กับช่องทางการชำระ'),
        
           ],
        );
      

  }

}
