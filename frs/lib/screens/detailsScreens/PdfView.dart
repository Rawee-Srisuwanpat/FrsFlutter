import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:frs/controller/DocushareController.dart';
import 'package:frs/models/PdfModel.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';


class PdfView extends StatefulWidget {

   //final  String? path;
  

  //const PdfView({super.key ,this.path}) ;
   //const PdfView({super.key, this.path}) ;

   const PdfView({super.key}) ;
 
    
  

  @override
  State<PdfView> createState() => _PdfViewState();

  // Future<String> loadPdf() async {

  //   final docushareController = Get.put(DocushareController());
  //   String base64String =  '';

  //     if (docushareController.valueClick == 'list_contract_photos')
  //     {
  //       base64String = docushareController.posts.list_contract_photos.first.base64Img ?? '';
  //     }
  //     else if  (docushareController.valueClick == 'list_map_house')
  //     {
  //        base64String = docushareController.posts.list_map_house.first.base64Img ?? '';
  //     }
  //     else if  (docushareController.valueClick == 'list_other')
  //     {
  //        base64String = docushareController.posts.list_other.first.base64Img ?? '';
  //     }else if ( docushareController.valueClick == 'list_field_customer')
  //     {
  //        base64String = docushareController.posts.list_field_customer.first.base64Img ?? '';
  //     }
  //      var fileName = 'sample';
       
  //     var bytes = base64Decode(base64String);
  //     final output = await getTemporaryDirectory();
  //     final file = File("${output.path}/$fileName.pdf");
  //     await file.writeAsBytes(bytes.buffer.asUint8List());

  //     //path ="${output.path}/$fileName.pdf" ;

  //     //debugPrint('path : $path');
  //     return file.path;
       
  // }

}

class _PdfViewState extends State<PdfView> with WidgetsBindingObserver {

   //String path = '/data/user/0/com.example.frs_sit/cache/sample.pdf';
   String path = '' ;
  late Future<Pdfmodel> pdf_Future;
  
  final Completer<PDFViewController> _controller =
  Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    pdf_Future = createFile();
  }

  @override
   Future<void> dispose() async {
      var fileName = 'sample';
      final output = await getTemporaryDirectory();
      final file = File("${output.path}/$fileName.pdf");
      //await file.delete();

      //super.dispose();
  }


  Future<Pdfmodel> createFile() async {
      final docushareController = Get.put(DocushareController());
      String base64String =  '';

      if (docushareController.valueClick == 'list_contract_photos')
      {
        base64String = docushareController.posts.list_contract_photos.first.base64Img ?? '';
      }
      else if  (docushareController.valueClick == 'list_map_house')
      {
         base64String = docushareController.posts.list_map_house.first.base64Img ?? '';
      }
      else if  (docushareController.valueClick == 'list_other')
      {
         base64String = docushareController.posts.list_other.first.base64Img ?? '';
      }else if ( docushareController.valueClick == 'list_field_customer')
      {
         base64String = docushareController.posts.list_field_customer.first.base64Img ?? '';
      }
       
      var fileName = 'sample';
      var bytes = base64Decode(base64String);
      final output = await getTemporaryDirectory();
      final file = File("${output.path}/$fileName.pdf");
      await file.writeAsBytes(bytes.buffer.asUint8List());

       
      return Pdfmodel.setPath (file.path);
     

  }
  
  
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Document"),
      ),
      body: FutureBuilder(
        future: pdf_Future,
        builder: (context, snapshot) {
          if (snapshot.hasData){
            final posts = snapshot.data!;
            return buildListContent(posts);

          }else{
            return const Text("No data available");
          }

        }
        
      ),
      // floatingActionButton: FutureBuilder(
      //   future: _controller.future,
      //   builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
      //     if (snapshot.hasData) {
      //       return FloatingActionButton.extended(
      //         label: Text("Go to ${pages! ~/ 2}"),
      //         onPressed: () async {
      //           await snapshot.data!.setPage(pages! ~/ 2);
      //         },
      //       );
      //     }

      //     return Container();
      //   }
      // ),
    );
  }
  
  Widget buildListContent(Pdfmodel posts) {

    return Stack(
          children: <Widget>[
            PDFView(
              filePath: posts.path, //path, // widget.path,
              enableSwipe: true,
              swipeHorizontal: true,
              autoSpacing: false,
              pageFling: true,
              pageSnap: true,
              defaultPage: currentPage!,
              fitPolicy: FitPolicy.BOTH,
              preventLinkNavigation:
                  false, // if set to true the link is handled in flutter
              backgroundColor: Colors.black,
              onRender: (_pages) {
                setState(() {
                  pages = _pages;
                  isReady = true;
                });
              },
              onError: (error) {
                setState(() {
                  errorMessage = error.toString();
                });
                debugPrint(error.toString());
              },
              onPageError: (page, error) {
                setState(() {
                  errorMessage = '$page: ${error.toString()}';
                });
                debugPrint('$page: ${error.toString()}');
              },
              onViewCreated: (PDFViewController pdfViewController) {
                _controller.complete(pdfViewController);
              },
              onLinkHandler: (String? uri) {
                debugPrint('goto uri: $uri');
              },
              onPageChanged: (int? page, int? total) {
                debugPrint('page change: $page/$total');
                setState(() {
                  currentPage = page;
                });
              },
            ),
            errorMessage.isEmpty
                ? !isReady
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : Container()
                : Center(
                    child: Text(errorMessage),
                  ),
          ],
        );
  }
  
  
  
  
}

