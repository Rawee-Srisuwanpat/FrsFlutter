import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

import 'package:logging/logging.dart';
import 'package:signalr_flutter/signalr_api.dart';
import 'package:signalr_netcore/signalr_client.dart';

import 'package:socket_io_client/socket_io_client.dart' as io;

class AppChatEx2 extends StatefulWidget {
  const AppChatEx2({super.key});

  @override
  State<AppChatEx2> createState() => _AppChatEx2State();
}



class _AppChatEx2State extends State<AppChatEx2> {

  HubConnection? _hubConnection;
  io.Socket?  socket ;
  
@override
  void initState()  {
    //super.initState();
     //openChatConnection();//.whenComplete( () => debugPrint("done"));
    openSocketio();
  }

  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      appBar: AppBar(title: const Text('Back'),),
    );
  }

  void _httpClientCreateCallback(Client httpClient) {
    HttpOverrides.global = HttpOverrideCertificateVerificationInDev();
  }

    @override
  void dispose() {
    //_logMessagesSub.cancel();
    super.dispose();
    socket?.disconnect();
    
  }

  void openSocketio() async {
     socket = io.io(
      //'http://10.0.2.2:3000',
       'http://128.1.5.162:3001',
      io.OptionBuilder().setTransports(['websocket'])
          .disableAutoConnect()
          .enableReconnection()
          .build());


   
    socket?.connect();

    debugPrint("after connect");

    socket?.onConnect((_) {
      socket?.emit('toServer', 'init');
      //var count = 0;

      socket?.emit('toServer', 'Hello I am Rawee');
    //   Timer.periodic(const Duration(seconds: 1), (Timer countDownTimer) {
    //   socket.emit('toServer', count++);
    // });
   
    });

    socket?.on('users_count', (_) => debugPrint('users_count : $_'));

    socket?.on('event', (data) => debugPrint("event : $data"));
    socket?.on('disconnect', (_) => debugPrint('disconnect'));
    socket?.on('fromServer', (_)  {
      debugPrint("fromServer : $_");
      //debugPrint('from fromServer');
    });
  }

   void openChatConnection() async {
    final logger = Logger("ChatPageViewModel");
    //late bool _connectionIsOpen;
    
    if (_hubConnection == null) {
      final httpConnectionOptions =  HttpConnectionOptions(
          httpClient: WebSupportingHttpClient(logger,httpClientCreateCallback: _httpClientCreateCallback ),
          requestTimeout: 2000,
          // skipNegotiation: true,
          // transport:  HttpTransportType.WebSockets,
          logger: logger,
          logMessageContent: true);

          //httpConnectionOptions.skipNegotiation = true;
          //httpConnectionOptions.transport = HttpTransportType.None ;

      //httpConnectionOptions.requestTimeout = 120000;
      //, options: httpConnectionOptions

    //  _hubConnection!.serverTimeoutInMilliseconds = 60000;
    //  _hubConnection!.keepAliveIntervalInMilliseconds = 30000;

      _hubConnection =  HubConnectionBuilder()
          .withUrl('https://10.0.2.2:7084/Tracking/', options: httpConnectionOptions)
          //.withUrl('http://10.0.2.2:5291/Tracking/', options: httpConnectionOptions)
          //.withUrl('https://localhost:7084/Tracking/', options: httpConnectionOptions)
          //.withUrl('https://frsmobileapi-uat.summitcapital.co.th/Tracking/',options: httpConnectionOptions)
          //,transportType: HttpTransportType.None
          //)
          //.withAutomaticReconnect(retryDelays: [2000, 5000, 10000, 20000])
          //.withAutomaticReconnect()
          .configureLogging(logger) 
          .build();


    //   _hubConnection!.onclose( () => {
    //     debugPrint("Connection Closed")
    //  });
   // _hubConnection!.invoke("Register");

      
          //_hubConnection?.serverTimeoutInMilliseconds = 120000;
      debugPrint(_hubConnection!.baseUrl);

      debugPrint(_hubConnection?.connectionId);

       //await _hubConnection!.start(); //?.timeout(const Duration(seconds: 5));

       //await _hubConnection?.start()!.timeout(const Duration(seconds: 10));
            
      _hubConnection!.on("message2", _handleIncommingChatMessage);

      debugPrint(_hubConnection?.state.toString());
      
    }
    
     
    if (_hubConnection!.state != HubConnectionState.Connected) {
      await _hubConnection!.start()?.then( (_) => {
         //debugPrint("Success")
      }).
      catchError( (onError) => {
        //debugPrint("xxx : $onError")
      });
     
      //connectionIsOpen = true;r
    }
  }

   void _handleIncommingChatMessage(List<Object?>? args) {
    final String? senderName = args?[0] != null ? args![0] as String : null;
    final String? message = args?[1] != null ? args![1] as String : null;
    // _chatMessages.add(ChatMessage(senderName, message));
    // notifyPropertyChanged(chatMessagesPropName);
  }

}

class HttpOverrideCertificateVerificationInDev extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}