import 'dart:io';
import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/models/QrModel.dart';
import 'package:get/get.dart';
import 'package:image/image.dart';
import 'package:images_picker/images_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';

class QrCodeTabScreen extends StatefulWidget {
  const QrCodeTabScreen({super.key});

  @override
  State<QrCodeTabScreen> createState() => _QrCodeTabScreenState();
}

class _QrCodeTabScreenState extends State<QrCodeTabScreen> {
  late Future<QrModel> qrCode_Future;
  ScreenshotController screenshotController = ScreenshotController();
  bool isShowDownloadButton = true;

  @override
  void initState() {
    super.initState();

    qrCode_Future = getQrCode('');
  }

  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(Contractcontroller());

    // final AccountDetails_Controller = Get.put(AccountDetailsController());
    // final posts = AccountDetails_Controller.posts;

    // String FMINODAMOUNT = posts.FMINODAMOUNT ?? '';
    // String ODAMT = posts.ODAMT ?? '';
    // DateTime d = DateTime.now(); // 30/09/2021 15:54:30

    // String month =
    //     (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
    // String day =
    //     (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
    // String dateStr = '$day/$month/${d.year}'; //'2024-11-29
    // String INSTDT = posts.INSTDT ?? '';

    return Scaffold(
        backgroundColor: Colors.white,
        body: FutureBuilder<QrModel>(
          future: qrCode_Future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasData) {
              final posts = snapshot.data!;
              return buildListContent(posts);
            } else {
              // if no data, show simple Text
              return const Text("No data available");
            }
          },
        ));
  }

  Widget buildListContent(QrModel posts) {
    // final controller = Get.put(Contractcontroller());

    // final AccountDetails_Controller = Get.put(AccountDetailsController());
    // final posts = AccountDetails_Controller.posts;

    // String FMINODAMOUNT = posts.FMINODAMOUNT ?? '';
    // String ODAMT = posts.ODAMT ?? '';
    // DateTime d = DateTime.now(); // 30/09/2021 15:54:30

    // String month =
    //     (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
    // String day =
    //     (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
    // String dateStr = '$day/$month/${d.year}'; //'2024-11-29
    // String INSTDT = posts.INSTDT ?? '';

    String contract_no = posts.contract_no ?? '';
    String contract_name = posts.contract_name ?? '';
    String ODAMT = posts.ODAMT ?? '0.0';

    String TPENALCHRG = posts.TPENALCHRG ?? '0.0';
    String CANCELFEE = posts.CANCELFEE ?? '0.0';

    double OD_amt = double.parse(ODAMT.replaceAll(',', ''));
    double total_penalty_fee = double.parse(TPENALCHRG.replaceAll(',', ''));
    double total_collection_fee = double.parse(CANCELFEE.replaceAll(',', ''));

    //String FMINODAMOUNT =  ODAMT ;

    var f = NumberFormat("###,###.0#", "en_US");
    String FMINODAMOUNT =
        f.format(OD_amt - total_penalty_fee - total_collection_fee);

    //String FMINODAMOUNT = (OD_amt - total_penalty_fee - total_collection_fee).toString()  ;
    String dateStr = posts.dateStr ?? '';
    String INSTDT = posts.INSTDT ?? '';

    return Screenshot(
      controller: screenshotController,
      child: SingleChildScrollView(
        child: Column(
          //mainAxisSize: MainAxisSize.max,
          children: [
            Card(
              color: Colors.white,
              child: Row(
                children: [
                  //const SizedBox(width: 20.0,),
                  Expanded(
                      child: Column(
                    children: [
                      Text(contract_no.toString()[0] == '9' ? 'Account Number' :'Contract Number'),
                      //Text('${controller.contract_no}')
                      Text(contract_no.toString()[0] == '9' ? contract_no.toString().substring(1)  : contract_no)
                    ],
                  )),
                  Expanded(
                      child: Column(
                    children: [
                      const Text('Contract Name'),
                      //Text('${controller.contract_name}'),
                      Text(contract_name),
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
                      // Text(FMINODAMOUNT),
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
                    children: [const Text('วันสรุปยอดบัญชี'), Text(dateStr)],
                  )),
                  Expanded(
                      child: Column(
                    children: [
                      const Text('วันครบกำหนดชำระ'),
                      Text(INSTDT),
                    ],
                  )),
                ],
              ),
            ),
        
            const Center(
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                child: Text('QR Code สำหรับการชำระเงิน'),
              ),
            ),
            //QRCode(data: "https://datadirr.com"),
            //Code(data: "https://datadirr.com", codeType: CodeType.qrCode()),
        
            BarcodeWidget(
              padding: const EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
              //barcode: Barcode.aztec(),
              barcode: Barcode.qrCode(),
              //data: '|010553705140001\n${controller.contract_no}\n01\n0',
              data: contract_no.toString()[0] == '9'
                  ? '|010556608256301\r${contract_no.toString().substring(1)}\r01\r000'
                  : '|010553705140001\r${contract_no}\r01\r000',
              width: 150,
              height: 150,
            ),
        
            const SizedBox(
              height: 10.0,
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
                      createWidget(contract_no,contract_name,ODAMT,FMINODAMOUNT,dateStr,INSTDT),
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
                    //   //ShowCapturedWidget(context, capturedImage!);
                    //   SaveImage(capturedImage);
                    //   setState(() {
                    //     isShowDownloadButton = true;
                    //   });
                    // }).catchError((onError) {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //      SnackBar(content: Text('${onError.toString()}')),
                    //   );
                    // });
                  },
                  child: const Text('Download')),
            ),
          ],
        ),
      ),
    );
  }

  Future<QrModel> getQrCode(String contract_no) async {
    final controller = Get.put(Contractcontroller());

    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts = AccountDetails_Controller.posts;

    String FMINODAMOUNT = posts.FMINODAMOUNT ?? '';
    String ODAMT = posts.ODAMT ?? '';
    DateTime d = DateTime.now(); // 30/09/2021 15:54:30

    String month =
        (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
    String day =
        (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
    String dateStr = '$day/$month/${d.year}'; //'2024-11-29
    String INSTDT = posts.INSTDT ?? '';

    QrModel qrModel = QrModel();

    qrModel.contract_no = controller.contract_no.value;
    qrModel.contract_name = controller.contract_name.value;
    qrModel.ODAMT = ODAMT;
    qrModel.INSTDT = INSTDT;
    qrModel.dateStr = dateStr;
    qrModel.FMINODAMOUNT = FMINODAMOUNT;

    qrModel.CANCELFEE = posts.CANCELFEE;
    qrModel.TPENALCHRG = posts.TPENALCHRG;

    return qrModel;
  }

  void SaveImage(Uint8List? capturedImage) async {
    Uint8List pngBytes = capturedImage ?? Uint8List(0);
    final tempPath = (await getTemporaryDirectory()).path;

    final String path = '$tempPath/qr_${DateTime.now().millisecond}.png';
    //final path = tempPath + "qr.png";
    File imgFile = File(path);
    await imgFile.writeAsBytes(pngBytes);

    final image = decodeImage(imgFile.readAsBytesSync())!;
    
    await imgFile.writeAsBytes(encodeJpg(image));

    await ImagesPicker.saveImageToAlbum(imgFile, albumName: "qr").then((value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Download Successful')),
      );
    });
  }
  
  Widget createWidget(String contract_no,String contract_name ,String ODAMT ,String FMINODAMOUNT,String dateStr,String INSTDT) {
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
                      Text(contract_no.toString()[0] == '9' ? contract_no.toString().substring(1)  : contract_no)
                    ],
                  )),
                  Expanded(
                      child: Column(
                    children: [
                      const Text('Contract Name'),
                      //Text('${controller.contract_name}'),
                      Text(contract_name),
                    ],
                  )),
                ],
              ),
            ),
        
           
          
            const Center(
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                child: Text('QR Code สำหรับการชำระเงิน'),
              ),
            ),
            
            BarcodeWidget(
              padding: const EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
              barcode: Barcode.qrCode(),
              data: contract_no.toString()[0] == '9'
                  ? '|010556608256301\r${contract_no.toString().substring(1)}\r01\r000'
                  : '|010553705140001\r${contract_no}\r01\r000',
              width: 300,
              height: 300,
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
