import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:frs/comm/appBar.dart';
import 'package:frs/comm/drawer.dart';
import 'package:frs/screens/detailsScreens/docuShareTabScreen.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:provider/provider.dart';

class DocuShareScreen extends StatefulWidget {
  const DocuShareScreen({super.key});

  @override
  State<DocuShareScreen> createState() => _DocuShareScreenState();
}

class _DocuShareScreenState extends State<DocuShareScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
      appBar: appBar(username: userProvider.username, page: 'NotHomeScreen'),
      drawer: const DrawerComp(),
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: DefaultTabController(
          length: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ButtonsTabBar(
                  backgroundColor: Colors.white,
                  //unselectedBackgroundColor: Colors.white,
                  labelStyle: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: TextStyle(
                    color: Colors.blue[600],
                    fontWeight: FontWeight.bold,
                  ),
                  //borderWidth: 1,
                  unselectedBorderColor:
                      const Color.fromARGB(255, 30, 136, 229),
                  radius: 0,
                  tabs: const [
                    Tab(text: 'Docushare'),
                  ]),
              const Expanded(
                  child: TabBarView(
                children: [
                  DocuShareTabScreen(),
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
