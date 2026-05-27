import 'package:flutter/material.dart';
import 'package:frs/comm/appBar.dart';
import 'package:frs/comm/drawer.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/AccountDetailModel.dart';
import 'package:frs/screens/detailsScreens/CollectionAddressDetailsScreen.dart';
import 'package:frs/screens/detailsScreens/PaymentCodeTabScreen.dart';
import 'package:frs/screens/detailsScreens/accountSummaryScreen.dart';
import 'package:frs/screens/detailsScreens/addressDetailsScreen.dart';
import 'package:frs/screens/detailsScreens/analyzeScreen.dart';
import 'package:frs/screens/detailsScreens/billingInvoiceDetailsScreen.dart';
import 'package:frs/screens/detailsScreens/customerDetailScreen.dart';
import 'package:frs/screens/detailsScreens/followupHistoryScreen.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class AccountDetailScreen extends StatefulWidget {

   late String _tabSelected;
   AccountDetailScreen(String tabSelected,{super.key}) {
      _tabSelected = tabSelected;
   }

  @override
  State<AccountDetailScreen> createState() => _AccountDetailScreenState(_tabSelected);
}

class _AccountDetailScreenState extends State<AccountDetailScreen>
    with SingleTickerProviderStateMixin {

  _AccountDetailScreenState(String tabSelected) {
     _tabSelected = tabSelected;
  }
  late String _tabSelected;
  late Future<AccountDetailModel> accountDetail_Future;
  final controller = Get.put(Contractcontroller());

  final AccountDetailscontroller = Get.put(AccountDetailsController());

  late TabController _tabController;

  bool isClickedTab0 = true;
  bool isClickedTab1 = false;
  bool isClickedTab2 = false;
  bool isClickedTab3 = false;
  bool isClickedTab4 = false;
  bool isClickedTab5 = false;
  bool isClickedTab6 = false;
  bool isClickedTab7 = false;

  void initState() {
    super.initState();
    var userName = GetUserName().toString();
    accountDetail_Future =
        getAccountDetail(userName, controller.contract_no.value);

    _tabController = TabController(length: 8, vsync: this);

    _tabController.addListener(() {
      //debugPrint('index is ${_tabController.index}');
      setState(() {
        setStateButton(_tabController.index);
      });
    });

    if (_tabSelected != '0'){
      changeTab(5);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(username: userProvider.username, page: 'NotHomeScreen'),
      body: FutureBuilder<AccountDetailModel>(
        future: accountDetail_Future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final posts = snapshot.data!;
            return buildListContent(posts);
          } else {
            return const Text("No data available");
          }
        },
      ),
      drawer: const DrawerComp(),
    );
  }

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();
    return userName;
  }

  Future<AccountDetailModel> getAccountDetail(
      String userName, String contract_no) async {
    return await getAccountDetailDataService(context, userName, contract_no);
  }

  Widget buildListContent(AccountDetailModel posts) {
    setStateValue(posts);
    return DefaultTabController(
      length: 8,
      child: Column(
        children: [
          // ButtonsTabBar(
          //     backgroundColor: Colors.blue[600],
          //     unselectedBackgroundColor: Colors.white,
          //     labelStyle: const TextStyle(
          //       color: Colors.white,
          //       fontWeight: FontWeight.bold,
          //     ),
          //     unselectedLabelStyle: TextStyle(
          //       color: Colors.blue[600],
          //       fontWeight: FontWeight.bold,
          //     ),
          //     borderWidth: 1,
          //     unselectedBorderColor: const Color.fromARGB(255, 30, 136, 229),
          //     radius: 100,
          //     tabs: const [
          //       Tab(text: 'Customer Details'),
          //       Tab(text: 'Analyze'),
          //       Tab(text: 'Account Summary'),
          //       Tab(text: 'Address Details'),
          //       Tab(text: 'Collection Address Details'),
          //       Tab(text: 'Follow-up History'),
          //       Tab(text: 'Billing/Invoice Details'),
          //     ]),

          const SizedBox(
            height: 10.0,
          ),
          Row(
            //mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: OverflowBar(
                alignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      createMaterialButton(Icons.edit_document, 0, isClickedTab0),
                      Column(
                        children: [
                          createTextUnderButton('Customer', 0),
                          createTextUnderButton('Details', 0),
                        ]
                      ),
                      
                    ],
                  ),
                  Column(
                    children: [
                      createMaterialButton(Icons.search, 1, isClickedTab1),
                      Column(
                        children: [
                          createTextUnderButton('Analyze', 1),
                          createTextUnderButton(' ', 1),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      createMaterialButton(Icons.summarize_sharp, 2, isClickedTab2),
                      Column(
                        children: [
                            createTextUnderButton('Account', 2),
                            createTextUnderButton('Summary', 2),
                        ],
                      ),
                      
                    ],
                  ),
                  Column(
                    children: [
                      createMaterialButton(
                          Icons.home_work_outlined, 3, isClickedTab3),
                      Column(
                          children: [
                            createTextUnderButton('Address', 3),
                            createTextUnderButton('Details', 3),
                          ],
                      ),
                      
                    ],
                  ),
                ],
                            ),
              ),
            ]
          ),

          const SizedBox(
            height: 10.0,
          ),
          Row(
             //mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: OverflowBar(
                  alignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    //SizedBox(width: 3,),
                    Column(
                      children: [
                        createMaterialButton(Icons.home_work_sharp, 4, isClickedTab4),
                        Column(
                          children: [
                            createTextUnderButton('Collection', 4),
                            createTextUnderButton('Address', 4),
                            createTextUnderButton('Details', 4),
                          ],
                        )
                      ],
                    ),
                    //SizedBox(width: 6,),
                    Column(
                      children: [
                        createMaterialButton(
                            Icons.business_outlined, 5, isClickedTab5),
                        Column(
                          children: [
                            createTextUnderButton('Follow-up', 5),
                            createTextUnderButton('History', 5),
                            createTextUnderButton(' ', 5),
                          ],
                        )
                      ],
                    ),
                    //SizedBox(width: 5,),
                    Column(
                      children: [
                        createMaterialButton(
                            Icons.personal_video_rounded, 6, isClickedTab6),
                        Column(
                          children: [
                            createTextUnderButton('Billing/', 6),
                            createTextUnderButton('Invoice', 6),
                            createTextUnderButton('Details', 6),
                          ],
                        )
                      ],
                    ),
                    //SizedBox(width: 3,),
                    Column(
                      children: [
                        createMaterialButton(
                            Icons.qr_code, 7, isClickedTab7),
                        Column(
                          children: [
                            createTextUnderButton('Payment', 7),
                            createTextUnderButton('Code', 7),
                            createTextUnderButton(' ', 7),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10.0,
          ),
          Expanded(
              child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            controller: _tabController,
            children: const [
              CustomerDetailScreen(),
              AnalyzeScreen(),
              AccountSummaryScreen(),
              AddressDetailsScrren(),
              CollectionAddressDetailsScreen(),
              FollowupHistoryScreen(),
              BillingInvoiceDetailsScreen(),
              PaymentCodeTabScreen()
            ],
          )),
        ],
      ),
    );
  }

  void setStateValue(AccountDetailModel posts) {
    //debugPrint('posts.list_collection_address_detail.length : ${posts.list_collection_address_detail.length}');
    AccountDetailscontroller.setValue(posts);

    // String contractNo1 = posts.LANO ?? '';
    // String contractId = posts.LCNO ?? '';
    // String first_name = posts.FN  ?? '';
    // String last_name = posts.LN ?? '';
    // String gender = posts.GEN ?? '';
    // String marital_status = posts.CMS ?? '';
    // String occupation = posts.OCC ?? '';

    // String income_date = posts.INCOMEDATE ?? '';

    // String address = posts.ADDR ?? '';
    // String area = posts.nnnnnn ?? '';
    // String email_id = posts.nnnn ?? '';
    // String phone1  = posts.PHONE1 ?? '';
    // String phone2  = posts.PHONE2 ?? '';
    // String phone3  = posts.PHONE3 ?? '';
    // String phone4  = posts.PHONE4 ?? '';

    //  AccountDetailscontroller.setTab1(contractNo1, contractId,first_name,last_name,gender,marital_status,occupation,income_date,address,area,email_id,phone1,phone2,phone3,phone4);
  }

  void setStateButton(int i) {
    isClickedTab0 = (i == 0) ? true : false;
    isClickedTab1 = (i == 1) ? true : false;
    isClickedTab2 = (i == 2) ? true : false;
    isClickedTab3 = (i == 3) ? true : false;
    isClickedTab4 = (i == 4) ? true : false;
    isClickedTab5 = (i == 5) ? true : false;
    isClickedTab6 = (i == 6) ? true : false;
    isClickedTab7 = (i == 7) ? true : false;
  }

  void changeTab(int i) {
    _tabController.animateTo(i);
    setState(() {
      setStateButton(i);
    });
  }

  Widget createTextUnderButton(String text, int i) {
    return GestureDetector(
      onTap: () => changeTab(i),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }

  Widget createMaterialButton(IconData icon, int i, bool isClickedTab) {
    return MaterialButton(
        color: isClickedTab ? Colors.blue.shade900 : Colors.blue,
        shape: const CircleBorder(),
        textColor: Colors.white,
        highlightColor: Colors.blue.shade900,
        padding: const EdgeInsets.all(10),
        onPressed: () => changeTab(i),
        child: Icon(
          icon,
          size: 32,
        ));
  }
}
