import 'package:flutter/material.dart';
import 'package:frs/events/loginEvent.dart';
import 'package:frs/screens/detailsScreens/accountDetailScreen.dart';
import 'package:geolocator/geolocator.dart';

class DrawerComp extends StatelessWidget {
  const DrawerComp({super.key});

  @override
  Widget build(BuildContext context) {
    //final controller = Get.put(Contractcontroller());
    //final AccountDetailscontroller = Get.put(AccountDetailsController());
    return Container(
      margin: const EdgeInsets.only(top: 80.0),
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Account Detail'),
              //selected: _selectedIndex == 0,
              onTap: () {
                //debugPrint('onTap Drawer account_details : ${controller.contract_no.value}');

                //debugPrint('onTap Drawer account_details : ${AccountDetailscontroller.posts.toString()}');

                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AccountDetailScreen('0')),
                );
                //Navigator.pushNamed(context, '/account_details');
              },
            ),
            ListTile(
              leading: const Icon(Icons.directions_walk),
              title: const Text('Visit Detail'),
              //selected: _selectedIndex == 1,
              onTap: () {
                Navigator.pushNamed(context, '/visitFee');
              },
            ),
            ListTile(
              leading: const Icon(Icons.follow_the_signs),
              title: const Text('Follow up'),
              //selected: _selectedIndex == 1,
              onTap: () {
                Navigator.pushNamed(context, '/followUp');
              },
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text('Docushare'),
              //selected: _selectedIndex == 1,
              onTap: () async {
                //Navigator.pushNamed(context, '/pdf'); //ตัวโชว์ pdf

                Navigator.pushNamed(context, '/docuShare');
                //await getLocation(context, 'CLICKED DOCUSHARE').then((res) {});
                // Navigator.pushNamed(context, '/pdf2');
              },
            ),
            ListTile(
              leading: const Icon(Icons.qr_code_2),
              title: const Text('Payment Code'),
              //selected: _selectedIndex == 1,
              onTap: () async {
                Navigator.pushNamed(context, '/paymentCode');
                //await getLocation(context, 'CLICKED PAYMENT CODE').then((res) {});
              },
            ),
            //  ListTile(
            //   leading: const Icon(Icons.description),
            //   title: const Text('test Docushare'),
            //   //selected: _selectedIndex == 1,
            //   onTap: () {
            //     Navigator.pushNamed(context, '/docuShare');
            //     // Navigator.pushNamed(context, '/pdf2');
            //   },
            // ),
            //   ListTile(
            //    leading: const Icon(Icons.access_alarm),
            //   title: Text('Chat'),
            //   //selected: _selectedIndex == 1,
            //   onTap: () {
            //     Navigator.pushNamed(context, '/chat');
            //   },
            // ),
            // ListTile(
            //   leading: const Icon(Icons.access_alarm),
            //   title: Text('Pin'),
            //   //selected: _selectedIndex == 1,
            //   onTap: () {
            //     Navigator.pushNamed(context, '/pin');
            //   },
            // ),
            //  ListTile(
            //   title: Text('chat2'),
            //   //selected: _selectedIndex == 1,
            //   onTap: () {
            //     Navigator.pushNamed(context, '/chat2');
            //   },
            // ),

            //  ListTile(
            //   title: Text('pdf2'),
            //   //selected: _selectedIndex == 1,
            //   onTap: () {
            //     Navigator.pushNamed(context, '/pdf2');
            //   },
            // ),
          ],
        ),
      ),
    );
  }

  Future<void> getLocation(BuildContext context, String remasks) async {
    Position _currentPosition = await Geolocator.getCurrentPosition(
      locationSettings : AndroidSettings(
        accuracy: LocationAccuracy.low,
        distanceFilter: 10,
      )
    );
    int status = await storeLocationService(
        context,
        _currentPosition.latitude.toString(),
        _currentPosition.longitude.toString(),
        remasks);
  }
}
