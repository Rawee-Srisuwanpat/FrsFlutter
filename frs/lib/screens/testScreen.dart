import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Test',
      home: MyHome(),
    );
  }
}

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  @override
  Widget build(BuildContext context) {
    // DateTime _selectedDay = DateTime.now();
    // DateTime _focusedDay;
    List<DateTime?> _dates = [DateTime.utc(2025, 1, 1)];

    return Scaffold(
      appBar: AppBar(
        title: Text('Test'),
      ),
      body: SingleChildScrollView(
        //scrollDirection: Axis.horizontal,
        child: Column(
          children: [
            // CalendarDatePicker2WithActionButtons(
            //   config: CalendarDatePicker2WithActionButtonsConfig(
            //     firstDate: DateTime.utc(2024, 12, 26),
            //     lastDate: DateTime.utc(2124, 12, 31),
            //     firstDayOfWeek: 0,
            //     //calendarType: CalendarDatePicker2Type.range,
            //     calendarType: CalendarDatePicker2Type.single,
            //     selectedDayTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            //     selectedDayHighlightColor: Colors.purple[800],
            //     centerAlignModePicker: true,
            //     customModePickerIcon: SizedBox(),

            //     //cancelButtonTextStyle:

            //   ),
            //   //value: [],
            //   value: _dates,
            //   onValueChanged: (dates) {
            //     _dates = dates;
            //     debugPrint(_dates.first.toString());
            //   },

            // ),

            CalendarDatePicker2(
              config: CalendarDatePicker2Config(
                firstDate: DateTime.utc(2024, 12, 26),
                lastDate: DateTime.utc(2124, 12, 31),
              ),
              value: _dates,
              onValueChanged: (dates) {
                _dates = dates;
                debugPrint(_dates.first.toString());
              },
            ),

            //     Table(
            //       border: TableBorder.all(),
            //       columnWidths: const <int, TableColumnWidth>{
            //           0: FlexColumnWidth(),
            //           1: FlexColumnWidth(),
            //           2: FlexColumnWidth(),
            //           3: FlexColumnWidth(),
            //           4: FlexColumnWidth(),
            //       },
            //       defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            //       children: [
            // TableRow(
            //   children: <Widget>[
            //     Container(
            //       height: 32,
            //       color: Colors.green,
            //     ),
            //     TableCell(
            //       child: Container(
            //         height: 32,
            //         //width: 32,
            //         color: Colors.red,
            //       ),
            //     ),
            //     Container(
            //       height: 32,
            //       color: Colors.blue,
            //     ),
            //      Container(
            //       height: 32,
            //       color: Colors.blue,
            //     ),
            //      Container(
            //       height: 32,
            //       color: Colors.blue,
            //     ),
            //   ],
            // ),

            //       ]
            //     ),

            //     TreeView(
            //       nodes: [
            //             TreeNode(
            //               content: Row(
            //                 children: [
            //                   Text("Name"),
            //                   SizedBox(width: 80,),
            //                   Text("Account"),
            //                   SizedBox(width: 50,),
            //                   Text("D1"),
            //                   SizedBox(width: 50,),
            //                   Text("D2"),
            //                   SizedBox(width: 50,),
            //                   Text("D2"),
            //                   SizedBox(width: 50,),
            //                    Text("follow up"),
            //                    SizedBox(width: 50,),
            //                   Text("visit fee"),

            //                 ],
            //               )),
            //             TreeNode(
            //               content: Text("root2"),
            //               children: [
            //                 TreeNode(
            //                   content: Row(
            //                     children: [
            //                        Text("Name"),
            //                        SizedBox(width: 80,),
            //                   Text("Account"),
            //                   SizedBox(width: 50,),
            //                   Text("D1"),
            //                   SizedBox(width: 50,),
            //                   Text("D2"),
            //                   SizedBox(width: 50,),
            //                   Text("D2"),
            //                   SizedBox(width: 50,),
            //                    Text("follow up"),
            //                    SizedBox(width: 50,),
            //                   Text("visit fee"),
            //                     ]
            //                   )
            //                 ),
            //                 TreeNode(content: Text("child22")),
            //                 TreeNode(
            //                   content: Text("root23"),
            //                   children: [
            //                     TreeNode(content: Text("child231")),
            //                   ],
            //                 ),
            //               ],
            //             ),
            //           ]),
          ],
        ),
      ),
    );
  }
}
