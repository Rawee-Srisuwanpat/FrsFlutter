class FollowupHistoryModel 
{
  String? AC;
  String? DTA;
  String? DTA_Time;
  String? RCD;
  String? NA;
  String? DNA;
  String? RMK;

   // constructor
  FollowupHistoryModel({
    this.AC,
    this.DTA,
    this.DTA_Time,
    this.RCD,
    this.NA,
    this.DNA,
    this.RMK
  });

  FollowupHistoryModel.fromJson(Map<String, dynamic> json) {

      //debugPrint('json : $json');
        AC = json['AC'];
        DTA = json['DTA'];
        DTA_Time = json['DTA_Time'];
        RCD = json['RCD'];
        NA  = json['NA'];
        DNA  = json['DNA'];
        RMK  = json['RMK'];

  }
  

}