import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/AccountDetailModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

class AccountSummaryScreen extends StatefulWidget {
  const AccountSummaryScreen({super.key});

  @override
  State<AccountSummaryScreen> createState() => _AccountSummaryScreenState();
}

class _AccountSummaryScreenState extends State<AccountSummaryScreen> {
  late Future<AccountDetailModel> accountDetail_Future;
  final controller = Get.put(Contractcontroller());

  @override
  void initState() {
    super.initState();
    // อาจจะใช้ อย่าลบ
  //   var userName = GetUserName().toString();
  //   accountDetail_Future =
  //       getAccountDetail(userName, controller.contract_no.value);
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
    String OSAMT = posts.OSAMT ?? '';
    String ODAMT = posts.ODAMT ?? '';
    String LNAMT = posts.LNAMT ?? '';
    String ODPERIOD = posts.ODPERIOD ?? '';
    String PDC = posts.PDC ?? '';
    String PF = posts.PF ?? '';

    String DD = posts.DD ?? '';

    String BC = posts.BC ?? '';

    String CTRUNK = posts.CTRUNK ?? '';
    String LATLONG = posts.LATLONG ?? '';
    String DS = posts.DS ?? '';
    String CYDAY = posts.CYDAY ?? '';
    String PDESC = posts.PDESC ?? '';
    String LICNUM = posts.LICNUM ?? '';
    String CARPROV = posts.CARPROV ?? '';
    String ENGNUM = posts.ENGNUM ?? '';
    String CHASISNUM = posts.CHASISNUM ?? '';
    String BRAND = posts.BRAND ?? '';
    String MODEL = posts.MODEL ?? '';
    String APPCOL = posts.APPCOL ?? '';
    //String LNAMT  = posts.LNAMT ?? '';
    String INSTALLMENT_AMOUNT = posts.INSTALLMENT_AMOUNT ?? '';
    String INTEREST_OVERDUE = posts.INTEREST_OVERDUE ?? '';
    String FVISITFEE = posts.FVISITFEE ?? '';
    String FMINDUEVISITFEE = posts.FMINDUEVISITFEE ?? '';
    String FMINODAMOUNT = posts.FMINODAMOUNT ?? '';
    String SZLATESTVISITFEETYPE = posts.SZLATESTVISITFEETYPE ?? '';
    String TPENALCHRG = posts.TPENALCHRG ?? '';
    String CANCELFEE = posts.CANCELFEE ?? '';
    String DISDATE = posts.DISDATE ?? '';
    String LSTPMTDT = posts.LSTPMTDT ?? '';
    String LSTAMTPAID = posts.LSTAMTPAID ?? '';
    String INSTDT = posts.INSTDT ?? '';

    return Column(
      children: [
        //   Row(
        //   children: [
        //      const SizedBox(width: 20.0,),
        //      const Expanded(
        //       flex: 2,
        //        child: Text('OS Amount' ,
        //               style: TextStyle(
        //                 fontSize: 15.0,
        //               ),
        //               ),
        //      ) ,
        //      Expanded(child: Text(OSAMT)),

        //   ],
        // ),

        createRowWidget('OS Amount', OSAMT),
        const Divider(),
        createRowWidget('OD Amount', ODAMT),
        const Divider(),
        createRowWidget('Principle Outstanding Amount', LNAMT),
        const Divider(),
        createRowWidget('Overdue Period', ODPERIOD),
        const Divider(),
        createRowWidget('Product Code', PDC),
        const Divider(),
        createRowWidget('Portforio', PF),
        const Divider(),
        createRowWidget('Aging DPD', DD),
        const Divider(),
        createRowWidget('Bucket', BC),
        const Divider(),
        createRowWidget('C TRUNK', CTRUNK),
        const Divider(),
        createRowWidget('LAT LONG', LATLONG),
        const Divider(),
        createRowWidget('Bucket History', DS),
        const Divider(),
        createRowWidget('Cycle Day', CYDAY),
        const Divider(),
        createRowWidget('Product Type', PDESC),
        const Divider(),
        createRowWidget('License Number', LICNUM),
        const Divider(),
        createRowWidget('Car Province', CARPROV),
        const Divider(),
        createRowWidget('Engine Number', ENGNUM),
        const Divider(),
        createRowWidget('Chassis Number', CHASISNUM),
        const Divider(),
        createRowWidget('Brand', BRAND),
        const Divider(),
        createRowWidget('Model Name', MODEL),
        const Divider(),
        createRowWidget('App color', APPCOL),
        const Divider(),
        createRowWidget('Finance Amount', LNAMT),
        const Divider(),
        createRowWidget('Installment Amount', INSTALLMENT_AMOUNT),
        const Divider(),
        createRowWidget('Interest Overdue', INTEREST_OVERDUE),
        const Divider(),
        createRowWidget('Visit Fee', FVISITFEE),
        const Divider(),
        createRowWidget('Min On Due/Visit Fee', FMINDUEVISITFEE),
        const Divider(),
        createRowWidget('Min O/D Amount', FMINODAMOUNT),
        const Divider(),
        createRowWidget('Lastest Visit Fee Type', SZLATESTVISITFEETYPE),
        const Divider(),
        createRowWidget('Total Penalty Fee', TPENALCHRG),
        const Divider(),
        createRowWidget('Total Collection Fee', CANCELFEE),
        const Divider(),
        createRowWidget('Contract date', DISDATE),
        const Divider(),
        createRowWidget('Last Payment Date', LSTPMTDT),
        const Divider(),
        createRowWidget('Last Payment Amount', LSTAMTPAID),
        const Divider(),
        createRowWidget('Installment Date', INSTDT),
        const Divider(),
      ],
    );
  }

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();
    return userName;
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
}
