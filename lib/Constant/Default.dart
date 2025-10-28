import '../Models/ServiceModels/DesignationSetupModel/GetAllDesignationModel.dart';
import '../Models/ServiceModels/DesignationSetupModel/GetAllMeetings.dart';

class Default {
  static String url = 
    'https://app.innerwheel.co.in/api/';
  //'http://192.168.0.162:1995/api/';
 // 'http://192.168.29.47:1995/api/'
 // ; 
  static String appversion = 'V 1.0.2';

  static List<GetDesignations> designationdata = [];

  static List<GetAllMeetingType> meetingData = [];

  // static String years = '';
  static String fromdate = '';
    static String todate = '';


}