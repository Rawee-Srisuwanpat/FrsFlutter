class BillingInvoiceDetailModel 
{
  String? DTTR;
  String? MD;
  String? AMT;
  String? DTCH;
  String? RMK;

   // constructor
  BillingInvoiceDetailModel({
    this.DTTR,
    this.MD,
    this.AMT,
    this.DTCH,
    this.RMK
  });

  BillingInvoiceDetailModel.fromJson(Map<String, dynamic> json) {

      //debugPrint('json : $json');
        DTTR = json['DTTR'];
        MD = json['MD'];
        AMT = json['AMT'];
        DTCH  = json['DTCH'];
        RMK  = json['RMK'];

  }
  

}