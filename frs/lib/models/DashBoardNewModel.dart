import 'package:flutter/material.dart';

class DashboardNewModel {
    String? UserName;
    String? FullName;
    String? TeamName;
    String? team_id;
    String? ZoneName;
    String? Zone_id;
    String? RegionName;
    String? Region_id;
    String? FcdName;
    String? Fcd_id;
    String? HeadFcdName;
    String? HeadFcd_id;
    String? D1;
    String? D2;
    String? D3;
    String? D4;
    String? D5;
    String? D6;
    String? Account;
    String? FOLLOW_UP;
    String? VISIT_FEE;

    DashboardNewModel({
      this.UserName,
      this.FullName,
      this.TeamName,
      this.team_id,
      this.ZoneName,
      this.Zone_id,
      this.RegionName,
      this.Region_id,
      this.FcdName,
      this.Fcd_id,
      this.HeadFcdName,
      this.HeadFcd_id,
      this.D1,
      this.D2,
      this.D3,
      this.D4,
      this.D5,
      this.D6,
      this.Account,
      this.FOLLOW_UP,
      this.VISIT_FEE
    });

    DashboardNewModel.fromJson(Map<String, dynamic> json) {

      // debugPrint('D1 : ${json['D1']}');
      //  debugPrint('D1 : ${json['FOLLOW_UP']}');
    UserName = json['UserName'];
    TeamName = json['TeamName'];
    D1 = json['D1'];
    D2 = json['D2'];
    D3 = json['D3'];
    D4 = json['D4'];
    D5 = json['D5'];
    D6 = json['D6'];

    Account = json['Account'];
    FOLLOW_UP = json['FOLLOW_UP'];
    VISIT_FEE = json['VISIT_FEE'];
    }
}