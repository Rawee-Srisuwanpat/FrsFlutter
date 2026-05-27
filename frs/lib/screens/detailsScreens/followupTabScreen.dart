import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:frs/comm/alertHelper.dart';
import 'package:frs/comm/showDialogScal.dart';
import 'package:frs/controller/AccountDetailsController.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/controller/DialogController.dart';
import 'package:frs/events/followupEvent.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/models/DropDownListModel.dart';
import 'package:frs/models/FollowUpReqModel.dart';
import 'package:frs/models/FollowupMasterModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeModel.dart';
import 'package:frs/utils/listTaskProvider.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class Followuptabscreen extends StatefulWidget {
  const Followuptabscreen({super.key});

  @override
  State<Followuptabscreen> createState() => _FollowuptabscreenState();
}

class _FollowuptabscreenState extends State<Followuptabscreen> {
  final AccountDetails_Controller = Get.put(AccountDetailsController());

  final controller = Get.put(Contractcontroller());

  late Future<FollowupmasterModel> followup_Future;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController(text: '');
  double? space = 20.0;

  Position? _currentPosition;

  bool isShow_Promise_to_pay = false;
  bool isShow_action_date = false;
  bool isShow_next_action_date = false;

  List<DropdownListModel> dropdownList = [];

  List<DropdownListModel> dropdownListAll = [];

  List<DropdownListModel> dropdownListAll_result = [];

  List<Payloadresultcodemodel> resultCode_toShowPTP = [];

  final Dialog_Controller = Get.put(Dialogcontroller());

  final _RemaskController = TextEditingController(text: '');
  final _contactNumberController = TextEditingController(text: '');
  final _ptpAmountController = TextEditingController(text: '');

  String initialValueText = '';

  String action_code = 'Required';
  String result_code = 'Required';
  String mode_of_contact = 'Required';
  String place_of_contact = 'Required';
  String party_of_contact = 'Required';
  String delinquency_reason = 'Optional';
  String next_action_code = 'Optional';
  String next_action_date = 'Optional';
  //String PTP_AMT = 'Required';
  String PTP_date = 'Required';

  String action_code_val = '';
  String result_code_val = '';
  String mode_of_contact_val = '';
  String place_of_contact_val = '';
  String party_of_contact_val = '';
  String delinquency_reason_val = '';
  String next_action_code_val = '';
  String next_action_date_val = '';

  //String PTP_AMT_val = '';
  String PTP_date_val = '';

  String user_name = '';
  String emp_Code = '';
  String emp_fullName = '';

  bool IsShowButtonSave = false;

