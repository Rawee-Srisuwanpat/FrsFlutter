import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:frs/comm/appBar.dart';
import 'package:frs/comm/drawer.dart';
import 'package:frs/screens/detailsScreens/barCodeScreen.dart';
import 'package:frs/screens/detailsScreens/qrCodeScreen.dart';
import 'package:frs/utils/userProvider.dart';
import 'package:provider/provider.dart';

class PaymentCodeScreen extends StatefulWidget {
  const PaymentCodeScreen({super.key});

  @override
  State<PaymentCodeScreen> createState() => _PaymentCodeScreenState();
}

class _PaymentCodeScreenState extends State<PaymentCodeScreen> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: true);
    return Scaffold(
      appBar: appBar(username: userProvider.username ,page: 'NotHomeScreen'),
      backgroundColor: Colors.white,
      body: DefaultTabController( 
          length: 2, // กำหนดจำนวน tab
          child: Column(
              children: [
                ButtonsTabBar(
                  backgroundColor: Colors.blue[600],
                  unselectedBackgroundColor: Colors.white,
                  labelStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: TextStyle(
                    color: Colors.blue[600],
                    fontWeight: FontWeight.bold,
                  ),
                  borderWidth: 1,
                  unselectedBorderColor: const Color.fromARGB(255, 30, 136, 229),
                  radius: 100,
                  tabs:  const [
                     Tab(text : 'Payment QR Code'), 
                     Tab(text : 'Payment Bar Code'),
                  ]
                  ),
                  const Expanded(
                    child: TabBarView(
                      children: [
                        QrCodeScreen(),
                        BarCodeScreen(),
                      ],
                    )
                    )
              ],
            ),
          
          ),
      drawer: const DrawerComp(),
      );
  }
}