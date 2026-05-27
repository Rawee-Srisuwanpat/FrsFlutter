class Payloadresultcodemodel {
  String? result_code;
  String? result_name;
  String? PTPOptionYN;

  Payloadresultcodemodel({
    this.result_code,
    this.result_name,
    this.PTPOptionYN,
  });

  Payloadresultcodemodel.fromJson(Map<String,dynamic> json)
  {
    result_code = json['result_code'];
    result_name = json['result_name'];
    PTPOptionYN = json['PTPOptionYN'];
  }
}