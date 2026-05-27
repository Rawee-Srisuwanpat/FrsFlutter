import 'package:flutter/material.dart';

import 'dart:async';
import 'package:signalr_flutter/signalr_api.dart';
import 'package:signalr_flutter/signalr_flutter.dart';

class AppChatScreen extends StatefulWidget {
  const AppChatScreen({super.key});

  @override
  State<AppChatScreen> createState() => _AppChatScreenState();
}

class _AppChatScreenState extends State<AppChatScreen> {

  String signalRStatus = "disconnected";
  late SignalR signalR;

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    signalR = SignalR(
      "https://frsmobileapi-uat.summitcapital.co.th/Tracking",
      "Tracking",
      hubMethods: [],
      statusChangeCallback: _onStatusChange,
      hubCallback: _onNewMessage,
      
    );

    debugPrint(signalR.baseUrl) ;

    // debugPrint(signalR.connect()) ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
          title: const Text("SignalR Plugin Example App"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text("Connection Status: $signalRStatus\n",
                  style: Theme.of(context).textTheme.headlineMedium),
              Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: ElevatedButton(
                    onPressed: _buttonTapped,
                    child: const Text("Invoke Method")),
              )
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.cast_connected),
          onPressed: () async {
            final isConnected = await signalR.isConnected();
            if (!isConnected) {
              final connId = await signalR.connect();
              debugPrint("Connection ID: $connId");
            } else {
              signalR.stop();
            }
          },
        ),
      );
    
     
    
  }

  void _onStatusChange(ConnectionStatus? status) {
    debugPrint(status.toString());
    if (mounted) {
      setState(() {
        signalRStatus = status?.name ?? ConnectionStatus.disconnected.name;
      });
    }
  }

  void _onNewMessage(String methodName, String message) {
    debugPrint("MethodName = $methodName, Message = $message");
  }

  void _buttonTapped() async {
    try {
      final result = await signalR.invokeMethod("<Your Method Name>",
          arguments: ["<Your Method Arguments>"]);
      debugPrint(result);
    } catch (e) {
      //debugPrint(e);
    }
  }


}