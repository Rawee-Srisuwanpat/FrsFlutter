import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/AccountDetailModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

class AnalyzeScreen extends StatefulWidget {
  const AnalyzeScreen({super.key});

  @override
  State<AnalyzeScreen> createState() => _AnalyzeScreenState();
}

class _AnalyzeScreenState extends State<AnalyzeScreen> {
  late Future<AccountDetailModel> accountDetail_Future;
  final controller = Get.put(Contractcontroller());

  void initState() {
    super.initState();
    // อาจจะใช้ อย่าลบ
    // var userName = GetUserName().toString();
    // accountDetail_Future =
    //     getAccountDetail(userName, controller.contract_no.value);
  }

  @override
  Widget build(BuildContext context) {
    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts = AccountDetails_Controller.posts;

    return SingleChildScrollView(
      child : buildListContent(posts)
    //   child: FutureBuilder<AccountDetailModel>(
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

  Future<AccountDetailModel> getAccountDetail(
      String userName, String contract_no) async {
    return await getAccountDetailDataService(context, userName, contract_no);
  }

  Widget buildListContent(AccountDetailModel posts) {
    String ML_Type = posts.ITYPE ?? '';
    String ML_Group_customer = posts.IGROUPCUSTOMER ?? '';
    String ML_Group_name = posts.SZRULE1 ?? '';
    String ML_score = posts.SZRULE2 ?? '';
    String DWH_Rule3 = posts.SZRULE3 ?? '';
    String DWH_Rule4 = posts.SZRULE4 ?? '';
    String DWH_Rule5 = posts.SZRULE5 ?? '';

    String DWH_Rule6 = posts.SZRULE6 ?? '';

    String DWH_Rule7 = posts.SZRULE7 ?? '';
    String DWH_Rule8 = posts.SZRULE8 ?? '';
    String DWH_Rule9 = posts.SZRULE9 ?? '';
    String DWH_Rule10 = posts.SZRULE10 ?? '';

    return Column(
      children: [
        createRowWidget('ML Type', ML_Type),
        const Divider(),
        createRowWidget('ML Group customer', ML_Group_customer),
        const Divider(),
        createRowWidget('ML Group Name', ML_Group_name),
        const Divider(),
        createRowWidget('ML Score', ML_score),
        const Divider(),
        createRowWidget('DWH Rule 3', DWH_Rule3),
        const Divider(),
        createRowWidget('DWH Rule 4', DWH_Rule4),
        const Divider(),
        createRowWidget('DWH Rule 5', DWH_Rule5),
        const Divider(),
        createRowWidget('DWH Rule 6', DWH_Rule6),
        const Divider(),
        createRowWidget('DWH Rule 7', DWH_Rule7),
        const Divider(),
        createRowWidget('DWH Rule 8', DWH_Rule8),
        const Divider(),
        createRowWidget('DWH Rule 9', DWH_Rule9),
        const Divider(),
        createRowWidget('DWH Rule 10', DWH_Rule10),
      ],
    );
  }

  Widget createRowWidget(String label, String value) {
    return Row(
      children: [
        const SizedBox(
          width: 20.0,
        ),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15.0,
            ),
          ),
        ),
        Expanded(child: Text(value)),
      ],
    );
  }

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();
    return userName;
  }
}
