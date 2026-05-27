import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/CollectionAddressDetailModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

class CollectionAddressDetailsScreen extends StatefulWidget {
  const CollectionAddressDetailsScreen({super.key});

  @override
  State<CollectionAddressDetailsScreen> createState() =>
      _CollectionAddressDetailsScreenState();
}

class _CollectionAddressDetailsScreenState
    extends State<CollectionAddressDetailsScreen> {
   late Future<List<CollectionAddressDetailModel>> accountDetail_Future;
  final controller = Get.put(Contractcontroller());

  @override
  void initState() {
    super.initState();
    // var userName = GetUserName().toString();
    // accountDetail_Future =
    //     getAccountDetail(userName, controller.contract_no.value);

    // debugPrint('accountDetail_Future : ${accountDetail_Future.toString()}');
  }

  @override
  Widget build(BuildContext context) {
    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts = AccountDetails_Controller.posts.list_collection_address_detail;
    
    return SingleChildScrollView(
      child : buildListContent(posts)
    //   child: FutureBuilder<List<CollectionAddressDetailModel>>(
    //   future: accountDetail_Future,
    //   builder: (context, snapshot) {
    //     if (snapshot.connectionState == ConnectionState.waiting) {
    //       // until data is fetched, show loader
    //       return const Center(child: CircularProgressIndicator());
    //     } else if (snapshot.hasData) {
    //       final posts = snapshot.data!;

    //       return buildListContent(posts);
    //     } else {
    //       // if no data, show simple Text
    //       return const Text("No data available");
    //     }
    //   },
    // )
    );
  }

  Widget buildListContent(List<CollectionAddressDetailModel> posts) {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: posts.length,
        itemBuilder: (BuildContext context, int index) {
          final post = posts[index];

          String TYP = post.TYP ?? '';
          String AD1 = post.AD1 ?? '';
          String AD2 = post.AD2 ?? '';
          String CT = post.CT ?? '';

          return GestureDetector(
            child: createRowWidget(TYP, AD1, AD2, CT),
          );
        });
  }

  Future<List<CollectionAddressDetailModel>> getAccountDetail(
      String userName, String contract_no) async {
    return await getCollectionAddressDetailDataService(
        context, userName, contract_no);
  }

  Widget createRowWidget(String label, String value, String add2, String CT) {
    return Card(
      color: Colors.white,
      child: ListTile(
        title: Text(label),
        subtitle: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 2,
                child: Text(value),
              ),
              Text(CT),
            ]),
            Text(add2)
          ],
        ),
      ),
    );
  }

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();
    return userName;
  }
}
