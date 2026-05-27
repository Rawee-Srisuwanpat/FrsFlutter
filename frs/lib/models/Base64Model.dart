import 'package:flutter/material.dart';
import 'dart:developer';

class Base64model {
  String? name;
  String? base64Img;
  String? PathFile;

  Base64model({
    this.name ,
    this.base64Img ,
    this.PathFile
  });

  Base64model.fromJson(Map<String, dynamic> json) 
  {
    //debugPrint('Base64model');
    //log('json : $json');
    //printLongString('json : $json');
    //printLongString('json : ${json['name']}');
    name = json['name'] ;
    //base64Img = '';
    base64Img = json['base64Img'] ;
    PathFile = '';

    // final message = setLongString(json['base64Img']);
    // base64Img = message.toString();
    // PathFile = json['PathFile'] ;
  }

  void printLongString(String text) {
      final RegExp pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
      pattern.allMatches(text).forEach((RegExpMatch match) =>   print(match.group(0)));
  }

   StringBuffer setLongString(String text) {
      final message = StringBuffer();
      final RegExp pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
      pattern.allMatches(text).forEach((RegExpMatch match) {
           //print(match.group(0));
           message.write(match.group(0));
      });

      return message;
  }

}