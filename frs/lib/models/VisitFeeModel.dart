class VisitFeeModel {

  String? data;
  String? message;

  String? statusCode; 

  VisitFeeModel({
    this.data ,
    this.message,
    this.statusCode
  });

  VisitFeeModel.fromJson(Map<String, dynamic> json ){
    data = json['data'] ;
    message = json['message'] ;
    statusCode = json['statusCode'] ;

  }

}