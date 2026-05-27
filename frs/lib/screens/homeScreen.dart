import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:frs/comm/appBarHome.dart';
import 'package:frs/comm/taskList.dart';
import 'package:frs/constants/style.dart';
import 'package:frs/controller/ContractController.dart';
import 'package:frs/controller/FilterController.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/events/taskListEvent.dart';
import 'package:frs/models/ListTaskModel.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:toast/toast.dart';

import '../utils/userProvider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _search = TextEditingController();

  final filter_controller = Get.put(FilterController());
  late Future<List<ListTaskModel>> searchCollectionFuture;

  int? selectedIndex1 = 0;

  double _kItemExtent = 32.0;
  final List<String> _fruitNames = <String>[
    'Area',
    'ML Type',
    'ML Group Customer',
    'ML Group Name',
    'ML Score',
    'DWH Rule3',
    'DWH Rule4',
    'DWH Rule5',
    'DWH Rule6',
    'DWH Rule7',
    'DWH Rule8',
    'DWH Rule9',
    'DWH Rule10',
  ];

  int _selectedFruit = 0;

  @override
  void initState() {
    super.initState();
    searchCollectionFuture = searchCollection('', '');
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    ToastContext().init(context);
    final userProvider = Provider.of<UserProvider>(context, listen: true);

    //UserProvider userProvider = context.read<UserProvider>();

    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: appBarHome(
        username: userProvider.username,
        //username: username,
        page: 'HomeScreen',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                border: Border.all(
                  color: Colors.blue, // สีของขอบ
                  width: 0, // ความหนาของขอบ
                ),
              ),
              padding: EdgeInsets.zero, // กำหนดชัดเจนว่าไม่มี padding
              margin: EdgeInsets.zero, // และไม่มี margin
              //color: Colors.blue,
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
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: width * 0.1, vertical: 35.0),
                          child: TextFormField(
                            controller: _search,
                            decoration: InputDecoration(
                              floatingLabelBehavior:
                                  FloatingLabelBehavior.always,
                              enabledBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)),
                                borderSide: BorderSide(
                                  color: Color(0xff2e37a4),
                                ),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                                borderSide: BorderSide(
                                  color: Color(0xff2d6af5),
                                  width: 3,
                                ),
                              ),
                              //prefixIcon: const Icon(Icons.search_outlined),
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.search_outlined),
                                onPressed: () async {
                                  setState(() {
                                    searchCollectionFuture =
                                        searchCollection('', _search.text);
                                    FocusScope.of(context).unfocus();
                                  });
                                  // await getLocation(context, 'CLICKED SEARCH')
                                  //     .then((res) {});
                                },
                              ),
                              hintText: "Search Your Text ...",
                              fillColor: Colors.white,
                              filled: true,
                            ),
                            onFieldSubmitted: (value) async {
                              debugPrint('Form field submitted: $value');

                              setState(() {
                                searchCollectionFuture =
                                    searchCollection('', value);
                                FocusScope.of(context).unfocus();
                              });

                              // await getLocation(context, 'CLICKED SEARCH')
                              //     .then((res) {});
                            },
                          ),
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsetsDirectional.fromSTEB(5, 0, 5, 0),
                      //   child: IconButton(
                      //       onPressed: () {
                      //         _showDialog(
                      //           CupertinoPicker(
                      //             magnification: 1.22,
                      //             squeeze: 1.2,
                      //             useMagnifier: true,
                      //             itemExtent: _kItemExtent,
                      //             // This sets the initial item.
                      //             scrollController: FixedExtentScrollController(
                      //               initialItem: _selectedFruit,
                      //             ),
                      //             // This is called when selected item is changed.
                      //             onSelectedItemChanged: (int selectedItem) {
                      //               setState(() {
                      //                 _selectedFruit = selectedItem;
                      //               });
                      //             },
                      //             children: List<Widget>.generate(_fruitNames.length,
                      //                 (int index) {
                      //               return Center(child: Text(_fruitNames[index]));
                      //             }),
                      //           ),
                      //         );
                      //       },
                      //       icon: const Icon(
                      //         Icons.filter_list,
                      //         color: Colors.blue,
                      //         size: 24,
                      //       )),
                      // )
                    ],
                  ),
                ],
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: MediaQuery.of(context).size.width,
                minHeight: MediaQuery.of(context).size.height * 0.67,
                //minHeight: MediaQuery.of(context).size.height * 0.65,
              ),
              child: Container(
                color: Colors.white,
                child: Center(
                  child: FutureBuilder<List<ListTaskModel>>(
                      future: searchCollectionFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          // until data is fetched, show loader
                          return const CircularProgressIndicator();
                        } else if (snapshot.hasData) {
                          final posts = snapshot.data!;

                          //storePostsToDB(posts);

                          return buildPosts(posts);
                        } else {
                          //final posts =  getPostsFromDb();
                          return const Text("No data available");
                        }
                      }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  showMyButtonSheet() {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: MediaQuery.of(context).size.width, //double.infinity,
                height: 250,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Filter',
                      style: TextStyle(fontSize: 30),
                    ),
                    const Divider(
                      thickness: 2,
                      color: Colors.black,
                    ),
                    Row(
                      children: [
                        //  ElevatedButton(
                        //   style: ElevatedButton.styleFrom(
                        //     //backgroundColor: is_all ? Colors.blue : Colors.red ,
                        //     backgroundColor: filter_controller.isSelectedAll.value ? Colors.blue : Colors.white ,
                        //   ),
                        //   child:  const Text('All'),
                        //   onPressed: () {
                        //     filter_controller.setSelectedAll(!filter_controller.isSelectedAll.value);
                        //     //Navigator.pop(context)
                        //     setState(()   {
                        //       //is_all = !is_all ;
                        //   });
                        //   },
                        // ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          child: const Text('Contract No'),
                          style: ElevatedButton.styleFrom(
                            //backgroundColor: is_all ? Colors.blue : Colors.red ,
                            backgroundColor:
                                filter_controller.isSelectedContractNo.value
                                    ? Colors.blue
                                    : Colors.white,
                          ),
                          onPressed: () {
                            filter_controller.setSelectedContractNo(
                                !filter_controller.isSelectedContractNo.value);
                            setState(() => {});
                          },
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          child: const Text('Name'),
                          style: ElevatedButton.styleFrom(
                            //backgroundColor: is_all ? Colors.blue : Colors.red ,
                            backgroundColor:
                                filter_controller.isSelectedName.value
                                    ? Colors.blue
                                    : Colors.white,
                          ),
                          onPressed: () {
                            filter_controller.setSelectedName(
                                !filter_controller.isSelectedName.value);
                            setState(() => {});
                          },
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          child: const Text('Address'),
                          style: ElevatedButton.styleFrom(
                            //backgroundColor: is_all ? Colors.blue : Colors.red ,
                            backgroundColor:
                                filter_controller.isSelectedAddress.value
                                    ? Colors.blue
                                    : Colors.white,
                          ),
                          onPressed: () {
                            filter_controller.setSelectedAddress(
                                !filter_controller.isSelectedAddress.value);
                            setState(() => {});
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        });
  }

  getCollection() async {
    UserProvider userProvider = context.read<UserProvider>();
    var username = await userProvider.getUsername();
    await getCollectionsNewService(context, username);
  }

  Future<List<ListTaskModel>> searchCollection(
      String userName, String searchText) async {
    if (searchText.isEmpty) {
      return await getCollectionsNewService(context, '');
    } else {
      return await searchCollectionsNewService(context, '', searchText);
    }
  }

  Widget buildPosts(List<ListTaskModel> posts) {
    final controller = Get.put(Contractcontroller());
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: posts.length,
      itemBuilder: (BuildContext context, int index) {
        final post = posts[index];
        // return ListTaskWidget(post);
        return GestureDetector(
          onTap: () async {
            String contract_no = post.applicationid ?? '';
            String contract_name = post.NM ?? '';

            controller.setContract(contract_no, contract_name);

            Navigator.pushNamed(context, '/account_detais');

            await getLocation(context, 'CLICKED LIST DETAIL $contract_no')
                .then((res) {});
          },
          child: ListTaskWidget(post),
        );
      },
    );
  }

  void storePostsToDB(List<ListTaskModel> posts) async {
    String isConnected = await checkInternet(context);
    if (isConnected == 'connected') {
      //EasyLoading.show(status: 'Start Loading to DB...');
      //await EasyLoading.dismiss();

      if (posts.isNotEmpty) {
        await deletePostsToDbService();
        await deleteAccountDetailToDbService();
      }

      UserProvider userProvider = context.read<UserProvider>();
      var username = await userProvider.getUsername();

      for (int i = 0; i < posts.length; i++) {
        if (posts.isNotEmpty) {
          await storePostsToDbService(posts[i]);

          String contract_no = posts[i].applicationid ?? '';
          String? result = await getAccountDetailDataServiceForStoreinDB(
              context, username, contract_no);

          debugPrint('result : $result');

          if (result == 'not found')
            await EasyLoading.show(
                status:
                    'Loading $i of ${posts.length} to DB Step $contract_no...');
        }
      }
      await EasyLoading.dismiss();
    }
  }

  Future<List<ListTaskModel>> getPostsFromDb() async {
    List<ListTaskModel> result = await getPostsFromDbService();

    return result;
  }

  void _showDialog(Widget child) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 316,
        padding: const EdgeInsets.only(top: 6.0),
        // The Bottom margin is provided to align the popup above the system navigation bar.
        // margin: EdgeInsets.only(
        //   bottom: MediaQuery.of(context).viewInsets.bottom,
        // ),
        // Provide a background color for the popup.
        color: CupertinoColors.systemBackground.resolveFrom(context),
        // Use a SafeArea widget to avoid system overlaps.
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              const Expanded(
                  child: Column(
                children: [
                  Text(
                    'Filter',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w400,
                      fontSize: 30.0,
                    ),
                  ),
                  // CircleAvatar(
                  //   radius : 20 ,
                  //   child: Text('M' , style: TextStyle( color: Colors.white),),
                  //   backgroundColor: Colors.lightGreenAccent,
                  // ),
                  Divider(
                    thickness: 2,
                    color: Colors.grey,
                  )
                ],
              )),
              Expanded(child: child),
              Expanded(
                  child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        showMlScore(context);
                      },
                      child: const Text('Next'))),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> showMlScore(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: Colors.white,
            title: const Center(
              child: Text(
                'ML Score',
                style: TextStyle(
                  color: Colors.blue,
                ),
              ),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.check_circle_outline,
                    ),
                    title: const Text('12.50'),
                    shape: const Border(bottom: BorderSide(color: Colors.grey)),
                    onTap: () {
                      debugPrint('Ok');
                    },
                  ),
                  const ListTile(
                    leading: Icon(
                      Icons.check_circle,
                    ),
                    title: Text('45.00'),
                    shape: Border(bottom: BorderSide(color: Colors.grey)),
                  ),
                  const ListTile(
                    leading: Text('test'),
                    title: Text('45.00'),
                    shape: Border(bottom: BorderSide(color: Colors.grey)),
                  )
                ],
              ),
            ),
            actions: [
              Center(
                child: TextButton(
                    style: const ButtonStyle(
                      backgroundColor:
                          WidgetStatePropertyAll<Color>(Colors.blue),
                    ),
                    child: const Text(
                      'Filter',
                      style: TextStyle(
                        color: Colors.white,
                        //backgroundColor: Colors.blue
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    }),
              )
            ],
          );
        });
  }

  Future<void> getLocation(BuildContext context, String remasks) async {
    try {
      Position _currentPosition = await Geolocator.getCurrentPosition(
          locationSettings: AndroidSettings(
        accuracy: LocationAccuracy.low,
        distanceFilter: 10,
        timeLimit: const Duration(seconds: 5),
      ));
      int status = await storeLocationService(
          context,
          _currentPosition.latitude.toString(),
          _currentPosition.longitude.toString(),
          remasks);
    } catch (e) {
      // if (e is TimeoutException) {
      //   throw Exception('ตรวจพบสัญญาณ GPS อ่อน โปรดลองใหม่อีกครั้ง');
      // } else {
      //   throw Exception(e.toString());
      // }

      debugPrint('ตรวจพบสัญญาณ GPS อ่อน โปรดลองใหม่อีกครั้ง');
      Position? _currentPosition = await Geolocator.getLastKnownPosition();

      if (_currentPosition != null) {
        int status = await storeLocationService(
            context,
            _currentPosition.latitude.toString(),
            _currentPosition.longitude.toString(),
            remasks);
      }
    }
  }
}