  @override
  void initState() {
    super.initState();
    var userName = GetUserName();

    userName.then((value) {
      user_name = value;
    });

    followup_Future = getDropDownListMaster(user_name);

    followup_Future.then((value) {
      debugPrint('value : $value');
      setState(() {
        IsShowButtonSave = !IsShowButtonSave;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
        floatingActionButton:
            Visibility(child: CreateButtonSave(), visible: IsShowButtonSave),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: SingleChildScrollView(
            child: FutureBuilder(
                future: followup_Future,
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
                })));
  }

  Future<String> GetUserName() async {
    ListTaskProvider listTaskProvider = context.read<ListTaskProvider>();
    String userName = await listTaskProvider.getUsername();

    emp_Code = await listTaskProvider.getEmpCode();

    emp_fullName = await listTaskProvider.getEmpFullName();

    debugPrint('userName : $userName');
    return userName;
  }

  // void showCarlendarDialog(BuildContext context, String title) async {
  //   List<DateTime?> _dates = [];
  //   var results = await showCalendarDatePicker2Dialog(
  //     context: context,
  //     config: CalendarDatePicker2WithActionButtonsConfig(cancelButton: null),
  //     dialogSize: const Size(325, 400),
  //     value: _dates,
  //     borderRadius: BorderRadius.circular(15),
  //   );
  // }

  void showActionCodeDialog(
      BuildContext context, String title, FollowupmasterModel posts) async {
    FocusScope.of(context).requestFocus(new FocusNode());
    CreateStateBeforeShowDialog(posts, title);
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, stfSetState) {
            return Dialog(
                backgroundColor: Colors.white,
                child: Container(
                  height: 400.0,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(
                            width: 20.0,
                          ),
                          Container(
                            child: Text(
                              title,
                              style: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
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
                        child: (title == 'Next Action Date') ||
                                (title == 'PTP Date')
                            ? CreateCarlendar(title)
                            : CreateListCode(posts, title, stfSetState),
                      ),
                      title == 'Next Action Date' || title == 'PTP Date'
                          ? TextButton(
                              onPressed: () {
                                if (title == 'Next Action Date') {
                                  next_action_date =
                                      next_action_code_val.isNotEmpty
                                          ? 'Required'
                                          : 'Optional';
                                  next_action_date_val = '';

                                  isShow_action_date =
                                      next_action_date == 'Required'
                                          ? true
                                          : false;
                                  isShow_next_action_date = false;
                                }

                                if (title == 'PTP Date') {
                                  PTP_date = 'Required';
                                  PTP_date_val = '';
                                }

                                setState(() {});
                                Navigator.pop(context);
                              },
                              child: const Text('Clear DATE'))
                          : Container(
                              color: Colors.white,
                              width: 0.0,
                            ),
                    ],
                  ),
                ));
          });
        });
  }

  Future<FollowupmasterModel> getDropDownListMaster(String userName) async {
    return await getDropDownListMasterDataService(context, userName);
  }

  Widget buildListContent(FollowupmasterModel posts) {
    resultCode_toShowPTP = posts.resultCode_toShowPTP;
    return Container(
      color: Colors.white,
      child: Form(
        key: _formKey,
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              SizedBox(width: space),
              const Text(
                '* ',
                style: TextStyle(color: Colors.red),
              ),
              const Text('Action'),
              const SizedBox(width: 115.0),
              Expanded(
                  child: TextButton(
                      style: ButtonStyle(
                        alignment: Alignment.centerLeft,
                        foregroundColor: WidgetStatePropertyAll(
                            action_code == 'Required'
                                ? Colors.grey
                                : Colors.black),
                      ),
                      onPressed: () {
                        showActionCodeDialog(context, 'Action Code', posts);
                        //showCarlendarDialog(context, 'Action Code');
                      },
                      child: Text(action_code))),
            ]),

            const Divider(),
            Row(children: [
              SizedBox(width: space),
              const Text(
                '* ',
                style: TextStyle(color: Colors.red),
              ),
              const Text('Result'),
              const SizedBox(width: 115.0),
              Expanded(
                child: TextButton(
                    style: ButtonStyle(
                      alignment: Alignment.centerLeft,
                      foregroundColor: WidgetStatePropertyAll(
                          result_code == 'Required'
                              ? Colors.grey
                              : Colors.black),
                    ),
                    onPressed: () {
                      showActionCodeDialog(context, 'Result Code', posts);
                    },
                    child: Text(result_code)),
              ),
            ]),

            Visibility(
              visible: isShow_Promise_to_pay,
              child: Row(children: [
                SizedBox(width: space),
                const Text(
                  '* ',
                  style: TextStyle(color: Colors.red),
                ),
                const Text(' PTP Amount'),
                const SizedBox(width: 85.0),
                Expanded(
                  child: TextFormField(
                    controller: _ptpAmountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Requied",
                      hintStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                          fontSize: 14.0),
                      fillColor: Colors.cyan,
                    ),
                  ),
                ),
              ]),
            ),

            Visibility(
              visible: isShow_Promise_to_pay,
              child: Row(children: [
                SizedBox(width: space),
                const Text(
                  '* ',
                  style: TextStyle(color: Colors.red),
                ),
                const Text(' PTP Date'),
                const SizedBox(width: 95.0),
                TextButton(
                    onPressed: () {
                      showActionCodeDialog(context, 'PTP Date', posts);
                    },
                    child: Text('$PTP_date')),
              ]),
            ),

            Divider(),
            Row(
              children: [
                SizedBox(width: space),
                const Text(
                  '* ',
                  style: TextStyle(color: Colors.red),
                ),
                const Text('Remarks'),
                const SizedBox(
                  width: 110.0,
                ),
                Expanded(
                  child: TextFormField(
                    autofocus: false,
                    controller: _RemaskController,
                    keyboardType: TextInputType.multiline,
                    minLines: 4,
                    maxLines: null,
                    decoration: const InputDecoration(
                      hintText: "Requied",
                      hintStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                          fontSize: 14.0),
                      //fillColor: Colors.cyan,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Contact Number'),
                    ]),
                const SizedBox(width: 70.0),
                Expanded(
                  child: TextFormField(
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(10),
                    ],
                    autofocus: false,
                    controller: _contactNumberController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: "Optional",
                      hintStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                          fontSize: 14.0),
                      fillColor: Colors.cyan,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                const Text(
                  '* ',
                  style: TextStyle(color: Colors.red),
                ),
                const Text('Mode of Contact'),
                const SizedBox(width: 50.0),
                Expanded(
                  child: TextButton(
                      style: ButtonStyle(
                        alignment: Alignment.centerLeft,
                        foregroundColor: WidgetStatePropertyAll(
                            mode_of_contact == 'Required'
                                ? Colors.grey
                                : Colors.black),
                      ),
                      onPressed: () {
                        showActionCodeDialog(context, 'Mode of Contact', posts);
                      },
                      child: Text(mode_of_contact)),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                const Text(
                  '* ',
                  style: TextStyle(color: Colors.red),
                ),
                const Text('Place of Contact'),
                const SizedBox(width: 50.0),
                Expanded(
                  child: TextButton(
                      style: ButtonStyle(
                        alignment: Alignment.centerLeft,
                        foregroundColor: WidgetStatePropertyAll(
                            place_of_contact == 'Required'
                                ? Colors.grey
                                : Colors.black),
                      ),
                      onPressed: () {
                        showActionCodeDialog(
                            context, 'Place of Contact', posts);
                      },
                      child: Text(place_of_contact)),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                const Text(
                  '* ',
                  style: TextStyle(color: Colors.red),
                ),
                const Text('Party of Contact'),
                const SizedBox(width: 50.0),
                Expanded(
                  child: TextButton(
                      style: ButtonStyle(
                        alignment: Alignment.centerLeft,
                        foregroundColor: WidgetStatePropertyAll(
                            party_of_contact == 'Required'
                                ? Colors.grey
                                : Colors.black),
                      ),
                      onPressed: () {
                        showActionCodeDialog(
                            context, 'Party of Contact', posts);
                      },
                      child: Text(party_of_contact)),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                const Text('Delinquency Reason'),
                const SizedBox(width: 35.0),
                Expanded(
                  child: TextButton(
                      style: ButtonStyle(
                        alignment: Alignment.centerLeft,
                        foregroundColor: WidgetStatePropertyAll(
                            delinquency_reason == 'Optional'
                                ? Colors.grey
                                : Colors.black),
                      ),
                      onPressed: () {
                        showActionCodeDialog(
                            context, 'Delinquency Reason', posts);
                      },
                      child: Text(delinquency_reason)),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                Visibility(
                  visible: isShow_next_action_date,
                  child: const Text(
                    '* ',
                    style: TextStyle(color: Colors.red),
                  ),
                ),

                const Text('Next Action'),
                //const SizedBox(width: 90.0),
                SizedBox(width: isShow_next_action_date ? 85.0 : 90.0),
                Expanded(
                  child: TextButton(
                      style: ButtonStyle(
                        alignment: Alignment.centerLeft,
                        foregroundColor: WidgetStatePropertyAll(
                            next_action_code == 'Optional' ||
                                    next_action_code == 'Required'
                                ? Colors.grey
                                : Colors.black),
                      ),
                      onPressed: () {
                        showActionCodeDialog(context, 'Next Action', posts);
                      },
                      child: Text(next_action_code)),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                SizedBox(width: space),
                Visibility(
                  visible: isShow_action_date,
                  child: const Text(
                    '* ',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                const Text('Next Action Date'),
                SizedBox(width: isShow_action_date ? 50.0 : 55.0),
                TextButton(
                    style: ButtonStyle(
                      alignment: Alignment.centerLeft,
                      foregroundColor: WidgetStatePropertyAll(
                          next_action_date == 'Optional' ||
                                  next_action_date == 'Required'
                              ? Colors.grey
                              : Colors.black),
                    ),
                    onPressed: () {
                      showActionCodeDialog(context, 'Next Action Date', posts);
                    },
                    child: Text('$next_action_date')),
              ],
            ),
            const Divider(),
            Text('     '),
            Text('     '),
            // const SizedBox(
            //   height: 20.0,
            // ),

            // Container(
            //   color: Colors.blue,
            //   width: double.infinity,
            //   child: TextButton(
            //       onPressed: () {
            //         saveData();
            //       },
            //       child: const Text(
            //         'Save',
            //         style: TextStyle(color: Colors.white),
            //       )),
            // ),
            //  const SizedBox(
            //   height: 10.0,
            // ),
            //  Container(
            //   color: Colors.grey,
            //   width: double.infinity,
            //   child: TextButton(
            //       onPressed: () {
            //         saveDraftData();
            //       },
            //       child: const Text(
            //         'Save Draft',
            //         style: TextStyle(color: Colors.white),
            //       )),
            // ),
          ],
        ),
      ),
    );
  }

  Widget CreateCarlendar(String title) {
    //List<DateTime?> _dates = [  DateTime.utc(2025, 1, 10)  ];
    List<DateTime?> _dates = [];

    if (title == 'Next Action Date') {
      if (next_action_date_val != '') {
        final splitVal = next_action_date_val.split('/');
        _dates.add(DateTime.utc(int.parse(splitVal[2]), int.parse(splitVal[1]),
            int.parse(splitVal[0])));
      }
    }

    if (title == 'PTP Date') {
      if (PTP_date_val != '') {
        final splitVal = PTP_date_val.split('/');
        _dates.add(DateTime.utc(int.parse(splitVal[2]), int.parse(splitVal[1]),
            int.parse(splitVal[0])));
      }
    }
    return Container(
      width: 325.0,
      height: 300.0,
      child: Scaffold(
        body: CalendarDatePicker2(
          config: CalendarDatePicker2Config(
            firstDate: DateTime.now().toUtc(), //DateTime.utc(2024, 12, 26),
            lastDate: DateTime.utc(2124, 12, 31),
            centerAlignModePicker: false,
            customModePickerIcon: SizedBox(),
          ),
          value: _dates,
          onValueChanged: (dates) {
            _dates = dates;
            debugPrint(_dates.first.toString());

            DateTime d = _dates.first ?? DateTime.now();
            String month = (d.month.toString().length == 1)
                ? "0${d.month}"
                : d.month.toString();
            String day =
                (d.day.toString().length == 1) ? "0${d.day}" : d.day.toString();
            String dateStr = '$day/$month/${d.year}';

            if (title == 'Next Action Date') {
              next_action_date = dateStr;
              next_action_date_val = dateStr;

              if (next_action_date.isNotEmpty) {
                isShow_next_action_date = true;
              }
            }

            if (title == 'PTP Date') {
              PTP_date = dateStr;
              PTP_date_val = dateStr;
            }
            Navigator.pop(context);

            setState(() {});
          },
        ),
      ),
    );
  }

  Widget CreateListCode(FollowupmasterModel posts, String title, stfSetState) {
    //_controller.text = initialValueText;

    return Container(
      // width: double.infinity,
      height: 300.0,
      //height: double.infinity,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerLeft,
                child: const Text('Select'),
                color: Colors.white,
              ),
              TextFormField(
                //initialValue: initialValueText,
                controller: _controller,
                decoration: InputDecoration(
                  //   floatingLabelBehavior: FloatingLabelBehavior.always,
                  enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(
                      color: Colors.blue,
                    ),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(20),
                    ),
                    borderSide: BorderSide(
                      color: Color(0xff2d6af5),
                      width: 1,
                    ),
                  ),
                  isDense: true,
                  suffixIcon: IconButton(
                      onPressed: () {
                        _controller.clear();
                        clearDisplaySelected(title);
                        setState(() {});
                        stfSetState(() {
                          dropdownList = dropdownListAll;
                        });
                      },
                      icon: const Icon(Icons.backspace)),
                  fillColor: Colors.white,
                  filled: true,
                ),
                onChanged: (value) {
                  debugPrint('value : $value');
                  dropdownList = dropdownListAll;
                  var dropdownListFilter = dropdownList
                      .where((element) => element.display!
                          .toLowerCase()
                          .contains(value.toLowerCase()))
                      .toList();

                  debugPrint('dropdownList : ${dropdownListFilter.length}');

                  stfSetState(() {
                    dropdownList = dropdownListFilter;
                  });
                },
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: dropdownList.length,
                itemBuilder: (context, index) {
                  final item = dropdownList[index];
                  return ListTile(
                    tileColor: Colors.white,
                    title: Text('${item.display}'),
                    onTap: () {
                      setDisplaySelected(item, title);
                      Navigator.pop(context);
                      setState(() {});
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void setDisplaySelected(DropdownListModel item, String title) {
    if (title == 'Action Code') {
      action_code = item.display ?? '';
      action_code_val = item.code ?? '';
    } else if (title == 'Result Code') {
      result_code = item.display ?? '';
      result_code_val = item.code ?? '';

      bool isExists = resultCode_toShowPTP
          .where((z) => z.result_code == result_code_val)
          .isNotEmpty;

      if (isExists) {
        final posts = AccountDetails_Controller.posts;
        this.isShow_Promise_to_pay = true;
        if (_ptpAmountController.text == '') {
          //this.PTP_AMT = posts.ODAMT ?? '0.0';
          //this.PTP_AMT_val = posts.ODAMT ?? '0.0';

          _ptpAmountController.text = posts.ODAMT ?? '0.0';
        }
      } else {
        this.isShow_Promise_to_pay = false;
      }
    } else if (title == 'Mode of Contact') {
      mode_of_contact = item.display ?? '';
      mode_of_contact_val = item.code ?? '';
    } else if (title == 'Place of Contact') {
      place_of_contact = item.display ?? '';
      place_of_contact_val = item.code ?? '';
    } else if (title == 'Party of Contact') {
      party_of_contact = item.display ?? '';
      party_of_contact_val = item.code ?? '';
    } else if (title == 'Delinquency Reason') {
      delinquency_reason = item.display ?? '';
      delinquency_reason_val = item.code ?? '';
    } else if (title == 'Next Action') {
      next_action_code = item.display ?? '';
      next_action_code_val = item.code ?? '';

      if (next_action_date_val.isEmpty) {
        next_action_date =
            next_action_code_val.isNotEmpty ? 'Required' : 'Optional';
      }

      isShow_action_date = next_action_code_val.isNotEmpty ? true : false;
    }
  }

  void clearDisplaySelected(String title) {
    if (title == 'Action Code') {
      action_code = 'Required';
      action_code_val = '';
    } else if (title == 'Result Code') {
      result_code = 'Required';
      result_code_val = '';
    } else if (title == 'Mode of Contact') {
      mode_of_contact = 'Required';
      mode_of_contact_val = '';
    } else if (title == 'Place of Contact') {
      place_of_contact = 'Required';
      place_of_contact_val = '';
    } else if (title == 'Party of Contact') {
      party_of_contact = 'Required';
      party_of_contact_val = '';
    } else if (title == 'Delinquency Reason') {
      delinquency_reason = 'Optional';
      delinquency_reason_val = '';
    } else if (title == 'Next Action') {
      next_action_code = 'Optional';
      next_action_code_val = '';

      isShow_action_date = next_action_date_val.isNotEmpty ? true : false;
      if (next_action_date_val.isEmpty) {
        next_action_date =
            next_action_code_val.isNotEmpty ? 'Required' : 'Optional';
      }

      isShow_next_action_date = next_action_code == 'Required' ? true : false;
    }
  }

  void CreateStateBeforeShowDialog(FollowupmasterModel posts, String title) {
    dropdownList = [];
    dropdownListAll = [];
    initialValueText = '';

    switch (title) {
      case 'Action Code':
        initialValueText = action_code_val == '' ? '' : action_code;
        if (result_code_val == '') {
          for (int i = 0; i < posts.action_code.length; i++) {
            DropdownListModel a = DropdownListModel(
                code: posts.action_code[i].action_code,
                name: posts.action_code[i].action_name,
                display:
                    '${posts.action_code[i].action_code} | ${posts.action_code[i].action_name}');
            dropdownList.add(a);
          }
        } else {
          List<DropdownListModel> tmp2 = [];

          final tmp3 = posts.result_code_detail.where((e) =>
              e.result_code == result_code_val &&
              e.r_system_code == '18CBE0CC-368E-4A76-96BB-39386542AA55');

          for (int i = 0; i < posts.action_code.length; i++) {
            DropdownListModel a = DropdownListModel(
                code: posts.action_code[i].action_code,
                name: posts.action_code[i].action_name,
                display:
                    '${posts.action_code[i].action_code} | ${posts.action_code[i].action_name}');

            if (tmp3
                .where((z) => posts.action_code[i].action_code == z.action_code)
                .isNotEmpty) tmp2.add(a);
          }
          dropdownList = tmp2;
        }
        break;
      case 'Result Code':
        initialValueText = result_code_val == '' ? '' : result_code;
        if (action_code_val == '') {
          for (int i = 0; i < posts.result_code.length; i++) {
            DropdownListModel a = DropdownListModel(
                code: posts.result_code[i].result_code,
                name: posts.result_code[i].result_name,
                display:
                    '${posts.result_code[i].result_code} | ${posts.result_code[i].result_name}');

            dropdownList.add(a);
          }
        } else {
          debugPrint('action_code_val : ${action_code_val}');
          debugPrint('action_code_detail : ${posts.action_code_detail.length}');

          // for(int i = 0 ; i < posts.action_code_detail.length; i++){

          //   if (posts.action_code_detail[i].action_code == 'VS')
          //   debugPrint('action_code_detail $i: ${posts.action_code_detail[i].action_code}');
          // }

          List<DropdownListModel> tmp2 = [];
          final tmp3 = posts.action_code_detail.where((e) =>
              e.action_code == action_code_val &&
              e.a_system_code == '18CBE0CC-368E-4A76-96BB-39386542AA55');

          // final tmp3 = posts.action_code_detail.where((e) {
          //     return e.action_code?.toLowerCase() == "inc";
          //   });
          //&& (e.a_system_code == '18CBE0CC-368E-4A76-96BB-39386542AA55'));

          debugPrint('tmp3 : ${tmp3.length}');
          //debugPrint('result_code  : ${posts.result_code.length}');

          for (int i = 0; i < posts.result_code.length; i++) {
            DropdownListModel a = DropdownListModel(
                code: posts.result_code[i]!.result_code,
                name: posts.result_code[i]!.result_name,
                display:
                    '${posts.result_code[i]!.result_code} | ${posts.result_code[i]!.result_name}');

            if (tmp3
                .where((z) =>
                    posts.result_code[i]!.result_code!.toLowerCase() ==
                    z.result_code!.toLowerCase())
                .isNotEmpty) tmp2.add(a);
          }

          debugPrint('tmp2 : ${tmp2.length}');
          dropdownList = tmp2;
        }

        //dropdownListAll_result = dropdownList;
        break;
    }

    if (title == 'Mode of Contact') {
      initialValueText = mode_of_contact_val == '' ? '' : mode_of_contact;
      for (int i = 0; i < posts.mode_of_contact.length; i++) {
        DropdownListModel a = DropdownListModel(
            code: posts.mode_of_contact[i].code,
            name: posts.mode_of_contact[i].value,
            display:
                '${posts.mode_of_contact[i].code} | ${posts.mode_of_contact[i].value}');
        dropdownList.add(a);
      }
    } else if (title == 'Place of Contact') {
      initialValueText = place_of_contact_val == '' ? '' : place_of_contact;
      for (int i = 0; i < posts.place_of_contact.length; i++) {
        DropdownListModel a = DropdownListModel(
            code: posts.place_of_contact[i].code,
            name: posts.place_of_contact[i].value,
            display:
                '${posts.place_of_contact[i].code} | ${posts.place_of_contact[i].value}');
        dropdownList.add(a);
      }
    } else if (title == 'Party of Contact') {
      initialValueText = party_of_contact_val == '' ? '' : party_of_contact;
      for (int i = 0; i < posts.party_of_contact.length; i++) {
        DropdownListModel a = DropdownListModel(
            code: posts.party_of_contact[i].code,
            name: posts.party_of_contact[i].value,
            display:
                '${posts.party_of_contact[i].code} | ${posts.party_of_contact[i].value}');
        dropdownList.add(a);
      }
    } else if (title == 'Delinquency Reason') {
      initialValueText = delinquency_reason_val == '' ? '' : delinquency_reason;
      for (int i = 0; i < posts.delinquency_reason.length; i++) {
        DropdownListModel a = DropdownListModel(
            code: posts.delinquency_reason[i].code,
            name: posts.delinquency_reason[i].value,
            display:
                '${posts.delinquency_reason[i].code} | ${posts.delinquency_reason[i].value}');
        dropdownList.add(a);
      }
    } else if (title == 'Next Action') {
      initialValueText = next_action_code_val == '' ? '' : next_action_code;
      for (int i = 0; i < posts.action_code.length; i++) {
        DropdownListModel a = DropdownListModel(
            code: posts.action_code[i].action_code,
            name: posts.action_code[i].action_name,
            display:
                '${posts.action_code[i].action_code} | ${posts.action_code[i].action_name}');
        dropdownList.add(a);
      }
    }

    //debugPrint('initialValueText : ${initialValueText}');
    _controller.text = initialValueText;

    dropdownListAll = dropdownList;
    debugPrint('dropdownList : ${dropdownList.length}');
  }

  Future<void> saveData() async {
    //  openConfirmScal(context, 'เลือกทำรายที่ Draft', 'กด OK ยืนยันทำรายการ กด Cancel ยังไม่ทำรายการ',user_name);
    //  return;

    final posts = AccountDetails_Controller.posts;
    if (action_code_val == '' || action_code == 'Required') {
      openDialogScal(context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Action Code');
      return;
    }

    if (result_code_val == '' || result_code == 'Required') {
      openDialogScal(context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Result Code');
      return;
    }

    if (_RemaskController.text == '') {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณากรอกข้อมูล Remarks');
      return;
    }
    if (_RemaskController.text.length > 1000) {
      openDialogScal(context, 'ไม่สามารถทำรายการได้',
          'กรุณากรอกหมายเหตุไม่เกิน 1000 ตัวอักษร');
      return;
    }

    bool isExists = resultCode_toShowPTP.where((z) {
      return z.result_code == result_code_val;
    }).isNotEmpty;

    if (isExists) {
      if (PTP_date == 'Required') {
        openDialogScal(context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก PTP Date');
        return;
      }

      if (_ptpAmountController.text == '') {
        openDialogScal(
            context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก PTP Amount');
        return;
      }

      //debugPrint('here : ${_ptpAmountController.text.replaceAll(',', '')}');

      String ptp_amt = _ptpAmountController.text.replaceAll(',', '');
      String ODAMT_val =
          posts.ODAMT == null ? '0.0' : posts.ODAMT!.replaceAll(',', '');

      if (double.parse(ptp_amt) < double.parse(ODAMT_val)) {
        openDialogScal(context, 'ไม่สามารถทำรายการได้',
            'เนื่องจากกรอกยอดค้างชำระน้อยกว่า ${posts.ODAMT} บาท ที่กำหนด');
        return;
      }
    }

    if (next_action_code == 'Required') {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'โปรดใส่ข้อมูล Next Action');
      return;
    }

    if (next_action_date == 'Required') {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'โปรดใส่ข้อมูล Next Action Date');
      return;
    }

    if ((mode_of_contact_val == '') || (mode_of_contact_val == '6')) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Mode Of Contact');
      return;
    }

    if ((place_of_contact_val == '') || (place_of_contact_val == '7')) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Place Of Contact');
      return;
    }

    if ((party_of_contact_val == '') || (party_of_contact_val == '8')) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Party Contacted');
      return;
    }

    await getLocationAgain();

    if (_currentPosition == null) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณา Turn on Location Service');
      return;
    }

    //debugPrint('before save : ${user_name}');

    //debugPrint('before save : ${_currentPosition!.latitude}');

    Followupreqmodel req = Followupreqmodel(
      contract_no: controller.contract_no.value,
      Action: action_code_val,
      Result: result_code_val,
      NextAction: next_action_code_val,
      NextActionDate:
          next_action_date_val.isEmpty ? 'Optional' : next_action_date_val,
      DelinquencyReason: delinquency_reason_val,
      Remarks: _RemaskController.text,
      ModeOfContact: mode_of_contact_val,
      PlaceOfContact: place_of_contact_val,
      PartyContacted: party_of_contact_val,
      ContactNumber: _contactNumberController.text,
      Geo: '${_currentPosition!.latitude},${_currentPosition!.longitude}',
      SubDistrict: '',
      District: '',
      Province: '',
      ZipCode: '',
      Create_By: user_name,
      PTP_DT:
          isExists ? ConvertDateFormat(PTP_date_val) : '1900-01-01 00:00:00',
      PTP_AMT: '0.0',
      OS_AMT: posts.OSAMT,
      OD_AMT: posts.ODAMT,
    );
    debugPrint('req : $req');

    await getLocation(context, 'CLICKED SAVE FOLLOW UP').then((res) {});

    await saveFollowupDataService(context, user_name, req, resultCode_toShowPTP,
            emp_Code, emp_fullName, action_code, result_code)
        .then((response) {
      EasyLoading.dismiss();
    }).catchError((error) {
      alertDialog(context, error.toString());
    });

    await processDraft(context, user_name);
  }

  Future<void> saveDraftData() async {
    final posts = AccountDetails_Controller.posts;
    if (action_code_val == '' || action_code == 'Required') {
      openDialogScal(context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Action Code');
      return;
    }

    if (result_code_val == '' || result_code == 'Required') {
      openDialogScal(context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Result Code');
      return;
    }

    if (_RemaskController.text == '') {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณากรอกข้อมูล Remarks');
      return;
    }
    if (_RemaskController.text.length > 1000) {
      openDialogScal(context, 'ไม่สามารถทำรายการได้',
          'กรุณากรอกหมายเหตุไม่เกิน 1000 ตัวอักษร');
      return;
    }

    bool isExists = resultCode_toShowPTP.where((z) {
      return z.result_code == result_code_val;
    }).isNotEmpty;

    if (isExists) {
      if (PTP_date == 'Required') {
        openDialogScal(context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก PTP Date');
        return;
      }

      if (_ptpAmountController.text == '') {
        openDialogScal(
            context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก PTP Amount');
        return;
      }

      //debugPrint('here : ${_ptpAmountController.text.replaceAll(',', '')}');

      String ptp_amt = _ptpAmountController.text.replaceAll(',', '');
      String ODAMT_val =
          posts.ODAMT == null ? '0.0' : posts.ODAMT!.replaceAll(',', '');

      if (double.parse(ptp_amt) < double.parse(ODAMT_val)) {
        openDialogScal(context, 'ไม่สามารถทำรายการได้',
            'เนื่องจากกรอกยอดค้างชำระน้อยกว่า ${posts.ODAMT} บาท ที่กำหนด');
        return;
      }
    }

    if (next_action_code == 'Required') {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'โปรดใส่ข้อมูล Next Action');
      return;
    }

    if (next_action_date == 'Required') {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'โปรดใส่ข้อมูล Next Action Date');
      return;
    }

    if ((mode_of_contact_val == '') || (mode_of_contact_val == '6')) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Mode Of Contact');
      return;
    }

    if ((place_of_contact_val == '') || (place_of_contact_val == '7')) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Place Of Contact');
      return;
    }

    if ((party_of_contact_val == '') || (party_of_contact_val == '8')) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณาเลือก Party Contacted');
      return;
    }

    await getLocationAgain();

    if (_currentPosition == null) {
      openDialogScal(
          context, 'ไม่สามารถทำรายการได้', 'กรุณา Turn on Location Service');
      return;
    }

    //debugPrint('before save : ${user_name}');

    //debugPrint('before save : ${_currentPosition!.latitude}');

    Followupreqmodel req = Followupreqmodel(
        contract_no: controller.contract_no.value,
        Action: action_code_val,
        Result: result_code_val,
        NextAction: next_action_code_val,
        NextActionDate:
            next_action_date_val.isEmpty ? 'Optional' : next_action_date_val,
        DelinquencyReason: delinquency_reason_val,
        Remarks: _RemaskController.text,
        ModeOfContact: mode_of_contact_val,
        PlaceOfContact: place_of_contact_val,
        PartyContacted: party_of_contact_val,
        ContactNumber: _contactNumberController.text,
        Geo: '${_currentPosition!.latitude},${_currentPosition!.longitude}',
        SubDistrict: '',
        District: '',
        Province: '',
        ZipCode: '',
        Create_By: user_name,
        PTP_DT:
            isExists ? ConvertDateFormat(PTP_date_val) : '1900-01-01 00:00:00',
        PTP_AMT: '0.0',
        OS_AMT: posts.OSAMT,
        OD_AMT: posts.ODAMT);
    debugPrint('req : $req');

    await getLocation(context, 'CLICKED SAVE DRAFT FOLLOW UP').then((res) {});
    await saveDraftFollowupDataService(
            context,
            user_name,
            req,
            resultCode_toShowPTP,
            emp_Code,
            emp_fullName,
            action_code,
            result_code)
        .then((response) {
      EasyLoading.dismiss();
    }).catchError((error) {
      alertDialog(context, error.toString());
    });
  }

  Future<void> getLocationAgain() async {
    _currentPosition = await Geolocator.getCurrentPosition();
  }

  Future<void> getLocation(BuildContext context, String remasks) async {
    //Position _currentPosition = await Geolocator.getCurrentPosition();
    //debugPrint('_currentPosition : ${_currentPosition.latitude}');

    int status = await storeLocationService(
        context,
        _currentPosition!.latitude.toString(),
        _currentPosition!.longitude.toString(),
        remasks);
  }

  ConvertDateFormat(String? date) {
    String res = DateTime.now().toString();
    if (date != null && date.length == 10) {
      final contact_date = date.split('/');
      res =
          '${contact_date[2].toString()}-${contact_date[1].toString()}-${contact_date[0].toString()} 00:00:00';
    }
    return res;
  }

  onClickSaveButton() async {
    try {
      EasyLoading.instance.userInteractions = false;
      EasyLoading.instance.maskType = EasyLoadingMaskType.black;

      EasyLoading.show(status: 'Processing...');
      String IsConnected = await checkInternet(context);

      if (IsConnected == 'connected') {
        //await Future.delayed(const Duration(seconds: 8));
        saveData();
      } else {
        //throw ("Please Connect Internet");
        openDialogScal(
            context, 'ไม่สามารถทำรายการได้', 'Please Connect Internet');
        return;
        saveDraftData();
      }
    } catch (e) {
      debugPrint('e : ${e.toString()}');
    } finally {
      EasyLoading.instance.userInteractions = true;
      EasyLoading.dismiss();
    }
  }

  CreateButtonSave() {
    //debugPrint('double.infinity : ${double.infinity}');
    return Container(
      color: Colors.blue,
      //width: double.infinity,
      width: double.infinity,
      child: TextButton(
          onPressed: () {
            //debugPrint('click save');
            //saveData();
            onClickSaveButton();
          },
          child: const Text(
            'Save',
            style: TextStyle(color: Colors.white),
          )),
    );
  }
}

// PayloadactioncodeModel a =
//     PayloadactioncodeModel(action_code: 'AA', action_name: 'AAAA');
// for(int i =0 ; i< 20; i++)
//   action_code_list.add(a);
