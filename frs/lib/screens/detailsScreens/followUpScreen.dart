import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:frs/comm/appBar.dart';
import 'package:frs/comm/drawer.dart';
import 'package:frs/screens/detailsScreens/followupTabScreen.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:provider/provider.dart';

class FollowerUpScreen extends StatefulWidget {
  const FollowerUpScreen({super.key});

  @override
  State<FollowerUpScreen> createState() => _FollowerUpScreenState();
}

class _FollowerUpScreenState extends State<FollowerUpScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
      appBar: appBar(username: userProvider.username ,page: 'NotHomeScreen'),
      drawer: const DrawerComp(),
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
                  unselectedBorderColor: const Color.fromARGB(255, 30, 136, 229),
                  radius: 0,
                  tabs: const [
                    Tab(text: 'Followup'),
                  ]),
              const Expanded(
                  child: TabBarView(
                children: [
                  Followuptabscreen(),
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
