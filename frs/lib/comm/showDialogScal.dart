import 'package:flutter/material.dart';
import 'package:frs/events/followupEvent.dart';
import 'package:frs/screens/detailsScreens/accountDetailScreen.dart';

void openDialogScal(BuildContext context, String text1, String text2) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, stfSetState2) {
          return AlertDialog(
              backgroundColor: Colors.white,
              //title: '',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                      alignment: Alignment.bottomRight,
                      child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.close))),
                  //const SizedBox(height: 20,) ,
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Color.fromARGB(255, 247, 124, 75),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                          color: Color.fromARGB(255, 247, 124, 75),
                          size: 38.0,
                          Icons.close_rounded),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('${text1}'),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('${text2}'),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('OK'))
              ],
              actionsAlignment: MainAxisAlignment.center);
        });
      });
}

void openDialogSuccessScal(BuildContext context, String text1, String text2) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, stfSetState2) {
          return AlertDialog(
              backgroundColor: Colors.white,
              //title: '',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                      alignment: Alignment.bottomRight,
                      child: IconButton(
                          onPressed: () {
                            //Navigator.pop(context);
                            // Navigator.popUntil(
                            //     context, ModalRoute.withName('/'));
                            // Navigator.pushNamed(context, '/home');

                            Navigator.pop(context);

                            Navigator.popUntil(
                                context, ModalRoute.withName('/home'));

                            Navigator.pushNamed(context, '/account_detais');

                            Route route = MaterialPageRoute(
                                builder: (context) => AccountDetailScreen('5'));
                            Navigator.pushReplacement(context, route);
                          },
                          icon: const Icon(Icons.close))),
                  //const SizedBox(height: 20,) ,
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.greenAccent,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                          color: Colors.greenAccent, size: 38.0, Icons.check),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('${text1}'),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('${text2}'),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      //Navigator.pop(context);
                      //Navigator.popUntil(context, ModalRoute.withName('/'));
                      //Navigator.pushNamed(context, '/home');
                      //Navigator.pop(context);

                      Navigator.pop(context);

                      Navigator.popUntil(context, ModalRoute.withName('/home'));

                      Navigator.pushNamed(context, '/account_detais');

                      Route route = MaterialPageRoute(
                          builder: (context) => AccountDetailScreen('5'));
                      Navigator.pushReplacement(context, route);
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute<void>(
                      //       builder: (BuildContext context) =>
                      //           AccountDetailScreen('5')),
                      // );
                    },
                    child: const Text('OK'))
              ],
              actionsAlignment: MainAxisAlignment.center);
        });
      });
}

void openConfirmScal(
    BuildContext context, String text1, String text2, String user_name) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, stfSetState2) {
          return AlertDialog(
              backgroundColor: Colors.white,
              //title: '',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                      alignment: Alignment.bottomRight,
                      child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.close))),
                  //const SizedBox(height: 20,) ,
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Color.fromARGB(255, 247, 230, 75),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                          color: Color.fromARGB(255, 247, 230, 75),
                          size: 38.0,
                          Icons.warning),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('${text1}'),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('${text2}'),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () async {
                      Navigator.pop(context);
                      await processDraft(context, user_name);
                    },
                    child: Text('OK')),
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'))
              ],
              actionsAlignment: MainAxisAlignment.center);
        });
      });
}

void openDialogInFollowupHistory(BuildContext context, String action,
    String actionDate, String actionTime, String result, String remask) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, stfSetState2) {
          return AlertDialog(
              backgroundColor: Colors.white,
              //title: '',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                      alignment: Alignment.bottomRight,
                      child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.close))),
                  //const SizedBox(height: 20,) ,
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child:
                        Icon(color: Colors.blue, size: 45.0, Icons.info_sharp),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Text('Action : '),
                      const SizedBox(
                        width: 33,
                      ),
                      Text('$action'),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Action Date : '),
                      Text('$actionDate'),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Action Time : '),
                      Text('$actionTime'),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Result : '),
                      const SizedBox(
                        width: 35,
                      ),
                      Text('$result'),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Remask : '),
                      const SizedBox(
                        width: 27,
                      ),
                      Expanded(child: Text('$remask')),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('OK'))
              ],
              actionsAlignment: MainAxisAlignment.center);
        });
      });
}
