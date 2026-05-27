import 'package:frs/models/dropdownMaster/PayloadActionCodeDetailModel.dart';
import 'package:frs/models/dropdownMaster/PayloadActionCodeModel.dart';
import 'package:frs/models/dropdownMaster/PayloadCommonModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeDetailModel.dart';
import 'package:frs/models/dropdownMaster/PayloadResultCodeModel.dart';

class FollowupmasterModel {

  String? tmp;

  FollowupmasterModel({
    this.tmp
  });
  List<PayloadactioncodeModel> action_code = [];
  List<Payloadactioncodedetailmodel> action_code_detail = [];


  List<Payloadresultcodemodel> result_code = [];
  List<Payloadresultcodedetailmodel> result_code_detail = [];

   List<PayloadactioncodeModel> next_action_code = [];

  List<Payloadcommonmodel> delinquency_reason = [];

  List<Payloadcommonmodel> mode_of_contact = [];
  List<Payloadcommonmodel> place_of_contact = [];
  List<Payloadcommonmodel> party_of_contact = [];

  List<Payloadresultcodemodel> resultCode_toShowPTP = [];

   FollowupmasterModel.fromJson()
   {
      tmp = '';
   }

}