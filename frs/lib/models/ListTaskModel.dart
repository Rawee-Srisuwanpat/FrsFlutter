class ListTaskModel {
  String?  applicationid;
  String?  NM;
  String?  OSAMT;
  String?  ODAMT;
  String?  ADDR;
  String?  IsActive;

  // constructor
  ListTaskModel({
    this.applicationid,
    this.NM,
    this.OSAMT,
    this.ODAMT,
    this.ADDR,
    this.IsActive,
  });

   // สำหรับแปลงข้อมูลจาก Json เป็น  object
  ListTaskModel.fromJson(Map<String, dynamic> json) {
        applicationid =  json['applicationid'] ;
        NM =  json['NM'] ;
        OSAMT =  json['OSAMT'];
        ODAMT =  json['ODAMT'] ;
        ADDR =  json['ADDR'];
        IsActive =  json['IsActive'] ;
  }


     // สำหรับแปลง  object เป็น Json
  // Map<String, Object?> toJson() => {
  //       applicationid : applicationid,
  //       NM: NM,
  //       OSAMT: OSAMT,
  //       ODAMT: ODAMT,
  //       ADDR: ADDR,
  //       IsActive : IsActive,
  //     };
}
