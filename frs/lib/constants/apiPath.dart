import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiUrl_Verify {
  static const String UAT_URL = "https://frs-uat.summitcapital.co.th/";
  static const String PROD_URL = "https://frs.summitcapital.co.th/";

  static String baseURL =
      dotenv.get('IsPROD', fallback: '') == '1' ? PROD_URL : UAT_URL;

  static String authen = "${baseURL}api/Token/authen";

  static String verifyuser = "${baseURL}api/Security/verifyuser";

  static String checkAuthen = "${baseURL}api/mobile/CheckAuthenUser";
}

class ApiUrl {
  static const String UAT_URL = "https://frsmobileapi-uat.summitcapital.co.th/";
  static const String PROD_URL = "https://frsmobileapi.summitcapital.co.th/";

  static String baseURL =
      dotenv.get('IsPROD', fallback: '') == '1' ? PROD_URL : UAT_URL;

  static String configCloseSystem =
      "${baseURL}api/MasterData/getConfigCloseSystem";

  static String verifyToken = "${baseURL}api/Authentication/VertifyToken";

  static String getCollectionsNew =
      "${baseURL}api/AccountDetail/GetCollectionsNew";
  static String searchCollectionsNew =
      "${baseURL}api/AccountDetail/SearchCollectionsNew";

  static String getAccountDetail =
      "${baseURL}api/AccountDetail/GetAccountDetailDataNew";

   static String getAccountDetailMulti =
      "${baseURL}api/AccountDetail/GetAccountDetailDataMulti";

  // static String getDocushare =
  //     "${baseURL}test/api/CollectionApi/GetContractDoc";

  static String saveVisitFee =
      "${baseURL}api/AccountDetail/saveAccountDetailData";

  static String getDropDownListMaster =
      "${baseURL}api/FollowUp/GetDropDownListMaster";

  static String saveFollowUP = "${baseURL}api/FollowUp/SaveFollowUp";

  static String getDashBoard = "${baseURL}api/Dashboard/GetDashboardSummary";

  static String getDashBoardNew = "${baseURL}api/Dashboard/GetDashboardSummaryNew";

  static String getConfigFromApi =
      "${baseURL}api/MasterData/getConfigCloseSystem";
  
  static String addLocationTracking =
      "${baseURL}api/AccountDetail/AddLocationTrackingNew";

  static String addLocationTrackingMulti =
      "${baseURL}api/AccountDetail/AddLocationTrackingMulti";
}

class ApiDoushareUrl {
  
  static const String UAT_URL = "https://frsmobileapi-uat.summitcapital.co.th/test/";

  //static const String UAT_URL = "https://frsmobileapi.summitcapital.co.th/summitapi/";
  static const String PROD_URL = "https://frsmobileapi.summitcapital.co.th/summitapi/";

  static String baseURL =
      dotenv.get('IsPROD', fallback: '') == '1' ? PROD_URL : UAT_URL;


  static String getDocushare =
      "${baseURL}api/CollectionApi/GetContractDoc";


}

class ApiFollowupUrl {
  static const String UAT_URL = "https://followupapi-uat.summitcapital.co.th/";
  static const String PROD_URL = "https://followupapi.summitcapital.co.th/";

  static String baseURL =
      dotenv.get('IsPROD', fallback: '') == '1' ? PROD_URL : UAT_URL;
  static String login = "${baseURL}api/Authentication/Login";

  static String contactNoteCentralizationEndpoint =
      "${baseURL}api/FollowUp/Add";



  static String InquirycontactNoteCentralizationEndpoint =
      "${baseURL}api/FollowUp/Inquiry";
}
