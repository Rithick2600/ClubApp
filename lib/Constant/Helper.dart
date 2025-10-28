import 'package:shared_preferences/shared_preferences.dart';

class HelperFunctions {

  static String spDeviceID = "DeviceID";
  static String spName = "NAMEID";
  static String spToken = "JWTTOKEN";
  static String spmobileNo = "MOBILENO";
  static String spFCM= "FCM";
  static String periodID = "ID";
  static String createdById = "CreatedById";
  static String upiUrl = "UPIURL";
  static String DesignationId= "DesignationId";
  static String MeetingType= "MeetingType";
  static String MeetingName= "MeetingName";
  static String isSubscribed= "isSubscribed";
  static String isSubscribedMeeting= "isSubscribedMeeting";




    // IsSubsMeetingType 

    static Future<bool> saveisSubscribedMeeting(bool name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setBool(isSubscribedMeeting, name);
  }

   static Future<bool?> getisSubscribedMeeting() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool(isSubscribedMeeting);
  }

   static clearisSubscribedMeeting() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(isSubscribedMeeting);
  }

    // Subscribed 

    static Future<bool> saveisSubscribed(bool name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setBool(isSubscribed, name);
  }

   static Future<bool?> getisSubscribed() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool(isSubscribed);
  }

   static clearisSubscribed() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(isSubscribed);
  }



    // MeetingType 

    static Future<bool> saveMeetingType(int name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setInt(MeetingType, name);
  }

   static Future<int?> getMeetingType() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getInt(MeetingType);
  }

   static clearMeetingType() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(MeetingType);
  }

      // MeetingTypeName

    static Future<bool> saveMeetingTypeName(String name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(MeetingName, name);
  }

   static Future<String?> getMeetingTypeName() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(MeetingName);
  }

   static clearMeetingTypeName() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(MeetingName);
  }

  // 

    static Future<bool> saveDesignationId(int name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setInt(DesignationId, name);
  }

   static Future<int?> getDesignationId() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getInt(DesignationId);
  }

   static clearDesignationId() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(DesignationId);
  }


    // device id
        static Future<bool> saveUPIURL(String name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(upiUrl, name);
  }

   static Future<String?> getUPIURL() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(upiUrl);
  }

   static clearUPIURL() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(upiUrl);
  }


// period id 

        static Future<bool> savePeriodID(int name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setInt(periodID, name);
  }

   static Future<int?> getPeriodID() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getInt(periodID);
  }

   static clearPeriodId() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(periodID);
  }

  // created id
        static Future<bool> saveCreatedBYID(int name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setInt(createdById, name);
  }

   static Future<int?> getCreatedBYID() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getInt(createdById);
  }

   static clearCreatedBYId() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(createdById);
  }

  // device id
        static Future<bool> saveDeviceID(String name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(spDeviceID, name);
  }

   static Future<String?> getDeviceID() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(spDeviceID);
  }

   static clearDeviceId() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(spDeviceID);
  }

  // saving data to sharedpreference


    static Future<bool> saveUserName(String name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(spName, name);
  }

   static Future<String?> getUserName() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(spName);
  }

   static clearUserName() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(spName);
  }

  // mobile

      static Future<bool> saveMobile(String name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(spmobileNo, name);
  }

   static Future<String?> getMobile() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(spmobileNo);
  }

   static clearMobile() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(spmobileNo);
  }

      static Future<bool> saveJWTToken(String token) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(spToken, token);
  }

   static Future<String?> getJWTToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(spToken);
  }

   static clearJWTToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(spToken);
  }

  // FCM

      static Future<bool> saveFCM(String name) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.setString(spFCM, name);
  }

   static Future<String?> getFCM() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(spFCM);
  }

   static clearFCM() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(spFCM);
  }


  // fetching data from sharedpreference



}