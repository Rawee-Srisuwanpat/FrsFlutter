//import 'package:fl_chart/fl_chart.dart';
import 'package:d_chart/d_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:frs/comm/appBarHome.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/events/dashboardEvent.dart';
import 'package:frs/models/DashBoardModel.dart';
import 'package:frs/models/DashBoardNewModel.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  GlobalKey Mykey = GlobalKey();

  int touchedIndex = 0;

  double w_col1 = 350.0;
  double w_col2 = 70.0;
  double w_col3 = 70.0;
  double w_col4 = 70.0;
  double w_col5 = 70.0;
  double w_col6 = 70.0;
  double w_col7 = 70.0;

  double row_height = 50.0;
  double node_horizon_indent = 20.0;

  Color row_color = Color.fromARGB(255, 240, 238, 238);
  Color row_line_color = Color.fromRGBO(218, 216, 216, 0.4);

  //late Future<Dashboardmodel> getDashBoard_Future;
  late Future<List<DashboardNewModel>> getDashBoard_Future;

  List<DashboardNewModel> listData = [];

  List<dynamic> items = [];
  String hintText = 'Please choose collector ';
  String TotalText = '';

  String? valueSelected;

  List<OrdinalData> ordinalDataList = [
    // OrdinalData(
    //   domain: 'D1',
    //   measure: 50,
    //   color: Colors.blue,
    // ),
    // OrdinalData(
    //   domain: '> D3',
    //   measure: 20,
    //   color: Colors.cyan,
    // ),
    // OrdinalData(
    //   domain: 'D3',
    //   measure: 7,
    //   color: Colors.deepPurple,
    // ),
    // OrdinalData(
    //   domain: 'visit',
    //   measure: 3,
    //   color: Colors.blue.shade800,
    // ),
    // OrdinalData(
    //   domain: 'follow up',
    //   measure: 12,
    //   color: Colors.blue.shade400,
    // ),

    //  OrdinalData(
    //   domain: 'D2',
    //   measure: 8,
    //   color: Colors.blue.shade200,
    // ),
  ];

  @override
  void initState() {
    super.initState();
    getDashBoard_Future = getDashBoard();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: appBarHome(
        username: userProvider.username,
        page: 'DashboardScreen',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width,
            minHeight: MediaQuery.of(context).size.height * 0.9 , //Previous Device
            //minHeight: MediaQuery.of(context).size.height * 0.89 , //New Device
          ),
          child: Container(
            padding: EdgeInsets.zero,
            color: Colors.white,
            child: FutureBuilder(
              future: getDashBoard_Future,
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
          ),
        ),
      ),
    );
  }

  //Future<Dashboardmodel> getDashBoard() async {
  Future<List<DashboardNewModel>> getDashBoard() async {
    return await getDashBoardDataService(context);
  }

  //Widget buildListContent(Dashboardmodel posts) {
  Widget buildListContent(List<DashboardNewModel> posts) {
    // return SingleChildScrollView(
    //   scrollDirection: Axis.horizontal,
    //   child: Column(children: [
    //     Container(
    //       width: 820,
    //       height: row_height,
    //       decoration: BoxDecoration(border: Border.all()),
    //       child: Row(
    //         children: [
    //           Container(
    //               width: w_col1 + (node_horizon_indent * 2) + 8,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               //color: Colors.red,
    //               child: const Center(child: Text("Name"))),
    //           Container(
    //               key: Mykey,
    //               width: w_col2,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               //color: Colors.blue,
    //               child: const Center(child: Text("Account"))),
    //           Container(
    //               width: w_col3,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               child: const Center(child: Text("D1"))),
    //           Container(
    //               width: w_col4,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               child: Center(child: const Text("D2"))),
    //           Container(
    //               width: w_col5,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               child: Center(child: const Text("D3"))),
    //           Container(
    //               width: w_col6,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               child: Center(child: const Text("follow up"))),
    //           Container(
    //               width: w_col7,
    //               height: row_height,
    //               decoration: BoxDecoration(border: Border.all()),
    //               child: Center(child: const Text("visit fee"))),
    //         ],
    //       ),
    //     ),
    //     TreeView(
    //       indent: node_horizon_indent,
    //       nodes: [
    //         for (int i = 0; i < posts.level0.length; i++)
    //           CreateTreeNodeLevel0(posts.level0[i], posts),
    //       ],
    //     ),
    //    // CreateChart(),
    //   ]),
    // );

    // items = [];
    // for (int i = 0; i < posts.level4.length; i++) {
    //   items.add(posts.level5.name);
    //   debugPrint('Added');
    // }

    listData = [];

    items = [];

    items.add('Please choose collector ');

    for (int i = 0; i < posts.length; i++) {
      items.add('${posts[i].TeamName} | ${posts[i].UserName!.toUpperCase()}');
      debugPrint('Added');

      listData.add(posts[i]);
    }

    return CreateChart();
  }

  TreeNode CreateTreeNodeLevel0(TreeDataDtoModel level0, Dashboardmodel posts) {
    return TreeNode(
      content: Container(
        //color: row_color,
        //height: row_height,
        // decoration: const BoxDecoration(
        //   //border: Border.all(),
        //   color: Color.fromARGB(255, 197, 190, 190),
        // ),
        child: Row(children: [
          Container(
              width: w_col1,
              //color: Colors.red,
              height: row_height,
              decoration: GetBoxDecorationButtonLineStyle(),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(level0.name ?? ''))),
          Container(
              width: w_col2,
              //color: Colors.blue,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.Account ?? '')),
          Container(
              width: w_col3,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D1 ?? '')),
          Container(
              width: w_col4,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D2 ?? '')),
          Container(
              width: w_col5,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D3 ?? '')),
          Container(
              width: w_col6,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.follow_up ?? '')),
          Container(
              width: w_col7,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.visit_fee ?? '')),
        ]),
      ),
      children: [
        for (int i = 0; i < posts.level1.length; i++)
          CreateTreeNodeLevel1(posts.level1[i], posts),
      ],
    );
  }

  TreeNode CreateTreeNodeLevel1(TreeDataDtoModel level0, Dashboardmodel posts) {
    return TreeNode(
      content: Container(
        //color: row_color,
        //height: row_height,
        // decoration: BoxDecoration(
        //   border: Border(bottom:  BorderSide(color: row_color)),
        //   //color: Color;
        // ),
        child: Row(children: [
          Container(
              width: w_col1 - (node_horizon_indent * 1),
              //color: Colors.red,
              height: row_height,
              //decoration: BoxDecoration(border: Border.all()),
              decoration: GetBoxDecorationButtonLineStyle(),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(level0.name ?? ''))),
          Container(
              width: w_col2,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.Account ?? '')),
          Container(
              width: w_col3,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.D1 ?? '')),
          Container(
              width: w_col4,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.D2 ?? '')),
          Container(
              width: w_col5,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.D3 ?? '')),
          Container(
              width: w_col6,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.follow_up ?? '')),
          Container(
              width: w_col7,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.visit_fee ?? '')),
        ]),
      ),
      children: [
        for (int i = 0; i < posts.level2.length; i++)
          CreateTreeNodeLevel2(posts.level2[i], posts),
      ],
    );
  }

  TreeNode CreateTreeNodeLevel2(TreeDataDtoModel level0, Dashboardmodel posts) {
    return TreeNode(
      content: Container(
        height: row_height,
        // decoration: BoxDecoration(
        //   //border: Border.all(),
        //   color: row_color,
        // ),
        child: Row(children: [
          Container(
              width: w_col1 - (node_horizon_indent * 2),
              height: row_height,
              decoration: GetBoxDecorationButtonLineStyle(),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(level0.name ?? ''))),
          Container(
              width: w_col2,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.Account ?? '')),
          Container(
              width: w_col3,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D1 ?? '')),
          Container(
              width: w_col4,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D2 ?? '')),
          Container(
              width: w_col5,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D3 ?? '')),
          Container(
              width: w_col6,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.follow_up ?? '')),
          Container(
              width: w_col7,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.visit_fee ?? '')),
        ]),
      ),
      children: [
        for (int i = 0; i < posts.level3.length; i++)
          CreateTreeNodeLevel3(posts.level3[i], posts),
      ],
    );
  }

  TreeNode CreateTreeNodeLevel3(TreeDataDtoModel level0, Dashboardmodel posts) {
    return TreeNode(
      content: Container(
        //color: row_color,
        child: Row(children: [
          Container(
              width: w_col1 - (node_horizon_indent * 3),
              height: row_height,
              //color: Colors.red,
              decoration: GetBoxDecorationButtonLineStyle(),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(level0.name ?? ''))),
          Container(
              width: w_col2,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.Account ?? '')),
          Container(
              width: w_col3,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.D1 ?? '')),
          Container(
              width: w_col4,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.D2 ?? '')),
          Container(
              width: w_col5,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.D3 ?? '')),
          Container(
              width: w_col6,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.follow_up ?? '')),
          Container(
              width: w_col7,
              height: row_height,
              decoration: GetBoxDecorationGreyStyle(),
              child: Text(level0.visit_fee ?? '')),
        ]),
      ),
      children: [
        for (int i = 0; i < posts.level4.length; i++)
          CreateTreeNodeLevel4(posts.level4[i], posts),
      ],
    );
  }

  TreeNode CreateTreeNodeLevel4(TreeDataDtoModel level0, Dashboardmodel posts) {
    return TreeNode(
      content: Container(
        //height: row_height,
        // decoration: BoxDecoration(
        //   //border: Border.all(),
        //   color: row_color,
        // ),
        child: Row(children: [
          Container(
              width: w_col1 - (node_horizon_indent * 4),
              height: row_height,
              decoration: GetBoxDecorationButtonLineStyle(),
              //color: Colors.red,
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(level0.name ?? ''))),
          Container(
              width: w_col2,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.Account ?? '')),
          Container(
              width: w_col3,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D1 ?? '')),
          Container(
              width: w_col4,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D2 ?? '')),
          Container(
              width: w_col5,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.D3 ?? '')),
          Container(
              width: w_col6,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.follow_up ?? '')),
          Container(
              width: w_col7,
              height: row_height,
              decoration: GetBoxDecorationWhiteStyle(),
              child: Text(level0.visit_fee ?? '')),
        ]),
      ),
      children: [
        //     for(int i = 0 ; i < posts.level5.length ; i++)
        CreateTreeNodeLevel5(posts.level5, posts),
      ],
    );
  }

  TreeNode CreateTreeNodeLevel5(TreeDataDtoModel level0, Dashboardmodel posts) {
    // RenderBox box = Mykey.currentContext.findRenderObject() as RenderBox;
    //Offset position = box.localToGlobal(Offset.zero);
    // double x = position.dx;
    // final Size size = box.size;

    // debugPrint('x : $x');

    // debugPrint('size : ${size.width}');

    return TreeNode(
      content: Container(
        child: Container(
          //,color: row_color,
          child: Row(children: [
            Container(
                width: w_col1 - (node_horizon_indent * 5),
                height: row_height,
                decoration: GetBoxDecorationButtonLineStyle(),
                //color: Colors.red,
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(level0.name ?? ''))),
            Container(
                width: w_col2,
                height: row_height,
                decoration: GetBoxDecorationGreyStyle(),
                child: Center(child: Text(level0.Account ?? ''))),
            Container(
                width: w_col3,
                height: row_height,
                decoration: GetBoxDecorationGreyStyle(),
                child: Center(child: Text(level0.D1 ?? ''))),
            Container(
                width: w_col4,
                height: row_height,
                decoration: GetBoxDecorationGreyStyle(),
                child: Center(child: Text(level0.D2 ?? ''))),
            Container(
                width: w_col5,
                height: row_height,
                decoration: GetBoxDecorationGreyStyle(),
                child: Center(child: Text(level0.D3 ?? ''))),
            Container(
                width: w_col6,
                height: row_height,
                decoration: GetBoxDecorationGreyStyle(),
                child: Center(child: Text(level0.follow_up ?? ''))),
            Container(
                width: w_col7,
                height: row_height,
                decoration: GetBoxDecorationGreyStyle(),
                child: Center(child: Text(level0.visit_fee ?? ''))),
          ]),
        ),
      ),
    );
  }

  BoxDecoration GetBoxDecorationGreyStyle() {
    return BoxDecoration(
        border: Border.all(color: row_line_color), color: row_color);
  }

  BoxDecoration GetBoxDecorationWhiteStyle() {
    return BoxDecoration(border: Border.all(color: row_line_color));
  }

  BoxDecoration GetBoxDecorationButtonLineStyle() {
    //return BoxDecoration(border: Border.all(color: row_line_color) ,color: row_color);

    return BoxDecoration(
      border: Border(bottom: BorderSide(color: row_line_color)),
    );
  }

  Widget CreateChart() {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    EasyLoading.dismiss();
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            color: Colors.blue,
            child: Column(
              children: [
                Row(
                  children: [
                    const SizedBox(width: 40.0),
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.blue.shade800,
                      child: Text(
                        '${userProvider.username.substring(0, 2).capitalize}',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: font_bold,
                          fontSize: font_normall,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: font_bold,
                            fontSize: font_normall,
                          ),
                        ),
                        Text(
                          "Collection (${userProvider.username})",
                          style: TextStyle(
                            color: Colors.white,
                            //fontWeight: font_bold,
                            fontSize: font_normall,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 40.0),
              ],
            ),
          ),
          const SizedBox(height: 40.0),
          CreateDropdown(),
          const SizedBox(height: 40.0),
          Row(children: [
            const SizedBox(width: 20.0),
            createButton(Colors.cyan),
            createText(' visit'),
            const SizedBox(width: 20.0),
            createButton(Colors.blue),
            createText(' follow up'),
            const SizedBox(width: 20.0),
            createButton(Colors.blue.shade800),
            createText(' D1'),
            const SizedBox(width: 20.0),
            createButton(Colors.blue.shade400),
            createText(' D2'),
            const SizedBox(width: 20.0),
            createButton(Colors.blue.shade200),
            createText(' D3'),
            const SizedBox(width: 20.0),
            createButton(Colors.deepPurple),
            createText(' >D3'),
          ]),
          const SizedBox(height: 50.0),
          Center(
            child: SizedBox(
              width: 420,
              height: 300,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  children: [
                    DChartPieO(
                      data: ordinalDataList,
                      customLabel: (ordinalData, index) {
                        return '${ordinalData.domain}\n${ordinalData.measure == 0.1 ? 0 : ordinalData.measure}';
                      },
                      configRenderPie: ConfigRenderPie(
                        strokeWidthPx: 0,
                        arcWidth: 50,
                        arcLabelDecorator: ArcLabelDecorator(
                          labelPosition: ArcLabelPosition.outside,
                          leaderLineStyle: const ArcLabelLeaderLineStyle(
                            color: Color.fromARGB(221, 254, 253, 253),
                            length: 0,
                            thickness: 0,
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            TotalText,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                              color: Colors.black87,
                            ),
                          ),
                          const Text(
                            'Today visit',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  createButton(Color color) {
    // return CircleAvatar(
    //   radius: 5,
    //   backgroundColor: Colors.blue.shade800,
    // );

    return CircleAvatar(
      radius: 5,
      backgroundColor: color,
    );
  }

  createText(String text1) {
    return Text(text1);
  }

  CreateDropdown() {
    return DropdownButtonHideUnderline(
        child: DropdownButton(
      hint: Text(hintText),
      icon: const Icon(
        Icons.arrow_drop_down_circle,
      ),
      items: items.map((value) {
        return DropdownMenuItem(
          value: value,
          child: Text('$value'),
        );
      }).toList(),
      onChanged: (Object? valueChange) {
        debugPrint('valueChange : $valueChange');

        if (valueChange == 'Please choose collector ') {
          ordinalDataList = [];
          setState(() {
            // TotalText = '${visit_data.measure} / ${Total}';
            hintText = valueChange.toString();
          });
          return;
        }

        List<String> splitValue = valueChange.toString().split('|');
        String team_name = splitValue[0];
        String user_name = splitValue[1];

        // debugPrint('user_name : ${user_name}');
        // debugPrint('team_name : ${team_name}');
        // debugPrint('listData : ${listData.length}');
        var item = listData.where((element) {
          return (element.UserName!.toUpperCase() == user_name.trim() &&
              element.TeamName == team_name.trim());
        });

        //debugPrint('item ${item.first.UserName}');

        ordinalDataList = [];
        // debugPrint('visit_amount : ${item.first.VISIT_FEE}');
        // debugPrint('visit_amount : ${item.first.FOLLOW_UP}');
        // debugPrint('visit_amount : ${item.first.D1}');

        num visit_amount = int.parse(item.first.VISIT_FEE ?? '0');
        if (visit_amount == 0) visit_amount = 0.1;
        OrdinalData visit_data = OrdinalData(
          domain: 'visit',
          measure: visit_amount,
          color: Colors.cyan,
        );

        num followup_amount = int.parse(item.first.FOLLOW_UP ?? '0');
        if (followup_amount == 0) followup_amount = 0.1;
        OrdinalData followup_data = OrdinalData(
          domain: 'follow up',
          measure: followup_amount,
          color: Colors.blue,
        );

        num D1_amount = int.parse(item.first.D1 ?? '0.1');
        if (D1_amount == 0) D1_amount = 0.1;
        OrdinalData D1_data = OrdinalData(
          domain: 'D1',
          measure: D1_amount,
          color: Colors.blue.shade800,
        );
        debugPrint('d1 = ${D1_amount}');

        num D2_amount = int.parse(item.first.D2 ?? '0.1');
        if (D2_amount == 0) D2_amount = 0.1;
        OrdinalData D2_data = OrdinalData(
          domain: 'D2',
          measure: D2_amount,
          color: Colors.blue.shade400,
        );
        debugPrint('d2 = ${D2_amount}');

        num D3_amount = int.parse(item.first.D3 ?? '0.1');
        if (D3_amount == 0) D3_amount = 0.1;
        OrdinalData D3_data = OrdinalData(
          domain: 'D3',
          measure: D3_amount,
          color: Colors.blue.shade200,
        );

        int d4 = int.parse(item.first.D4 ?? '0');
        int d5 = int.parse(item.first.D5 ?? '0');
        int d6 = int.parse(item.first.D6 ?? '0');

        debugPrint('d4+ d5+ d6 = ${d4 + d5 + d6}');

        num sumMoreThanD3 = (d4 + d5 + d6);

        if (sumMoreThanD3 == 0) sumMoreThanD3 = 0.1;

        OrdinalData MoreThanD3_data = OrdinalData(
          domain: '> D3',
          measure: sumMoreThanD3,
          color: Colors.deepPurple,
        );

        ordinalDataList.add(D1_data);
        ordinalDataList.add(D2_data);
        ordinalDataList.add(D3_data);
        ordinalDataList.add(MoreThanD3_data);

        ordinalDataList.add(visit_data);
        ordinalDataList.add(followup_data);

        //valueSelected = valueChange.toString();
        String Total = (item.first.Account ?? '0') == '0'
            ? '0'
            : (item.first.Account ?? '0');
        setState(() {
          TotalText =
              '${visit_data.measure == 0.1 ? 0 : visit_data.measure} / ${Total}';
          hintText = valueChange.toString();
        });
      },
      //value: valueSelected,
    ));
  }
}
