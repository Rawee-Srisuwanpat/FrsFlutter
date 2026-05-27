import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/controller/DocushareController.dart';
import 'package:frs/events/docushareEvent.dart';
import 'package:frs/models/DocushareModel.dart';
import 'package:frs/screens/detailsScreens/PdfView.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

class DocuShareTabScreen extends StatefulWidget {
  const DocuShareTabScreen({super.key});

  @override
  State<DocuShareTabScreen> createState() => _DocuShareTabScreenState();
}

class _DocuShareTabScreenState extends State<DocuShareTabScreen> {
  late Future<DocushareModel> docushare_Future;
  final controller = Get.put(Contractcontroller());

  final docushareController = Get.put(DocushareController());

  @override
  void initState() {
    super.initState();

    //  var userName = GetUserName().toString();
    docushare_Future = getDocushare(controller.contract_no.value);
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: Colors.white,
      //appBar: appBar(username: userProvider.username),
      //drawer: const DrawerComp(),
      body: FutureBuilder<DocushareModel>(
        future: docushare_Future,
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
      ),
    );
  }

  Widget buildListContent(DocushareModel posts) {

    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts0 = AccountDetails_Controller.posts;

    String FMINODAMOUNT = posts0.FMINODAMOUNT ?? '';
    String ODAMT = posts0.ODAMT ?? '';
    DateTime d = DateTime.now(); // 30/09/2021 15:54:30

    String month =
        (d.month.toString().length == 1) ? "0${d.month}" : d.month.toString();
    String day =
        (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
    String dateStr = '$day/$month/${d.year}'; //'2024-11-29
    String INSTDT = posts0.INSTDT ?? '';

    
    final post = posts.list_contract_photos;
    return Column(
      children: [
        Card(
          color: Colors.white,
          child: Column(
            children: [

              Card(
            color: Colors.white,
            child: Row(
              children: [
                //const SizedBox(width: 20.0,),
                Expanded(
                    child: Column(
                  children: [
                    Text('Contract Number'),
                    Text('${controller.contract_no}')
                  ],
                )),
                Expanded(
                    child: Column(
                  children: [
                    Text('Contract Name'),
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
                  children: [Text('ยอดชำระเต็มจำนวน'), Text('${ODAMT}')],
                )),
                Expanded(
                    child: Column(
                  children: [
                    Text('ยอดชำระขั้นต่ำ'),
                    Text('${FMINODAMOUNT}'),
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
                  children: [const Text('วันสรุปยอดบัญชี'), Text('${dateStr}')],
                )),
                Expanded(
                    child: Column(
                  children: [
                    const Text('วันครบกำหนดชำระ'),
                    Text('${INSTDT}'),
                  ],
                )),
              ],
            ),
          ),


              const Align(
                  alignment: Alignment.centerLeft, child: Text('ID Card')),
              Visibility(
                visible: posts.list_other.first.name != null ? true : false ,
                child: ListTile(
                  leading: const Icon(Icons.image_search),
                  title: Text('${posts.list_other.first.name}'),
                  onTap: () {
                     docushareController.setValue(posts,'list_other');
                    // Navigator.pushNamed(context, '/pdf');
                
                
                   Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const PdfView(),
                          ),
                        );
                
                  },
                ),
              )
            ],
          ),
        ),

        Card(
          color: Colors.white,
          child: Column(
            children: [
              const Align(
                  alignment: Alignment.centerLeft, child: Text('Contact')),
              Visibility(
                visible: posts.list_contract_photos.first.name != null ? true : false ,
                child: ListTile(
                  leading: const Icon(Icons.image_search),
                  title: Text('${posts.list_contract_photos.first.name}'),
                  onTap: () {
                    docushareController.setValue(posts,'list_contract_photos');
                    //Navigator.pushNamed(context, '/pdf');
                
                     Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const PdfView(),
                          ),
                        );
                  },
                ),
              )
            ],
          ),
        ),

        Card(
          color: Colors.white,
          child: Column(
            children: [
              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('House registration')),
              Visibility(
                visible: posts.list_map_house.first.name != null ? true : false ,
                child: ListTile(
                  leading: const Icon(Icons.image_search),
                  title: Text('${posts.list_map_house.first.name}'),
                  onTap: () {
                    docushareController.setValue(posts,'list_map_house');
                    //Navigator.pushNamed(context, '/pdf');
                
                    Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const PdfView(),
                          ),
                        );
                  },
                ),
              )
            ],
          ),
        ),

        Card(
          color: Colors.white,
          child: Column(
            children: [
              const Align(
                  alignment: Alignment.centerLeft, child: Text('Other')),
              Visibility(
                visible: posts.list_field_customer.first.name != null ? true : false ,
                child: ListTile(
                  leading: const Icon(Icons.image_search),
                  title: Text('${posts.list_field_customer.first.name }'),
                   onTap: () {
                    docushareController.setValue(posts,'list_field_customer');
                    //Navigator.pushNamed(context, '/pdf');
                
                    Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const PdfView(),
                          ),
                        );
                  },
                ),
              )
            ],
          ),
        ),

        //Text('${posts.contract_no}'),
        //Text('${posts.name}'),
        //Text('${post.first.base64Img}'),
      ],
    );
  }

  Future<DocushareModel> getDocushare(String contract_no) async {
    return await getDocushareDataService(context, contract_no);
  }
}
