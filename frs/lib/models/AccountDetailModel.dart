import 'package:frs/models/AddressDetailModel.dart';
import 'package:frs/models/BillingInvoiceDetailModel.dart';
import 'package:frs/models/CollectionAddressDetailModel.dart';
import 'package:frs/models/FollowupHistoryModel.dart';

class AccountDetailModel {
  String?  LANO;
  String?  LCNO;
  String?  FN;
  String?  LN;
  String?  GEN;
  String?  CMS;
  String?  OCC;

  String?  INCOMEDATE ; 

  String?  ADDR;
  String?  nnnnnn;
  String? nnnn;

  String? PHONE1;
  String? PHONE2;
  String? PHONE3;
  String? PHONE4;

  //Tab2 Analyze
  String? ITYPE;
  String? IGROUPCUSTOMER;
  String? SZRULE1;
  String? SZRULE2;
  String? SZRULE3;
  String? SZRULE4;
  String? SZRULE5;
  String? SZRULE6;
  String? SZRULE7;
  String? SZRULE8;
  String? SZRULE9;
  String? SZRULE10;

  //Tab3 AccountSummary
  String? OSAMT;
  String? ODAMT;
  String? LNAMT;
  String? ODPERIOD;
  String? PDC;
  String? PF;
  String? DD;
  String? BC;
  String? CTRUNK;
  String? LATLONG;
  String? DS;
  String? CYDAY;
  String? PDESC;
  String? LICNUM;
  String? CARPROV;
  String? ENGNUM;
  String? CHASISNUM;
  String? BRAND;
  String? MODEL;
  String? APPCOL;
  //String? LNAMT;
  String? INSTALLMENT_AMOUNT;
  String? INTEREST_OVERDUE;
  String? FVISITFEE;
  String? FMINDUEVISITFEE;
  String? FMINODAMOUNT;
  String? SZLATESTVISITFEETYPE;
  String? TPENALCHRG;
  String? CANCELFEE;
  String? DISDATE;
  String? LSTPMTDT;
  String? LSTAMTPAID;
  String? INSTDT;

  //Tab4 AddressDetail
  String? TYP;
  String? AD1;
  String? AD2;
  String? CT;

  List<AddressDetailModel> list_address_detail = [];

  List<CollectionAddressDetailModel> list_collection_address_detail = [];

  List<FollowupHistoryModel> list_followup_history = [] ;

  List<BillingInvoiceDetailModel> list_billing_invoice = [] ;


  // constructor

  AccountDetailModel({
    this.LANO,
    this.LCNO,
    this.FN,
    this.LN,
    this.GEN,
    this.CMS,
    this.OCC,
    this.INCOMEDATE,
    this.ADDR,
    this.nnnnnn,
    this.nnnn,
    this.PHONE1,
    this.PHONE2,
    this.PHONE3,
    this.PHONE4 ,

    //Tab2
    this.ITYPE,
    this.IGROUPCUSTOMER,
    this.SZRULE1,
    this.SZRULE2,
    this.SZRULE3,
    this.SZRULE4,
    this.SZRULE5,
    this.SZRULE6,
    this.SZRULE7,
    this.SZRULE8,
    this.SZRULE9,
    this.SZRULE10,

    //Tab3
    this.OSAMT,
    this.ODAMT,
    this.LNAMT,
    this.ODPERIOD,
    this.PDC,
    this.PF,
    this.DD,
    this.BC,
    this.CTRUNK,
    this.LATLONG,
    this.DS,
    this.CYDAY,
    this.PDESC,
    this.LICNUM,
    this.CARPROV,
    this.ENGNUM,
    this.CHASISNUM,
    this.BRAND,
    this.MODEL,
    this.APPCOL,
    //this.LNAMT,
    this.INSTALLMENT_AMOUNT,
    this.INTEREST_OVERDUE,
    this.FVISITFEE,
    this.FMINDUEVISITFEE,
    this.FMINODAMOUNT,
    this.SZLATESTVISITFEETYPE,
    this.TPENALCHRG,
    this.CANCELFEE,
    this.DISDATE,
    this.LSTPMTDT,
    this.LSTAMTPAID,
    this.INSTDT,

    //Tab 4
    this.TYP,
    this.AD1,
    this.AD2,
    this.CT,
  });

   // สำหรับแปลงข้อมูลจาก Json เป็น  object
  AccountDetailModel.fromJson(Map<String, dynamic> json ) {
        LANO =  json['LANO'] ;
        LCNO =  json['LCNO'] ;
        FN =  json['FN'];
        LN =  json['LN'] ;
        GEN =  json['GEN'];
        CMS =  json['CMS'] ;
        OCC =  json['OCC'] ;
        INCOMEDATE =  json['INCOMEDATE'] ;
        ADDR =  json['ADDR'] ;
        nnnnnn =  json['nnnnnn'] ;
        nnnn =  json['nnnn'] ;
        PHONE1 =  json['PHONE1'] ;
        PHONE2 =  json['PHONE2'] ;
        PHONE3 =  json['PHONE3'] ;
        PHONE4 =  json['PHONE4'] ;

        //Tab2
        ITYPE = json['ITYPE'] ;
        IGROUPCUSTOMER =  json['IGROUPCUSTOMER'] ;
        SZRULE1 = json['SZRULE1'] ;
        SZRULE2 = json['SZRULE2'] ;
        SZRULE3 = json['SZRULE3'] ;
        SZRULE4 = json['SZRULE4'] ;
        SZRULE5 = json['SZRULE5'] ;
        SZRULE6 = json['SZRULE6'] ;
        SZRULE7 = json['SZRULE7'] ;
        SZRULE8 = json['SZRULE8'] ;
        SZRULE9 = json['SZRULE9'] ;
        SZRULE10 = json['SZRULE10'] ;

        //Tab3
        OSAMT = json['OSAMT'];
        ODAMT = json['ODAMT'];
        LNAMT = json['LNAMT'];
        ODPERIOD = json['ODPERIOD'];
        PDC = json['PDC'];
        PF = json['PF'];
        DD = json['DD'];
        BC = json['BC'];
        CTRUNK = json['CTRUNK'];
        DS = json['DS'];
        CYDAY = json['CYDAY'];
        PDESC = json['PDESC'];
        LICNUM = json['LICNUM'];
        CARPROV = json['CARPROV'];
        ENGNUM = json['ENGNUM'];
        CHASISNUM = json['CHASISNUM'];
        BRAND = json['BRAND'];
        MODEL = json['MODEL'];
        APPCOL = json['APPCOL'];
        LNAMT = json['LNAMT'];
        INSTALLMENT_AMOUNT = json['INSTALLMENT_AMOUNT'];
        INTEREST_OVERDUE = json['INTEREST_OVERDUE'];
        FVISITFEE = json['FVISITFEE'];
        FMINDUEVISITFEE = json['FMINDUEVISITFEE'];
        FMINODAMOUNT = json['FMINODAMOUNT'];
        SZLATESTVISITFEETYPE = json['SZLATESTVISITFEETYPE'];
        TPENALCHRG = json['TPENALCHRG'];
        CANCELFEE = json['CANCELFEE'];
        DISDATE = json['DISDATE'];
        LSTPMTDT = json['LSTPMTDT'];
        LSTAMTPAID = json['LSTAMTPAID'];
        INSTDT = json['INSTDT'];

        //Tab4
        TYP = json['TYP'];
        AD1 = json['AD1'];
        AD2 = json['AD2'];
        CT  = json['CT'];


  }

  
}