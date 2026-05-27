// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';

// import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
// import 'package:frs/controller/DocushareController.dart';
// import 'package:get/get.dart';
// import 'package:path_provider/path_provider.dart';


// class PdfScreen extends StatefulWidget {
//   const PdfScreen({super.key});

//   @override
//   State<PdfScreen> createState() => _PdfScreenState();
// }

// class _PdfScreenState extends State<PdfScreen> {

//   final docushareController = Get.put(DocushareController());
//   bool _isLoading = true;
//   late PDFDocument document;

//   @override
//   void initState() {
//     super.initState();
//     //loadDocument();

//     changePDF(3);
//   }

//   @override
//    Future<void> dispose() async {
   
//     debugPrint('Dispose used');

//       var fileName = 'sample';
//         final output = await getTemporaryDirectory();
//        final file = File("${output.path}/$fileName.pdf");
//       //await file.delete();

//     super.dispose();
//   }

//   loadDocument() async {
//     document = await PDFDocument.fromAsset('assets/sample.pdf');

//     setState(() => _isLoading = false);
//   }

//   changePDF(value) async {
//     setState(() => _isLoading = true);
//     if (value == 1) {
//       document = await PDFDocument.fromAsset('assets/sample2.pdf');
//     } else if (value == 2) {
//       document = await PDFDocument.fromURL(
//         "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
       
//       );
//     } else if (value == 3)
//     {
//       debugPrint('Start');
//       String base64String =  '';

//       if (docushareController.valueClick == 'list_contract_photos')
//       {
//         base64String = docushareController.posts.list_contract_photos.first.base64Img ?? '';
//       }
//       else if  (docushareController.valueClick == 'list_map_house')
//       {
//          base64String = docushareController.posts.list_map_house.first.base64Img ?? '';
//       }
//       else if  (docushareController.valueClick == 'list_other')
//       {
//          base64String = docushareController.posts.list_other.first.base64Img ?? '';
//       }else if ( docushareController.valueClick == 'list_field_customer')
//       {
//          base64String = docushareController.posts.list_field_customer.first.base64Img ?? '';
//       }
//       //  var base64String = 'JVBERi0xLjQKJeLjz9MKNiAwIG9iago8PAovQ3JlYXRvciA8NEI2RjY0NjE2QjIwNDM2MTcwNzQ3NTcyNjUyMDUwNzI2RjIwNTM2XDRo/31yY7+nt//0/06T76r7//pNpNjf6Ta64v99r031aM5npTwZ/pP02gm6Br+nSlw0mW9GgmPQQbXrnj+gg3T0/+PgpzdGFydHhyZWYKMTE0NjExMQolJUVPRgo=';
//        var fileName = 'sample';
       
//       var bytes = base64Decode(base64String);
//       final output = await getTemporaryDirectory();
//       final file = File("${output.path}/$fileName.pdf");
//       await file.writeAsBytes(bytes.buffer.asUint8List());

      
//        document = await PDFDocument.fromFile(file);
//        //await file.delete();
//     }
//     else {
//       document = await PDFDocument.fromAsset('assets/sample.pdf');
//     }
//     setState(() => _isLoading = false);
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//      appBar: AppBar(
//         title: const Text('PDFViewer'),
//       ),
//       body: Center(
//         child: _isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : 
//             PDFViewer(
//                 document: document,
//                 lazyLoad: false,
//                 zoomSteps: 1,
                
//               ),
//       ),
//     );
//   }
// }