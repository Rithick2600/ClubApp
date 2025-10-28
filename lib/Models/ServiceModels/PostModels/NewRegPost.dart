// To parse this JSON data, do
//
//     final postMembers = postMembersFromJson(jsonString);

// ignore_for_file: prefer_interpolation_to_compose_strings, unnecessary_new

import 'dart:convert';
import 'package:clubapp/Service/ServicePutBody.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ErrorModel/Erorrmodel.dart';
import '../ResPonceModel.dart';

// PostMembers postMembersFromJson(String str) => PostMembers.fromJson(json.decode(str));

// String postMembersToJson(PostMembers data) => json.encode(data.toJson());

class PostMembers {
    MembersMaster membersMaster;
    String profilePicStream;
    
    PostMembers({
        required this.membersMaster,
        required this.profilePicStream,
    });

    // factory PostMembers.fromJson(Map<String, dynamic> json) => PostMembers(
    //     membersMaster: MembersMaster.fromJson(json["membersMaster"]),
    //     profilePicStream: json["profilePicStream"],
    // );

    // Map<String, dynamic> toJson() => {
    //     //"membersMaster":
    //      membersMaster.toJson()
    //    // "profilePicStream": profilePicStream,
    // };

          static Future<MembersMaster> getValues(String meth,String token,MembersMaster postmembers)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return MembersMaster.fromJson(jsons,res);
  }

           static Future<MembersMaster> putValues(String meth,String token,MembersMaster postmembers)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  postmembers.toJson();
   
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return MembersMaster.fromJson(jsons,res);
  }
}

class MembersMaster {
    int ?id;
    String? regNo;
    String ?firstName;
    String ?middleName;
    String ?lastName;
    int ?designationId;
    String? mobileNo;
    String ?email;
    String ?dob;
    String ?address;
    String ?area;
    String ?pincode;
    String ?bloodGroup;
    String ?profession;
    String ?pan;
    String ?spouceName;
    String ?profilePicUrl;
    int? meetings;
    int ?proposedById;
    String? deviceCode;
    String? fcmcode;
    int ?isActive;
     String? errorMsg;
     int? stCode;
     Errors? erros;

    MembersMaster({
        required this.id,
        required this.regNo,
        required this.firstName,
        required this.middleName,
        required this.lastName,
        required this.designationId,
        required this.mobileNo,
        required this.email,
        required this.dob,
        required this.address,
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
        required this.pincode,
        this.errorMsg,
        this.stCode,
        this.erros,
        this.isActive
    });

    factory MembersMaster.fromJson(Map<String, dynamic> json,Responce res) {
      if(res.resCode! >= 200 && res.resCode! <=210){
          return  MembersMaster(
        id: json["id"],
        regNo: json["regNo"],
        firstName: json["firstName"],
        middleName: json["middleName"],
        lastName: json["lastName"],
        designationId: json["designationId"],
        mobileNo: json["mobileNo"],
        email: json["email"],
        dob: json["dob"],
        address: json["address"],
        area: json["area"],
        bloodGroup: json["bloodGroup"],
        profession: json["profession"],
        pan: json["pan"],
        spouceName: json["spouceName"],
        profilePicUrl: json["profilePicUrl"],
        meetings: json["meetings"],
        proposedById: json["proposedById"],
        deviceCode: json["deviceCode"],
        fcmcode: json["fcmcode"],
        pincode: json["pincode"],
        isActive: json["isActive"],
        errorMsg: res.responceBody!,
      stCode: res.resCode!,
      erros: null
    );
      }else{
    //  Map<String,dynamic>   errosvalue = 
        return  MembersMaster(
        id: null,
        regNo: null,
        firstName: null,
        middleName: null,
        lastName: null,
        designationId: null,
        mobileNo: null,
        email: null,
        dob: null,
        address: null,
        area: null,
        bloodGroup: null,
        profession: null,
        pan: null,
        spouceName: null,
        profilePicUrl: null,
        meetings: null,
        proposedById: null,
        deviceCode: null,
        fcmcode:null,
        pincode: null,
         errorMsg: res.responceBody!,
      stCode: res.resCode!,
    //  erros: Errors.fromJson(jsonDecode(res.responceBody!))
    );
      }
    }
    Map<String, dynamic> toJson() => {
        "id": id,
        "RegNo": regNo.toString(),
        "FirstName": firstName,
        "MiddleName": middleName,
        "LastName": lastName,
        "designationId": designationId,
        "MobileNo": mobileNo,
        "Email": email,
        "dob": dob.toString(),
        "Address": address,
        "Area": area,
        "BloodGroup": bloodGroup,
        "Profession": profession,
        "Pan": pan,
        "SpouceName": spouceName,
        "ProfilePicUrl": profilePicUrl,
        "meetings": meetings,
        "proposedById": proposedById,
        "DeviceCode": deviceCode,
        "Fcmcode": fcmcode,
        "isActive": isActive,
        "PinCode": pincode
    };

 


}
