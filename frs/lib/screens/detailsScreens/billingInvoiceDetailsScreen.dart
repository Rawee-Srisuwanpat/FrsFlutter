import 'package:flutter/material.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/BillingInvoiceDetailModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

class BillingInvoiceDetailsScreen extends StatefulWidget {
  const BillingInvoiceDetailsScreen({super.key});

  @override
  State<BillingInvoiceDetailsScreen> createState() =>
      _BillingInvoiceDetailsScreenState();
}

class _BillingInvoiceDetailsScreenState
    extends State<BillingInvoiceDetailsScreen> {
  late Future<List<BillingInvoiceDetailModel>> accountDetail_Future;
  final controller = Get.put(Contractcontroller());
  @override
  void initState() {
    super.initState();

    // var userName = GetUserName().toString();
    // accountDetail_Future =
    //     getAccountDetail(userName, controller.contract_no.value);
  }

  @override
  Widget build(BuildContext context) {
    final AccountDetails_Controller = Get.put(AccountDetailsController());
    final posts = AccountDetails_Controller.posts.list_billing_invoice;

    return SingleChildScrollView(
        //padding: EdgeInsets.all(12.0),
        //DataTableExample(),

        child: buildListContent(posts)

        //   child: FutureBuilder<List<BillingInvoiceDetailModel>>(
        //   future: accountDetail_Future,
        //   builder: (context, snapshot) {
        //     if (snapshot.connectionState == ConnectionState.waiting) {
        //       return const Center(child:  CircularProgressIndicator() );
        //     } else if (snapshot.hasData) {
        //       final posts = snapshot.data!;
        //       return buildListContent(posts);
        //       //return MyDataSource(posts);
        //     } else {
        //       // if no data, show simple Text
        //       return const Text("No data available");
        //     }
        //   },
        // )
        );
  }

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();
    return userName;
  }

  Future<List<BillingInvoiceDetailModel>> getAccountDetail(
      String userName, String contract_no) async {
    return await getBillingInvoiceDataService(context, userName, contract_no);
  }

  Widget buildListContent(List<BillingInvoiceDetailModel> posts) {
    debugPrint('posts.length : ${posts.length}');

    final DataTableSource dataSource = MyDataSource(posts);
    return Theme(
        data: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.white)),
        child: PaginatedDataTable(
          //columnSpacing: 10.0,
          rowsPerPage: 9,
           headingRowHeight: 55,
          dataRowHeight: 40.0,

          headingRowColor: const WidgetStatePropertyAll(Colors.white),
          columns: const <DataColumn>[
            DataColumn(
              label: Text('Transaction Date'),
            ),
            DataColumn(
              label: Text('Amount'),
            ),
            DataColumn(
              label: Text('Mode'),
            ),
            DataColumn(
              label: Text('Date'),
            ),
            DataColumn(
              label: Text('Remark'),
            ),
          ],
          source: dataSource,
        ));
  }
}

class MyDataSource extends DataTableSource {
  List<BillingInvoiceDetailModel> _data = [];

  MyDataSource(List<BillingInvoiceDetailModel> _data) {
    this._data = _data;
  }

  @override
  //int get rowCount => 3;
  int get rowCount => _data.length;

  //accountDetail_Future.

  @override
  DataRow? getRow(int index) {
    debugPrint('index : $index');
    return DataRow(color: const WidgetStatePropertyAll(Colors.white), cells: [
      DataCell(Text(_data[index].DTTR.toString())),
      DataCell(Text(_data[index].AMT.toString())),
      DataCell(Text(_data[index].MD.toString())),
      DataCell(Text(_data[index].DTCH ?? '')),
      DataCell(Text(_data[index].RMK ?? '')),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;
}
