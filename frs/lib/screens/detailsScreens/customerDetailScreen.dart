import 'package:direct_caller_sim_choice/direct_caller_sim_choice.dart';
import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/AccountDetailModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

class CustomerDetailScreen extends StatefulWidget {
  const CustomerDetailScreen({super.key});

  @override
  State<CustomerDetailScreen> createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends State<CustomerDetailScreen> {
  late Future<AccountDetailModel> accountDetail_Future;
  final controller = Get.put(Contractcontroller());

  @override
  void initState() {
    super.initState();

    // อาจจะใช้ อย่าลบ
    //  var userName = GetUserName().toString();
    //   accountDetail_Future = getAccountDetail(userName,controller.contract_no.value);
  }

  @override
  Widget build(BuildContext context) {
    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts = AccountDetails_Controller.posts;

    return SingleChildScrollView(child: buildListContent(posts)
        // child: FutureBuilder<AccountDetailModel>(
        //   future: accountDetail_Future,
        //   builder: (context, snapshot) {
        //      if (snapshot.connectionState == ConnectionState.waiting) {
        //           // until data is fetched, show loader
        //           return const Center(child:  CircularProgressIndicator() );
        //         } else if (snapshot.hasData) {
        //           final posts = snapshot.data!;
        //           return buildListContent(posts);
        //         } else {
        //           // if no data, show simple Text
        //           return const Text("No data available");
        //         }

        //   },
        // )

        );
  }

  Future<AccountDetailModel> getAccountDetail(
      String userName, String contract_no) async {
    return await getAccountDetailDataService(context, userName, contract_no);
  }

  Widget buildListContent(AccountDetailModel posts) {
    String contractNo1 = posts.LANO ?? '';
    String contractId = posts.LCNO ?? '';
    String first_name = posts.FN ?? '';
    String last_name = posts.LN ?? '';
    String gender = posts.GEN ?? '';
    String marital_status = posts.CMS ?? '';
    String occupation = posts.OCC ?? '';

    String income_date = posts.INCOMEDATE ?? '';

    String address = posts.ADDR ?? '';
    String area = posts.nnnnnn ?? '';
    String email_id = posts.nnnn ?? '';
    String phone1 = posts.PHONE1 ?? '';
    String phone2 = posts.PHONE2 ?? '';
    String phone3 = posts.PHONE3 ?? '';
    String phone4 = posts.PHONE4 ?? '';

    return Column(
      children: [
        createRowWidget('Contract No.', contractNo1),
        const Divider(),
        createRowWidget('Customer ID Card', contractId),
        const Divider(),
        createRowWidget('First Name', first_name),
        const Divider(),
        createRowWidget('Last Name', last_name),
        const Divider(),
        createRowWidget('Gender', gender),
        const Divider(),
        createRowWidget('Marital Status', marital_status),
        const Divider(),
        createRowWidget('Occupation', occupation),
        const Divider(),
        createRowWidget('Income Date', income_date),
        const Divider(),
        createRowWidget('Address', address),
        const Divider(),
        createRowWidget('Area', area),
        const Divider(),
        createRowWidget('Email ID', email_id),
        const Divider(),
        createRowWidget('Phone 1', phone1),
        const Divider(),
        createRowWidget('Phone 2', phone2),
        const Divider(),
        createRowWidgetCanCallout('Phone 3', phone3),
        const Divider(),
        createRowWidget('Phone 4', phone4),
        const Divider(),
      ],
    );
  }

  Widget createRowWidgetCanCallout(String label, String value) {
    return Row(
      children: [
        const SizedBox(
          width: 20.0,
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 15.0,
          ),
        ),
        const SizedBox(
          width: 130.0,
        ),
        GestureDetector(
            onTap: () {
              telClicked();
            },
            child: Text(
              value ,
              style: const TextStyle(
                color : Colors.blue,
                decoration: TextDecoration.underline,
                decorationThickness: 2,
                decorationColor: Colors.blue,
              ),
            )),
      ],
    );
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
