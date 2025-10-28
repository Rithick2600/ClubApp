// To parse this JSON data, do
//
//     final meetingTypeDetails = meetingTypeDetailsFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class MeetingTypeDetailsApi {
  List<GetAllDesignMeeting>? Projectlist;
  String? errorMsg;
  int? stcode;
  MeetingTypeDetailsApi(
      {required this.Projectlist,
      required this.errorMsg,
      required this.stcode});

  static Future<MeetingTypeDetailsApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return MeetingTypeDetailsApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  String meetingTypeDetailsToJson(List<List<GetAllDesignMeeting>> data) =>
      json.encode(List<dynamic>.from(
          data.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))));
  factory MeetingTypeDetailsApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      // List<List<MeetingTypeDetails>> dataList =
      //     list.map((x) => List<MeetingTypeDetails>.from(x.map((x) => MeetingTypeDetails.fromJson(x)))).toList();
      List<GetAllDesignMeeting> dataList =
          list.map((x) => GetAllDesignMeeting.fromJson(x)).toList();

      if (dataList.isEmpty) {
        return MeetingTypeDetailsApi(
            Projectlist: null, stcode: code, errorMsg: 'No data found..!!');
      } else {
        return MeetingTypeDetailsApi(
            Projectlist: dataList, stcode: code, errorMsg: null);
      }
    } else {
      return MeetingTypeDetailsApi(
          Projectlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class GetAllDesignMeeting {
  int id;
  String designation;
  int meetings;
  String meetingDescription;

  GetAllDesignMeeting({
    required this.id,
    required this.designation,
    required this.meetings,
    required this.meetingDescription,
  });

  factory GetAllDesignMeeting.fromJson(Map<String, dynamic> json) =>
      GetAllDesignMeeting(
        id: json["id"] ?? 0,
        designation: json["designation"] ?? '',
        meetings: json["meetings"] ?? 0,
        meetingDescription: json["meetingDescription"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "designation": designation,
        "meetings": meetings,
        "meetingDescription": meetingDescription,
      };
}
