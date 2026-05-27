import 'package:frs/models/GetConfigCloseSystemModel.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class Getconfigcloasesystemcontroller extends GetxController {

  late Getconfigclosesystemmodel config;

  void setValue(Getconfigclosesystemmodel config) {
    this.config = config ;
  }
}