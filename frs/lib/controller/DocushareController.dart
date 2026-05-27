import 'package:frs/models/DocushareModel.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class DocushareController extends GetxController {
  late DocushareModel posts;

  late String valueClick;

  void setValue(DocushareModel posts ,String valueClick) {
    this.posts = posts ;
    this.valueClick = valueClick;
  }
}