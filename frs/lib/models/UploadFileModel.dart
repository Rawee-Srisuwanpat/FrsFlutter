
import 'dart:typed_data';

class Uploadfilemodel {

  Uint8List? byte ;
  String? fileName;

  Uploadfilemodel(Uint8List? byte , String? fileName) 
  {
    this.byte = byte;
    this.fileName = fileName;
  }


}