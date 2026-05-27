import 'package:flutter/material.dart';
import 'package:frs/comm/showDialogScal.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/FollowupHistoryModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class FollowupHistoryScreen extends StatefulWidget {
  const FollowupHistoryScreen({super.key});

  @override
  State<FollowupHistoryScreen> createState() => _FollowupHistoryScreenState();
}

class _FollowupHistoryScreenState extends State<FollowupHistoryScreen> {
  late Future<List<FollowupHistoryModel>> accountDetail_Future;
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
     final posts = AccountDetails_Controller.posts.list_followup_history;
    
    return SingleChildScrollView(
       child : buildListContent(posts)
      
    //   child: FutureBuilder<List<FollowupHistoryModel>>(
    //   future: accountDetail_Future,
    //   builder: (context, snapshot) {
    //     if (snapshot.connectionState == ConnectionState.waiting) {
    //       return const Center(child:  CircularProgressIndicator() );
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

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();
    return userName;
  }

  Future<List<FollowupHistoryModel>> getAccountDetail(
      String userName, String contract_no) async {
    return await getFollowUpHistoryDataService(context, userName, contract_no);
  }

  Widget buildListContent(List<FollowupHistoryModel> posts) {

    debugPrint('posts.length : ${posts.length}');
  
    // return ListView.builder(
    //   shrinkWrap: true,
    //   physics: const NeverScrollableScrollPhysics(),
    //   itemCount: posts.length,
    //   itemBuilder: (BuildContext context, int index) {
    //     final post = posts[index];

    //       // String TYP = post.TYP ?? '';
    //       // String AD1 = post.AD1 ?? '';
    //       // String AD2 = post.AD2  ?? '';
    //       // String CT = post.CT ?? '';

    //     return GestureDetector(
    //       child: createRowWidget(TYP,AD1,AD2,CT),
    //     );
         
    //   });

    
    final DataTableSource dataSource = MyDataSource(posts,context);
    return Theme(
      data: ThemeData( 
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white )
      ), 
      child: PaginatedDataTable(
        columnSpacing: 25.0,
      rowsPerPage : 9 ,
      headingRowHeight: 55,
      dataRowHeight: 40.0,
      headingRowColor: const WidgetStatePropertyAll(Colors.white),
      columns: const <DataColumn>[
        DataColumn(
          label: Text('Action'),
        ),
        DataColumn(
          label: Text('Action Date'),
        ),
        DataColumn(
          label: Text('Action Time'),
        ),
        DataColumn(
          label: Text('Result'),
        ),
        // DataColumn(
        //   label: Text('Next Action'),
        // ),
        // DataColumn(
        //   label: Text('Next Action Date'),
        // ),
        DataColumn(
          label: Text('Remark'),
        ),
      ],
      source: dataSource,
    )
    );
    
    // PaginatedDataTable(
    //   headingRowColor: const WidgetStatePropertyAll(Colors.white),
    //   columns: const <DataColumn>[
    //     DataColumn(
    //       label: Text('Action'),
    //     ),
    //     DataColumn(
    //       label: Text('Action Date'),
    //     ),
    //     DataColumn(
    //       label: Text('Result'),
    //     ),
    //     DataColumn(
    //       label: Text('Next Action'),
    //     ),
    //     DataColumn(
    //       label: Text('Next Action Date'),
    //     ),
    //     DataColumn(
    //       label: Text('Remark'),
    //     ),
    //   ],
    //   source: dataSource,
    // );
  }
  

}

// class DataTableExample extends StatelessWidget {
//   DataTableExample({super.key});
//   final DataTableSource dataSource = MyDataSource();
//   @override
//   Widget build(BuildContext context) {
//     return PaginatedDataTable(
//       headingRowColor: const WidgetStatePropertyAll(Colors.white),
//       columns: const <DataColumn>[
//         DataColumn(
//           label: Text('Action'),
//         ),
//         DataColumn(
//           label: Text('Action Date'),
//         ),
//         DataColumn(
//           label: Text('Result'),
//         ),
//         DataColumn(
//           label: Text('Next Action'),
//         ),
//         DataColumn(
//           label: Text('Next Action Date'),
//         ),
//         DataColumn(
//           label: Text('Remark'),
//         ),
//       ],
//       source: dataSource,
//     );
//   }
// }

class MyDataSource extends DataTableSource {

   List<FollowupHistoryModel> _data = [];
   late BuildContext _context ;

  MyDataSource(List<FollowupHistoryModel> _data ,BuildContext context) 
  {
    this._data = _data;
    this._context = context;
  }

  


  @override
  //int get rowCount => 3;
  int get rowCount => _data.length;

  //accountDetail_Future.

  @override
  DataRow? getRow(int index) {
    debugPrint('index : $index') ;
     return DataRow(
      color: const WidgetStatePropertyAll(Colors.white),
      cells: [
      DataCell(Text(_data[index].AC.toString()) ),
      DataCell(Text(_data[index].DTA.toString())),
      DataCell(Text(_data[index].DTA_Time.toString())),
      DataCell(Text(_data[index].RCD.toString())),
      // DataCell(Text(_data[index].NA ?? '')),
      // DataCell(Text(_data[index].DNA ?? '')),
      DataCell(
        GestureDetector(
          onTap: () {
            //debugPrint('${_data[index].RMK.toString()}');
            openDialogInFollowupHistory(this._context,
            _data[index].AC.toString(),
            _data[index].DTA.toString(),
            _data[index].DTA_Time.toString(),
            _data[index].RCD.toString(),
            _data[index].RMK.toString()
            );
            
          },
          child: (_data[index].RMK.toString().length > 24) ?
            Text('${_data[index].RMK.toString().substring(0,24)} ...')
          :
            Text(_data[index].RMK.toString()),
        )
      ),
    ]);
    /*
    switch (index) {
      case 0:
        return const DataRow(
          color: WidgetStatePropertyAll(Colors.white),
          cells: <DataCell>[
            DataCell(Text('Sarah')),
            DataCell(Text('19')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
          ],
        );
      case 1:
        return const DataRow(
          color: WidgetStatePropertyAll(Colors.white),
          cells: <DataCell>[
            DataCell(Text('Janine')),
            DataCell(Text('43')),
            DataCell(Text('Professor')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
          ],
        );
      case 2:
        return const DataRow(
          color: WidgetStatePropertyAll(Colors.white),
          cells: <DataCell>[
            DataCell(Text('William')),
            DataCell(Text('27')),
            DataCell(Text('Associate Professor')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
            DataCell(Text('Student')),
          ],
        );
      default:
        return null;
        */
    // }
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;

}
