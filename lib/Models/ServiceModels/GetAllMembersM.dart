// To parse this JSON data, do
//
//     final getAllMembers = getAllMembersFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Service/ServicePutBody.dart';

import '../../Service/GetJWTToken.dart';
import '../../Service/ServiceGet.dart';
import 'ResPonceModel.dart';
// List<GetAllMembers> getAllMembersFromJson(String str) => List<GetAllMembers>.from(json.decode(str).map((x) => GetAllMembers.fromJson(x)));
// String getAllMembersToJson(List<GetAllMembers> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetAllMemModel {
  List<GetAllMembers>? allMembers;
  String? errorMsg;
  int? stcode;
  GetAllMemModel(
      {required this.allMembers, required this.errorMsg, required this.stcode});

  static Future<GetAllMemModel> getValues(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return GetAllMemModel.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory GetAllMemModel.fromjsons(int code, String resp) {
    print("All members::" + resp.toString());
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      if (list.isNotEmpty) {
        List<GetAllMembers> dataList =
            list.map((data) => GetAllMembers.fromJson(data)).toList();

        return GetAllMemModel(
            allMembers: dataList, stcode: code, errorMsg: null);
      } else {
        return GetAllMemModel(allMembers: null, stcode: code, errorMsg: resp);
      }
    } else {
      return GetAllMemModel(allMembers: null, stcode: code, errorMsg: resp);
    }
  }
}

class GetAllMembers {
  int id;
  String regNo;
  String firstName;
  String middleName;
  String lastName;
  int designationId;
  String mobileNo;
  String email;
  String dob;
  String address;
  String address2;
  String area;
  String pincode;
  String bloodGroup;
  String profession;
  String pan;
  String spouceName;
  String profilePicUrl;
  int meetings;
  int proposedById;
  String deviceCode;
  String fcmcode;
  String? designationName;
  String? meetingName;
  String? lastOtp;
  String? lastOtpvalidTill;
  bool? isactive;
  String designation;
  String panPicURL;
  String educationQualification;
  String memberShipInOtherClubs;
  String selfIntroduction;
  String month;
  String? proposedMember;
  // List<dynamic> memberPeriodMaps;

  GetAllMembers(
      {required this.id,
      required this.regNo,
      required this.firstName,
      required this.middleName,
      required this.lastName,
      required this.designationId,
      required this.mobileNo,
      required this.email,
      required this.dob,
      required this.address,
      required this.address2,
      required this.area,
      required this.bloodGroup,
      required this.profession,
      required this.pan,
      required this.spouceName,
      required this.profilePicUrl,
      required this.meetings,
      required this.proposedById,
      required this.deviceCode,
      required this.fcmcode,
      required this.month,
      //     required this.memberPeriodMaps,
      required this.pincode,
      this.designationName,
      this.isactive,
      this.meetingName,
      this.lastOtp,
      this.lastOtpvalidTill,
      required this.designation,
      required this.educationQualification,
      required this.memberShipInOtherClubs,
      required this.panPicURL,
      required this.selfIntroduction,
      this.proposedMember});

  factory GetAllMembers.fromJson(Map<String, dynamic> json) => GetAllMembers(
      id: json["id"],
      regNo: json["regNo"].toString(),
      firstName: json["firstName"] ?? '',
      middleName: json["middleName"] ?? '',
      lastName: json["lastName"] ?? '',
      designationId: json["designationId"] ?? 0,
      mobileNo: json["mobileNo"].toString().replaceAll("+91", ""),
      email: json["email"] ?? '',
      dob: json["dob"] ?? '',
      address: json["address"] ?? "",
      address2: json['address2'] ?? '',
      area: json["area"] ?? '',
      pincode: json['pinCode'].toString().toLowerCase().replaceAll("p", ""),
      bloodGroup: json["bloodGroup"] ?? "",
      profession: json["profession"] ?? '',
      pan: json["pan"] ?? '',
      spouceName: json["spouceName"] ?? '',
      profilePicUrl: json["profilePicUrl"] ?? '',
      meetings: json["meetings"] ?? 0,
      proposedById: json["proposedById"] ?? 0,
      deviceCode: json["deviceCode"] ?? '',
      fcmcode: json["fcmcode"] ?? '',
      isactive: json["isActive"] == 1 ? true : false,
      lastOtp: json["lastOtp"].toString(),
      lastOtpvalidTill: json["lastOtpvalidTill"] ?? '',
      designation: json['designation'] ?? '',
      selfIntroduction: json['selfIntroduction'] ?? '',
      educationQualification: json['educationQualification'] ?? '',
      memberShipInOtherClubs: json['memberShipInOtherClubs'] ?? '',
      panPicURL: json['panPicURL'] ?? '',
      month: Config.getMonthName(json["dob"]),
      proposedMember: json['proposedMember']
      //memberPeriodMaps: List<dynamic>.from(json["memberPeriodMaps"].map((x) => x)
      // ),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "regNo": regNo,
        "firstName": firstName,
        //  "middleName": middleName,
        "lastName": lastName,
        //  "designationId": designationId,
        "mobileNo": mobileNo,
        "email": email,
        "dob": dob.toString(),
        "address": address,
        "address2": address2,
        "area": area,
        'pinCode': pincode,
        "bloodGroup": bloodGroup,
        "profession": profession,
        "pan": pan,
        "spouceName": spouceName,
        "profilePicUrl": profilePicUrl,
        // "meetings": meetings,
        "proposedById": proposedById,
        // "deviceCode": deviceCode,
        // "fcmcode": fcmcode,
        // "designation": designation,
        'selfIntroduction': selfIntroduction,
        'educationQualification': educationQualification,
        'memberShipInOtherClubs': memberShipInOtherClubs,
        'panPicURL': panPicURL,
        //"memberPeriodMaps": List<dynamic>.from(memberPeriodMaps.map((x) => x)),
      };
  static Future<Responce> putValues(
      String meth, String token, GetAllMembers postmembers) async {
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    var body = postmembers.toJson();

    res = await ServicePutBody.callApi(meth, token, body);

    return res;
  }
}
