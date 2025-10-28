// ignore_for_file: unnecessary_new

import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:clubapp/Service/FileUpload2.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'package:clubapp/Service/ServiceDelete.dart';
import 'package:clubapp/Service/ServicePatch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../Models/ServiceModels/GetAllMembersM.dart';

class MembersCon extends ChangeNotifier
{
  List<GetAllMembers> allMembers=[];
  List<GetAllMembers> filterallMembers=[];
  List<GetAllMembers> get getallMembers =>  allMembers;
  Config config = new Config();
  List<TextEditingController> mycontroller =
  List.generate(25, (i) => TextEditingController());
  GetAllMembers? selectedMember;
  init()async{
  resetall();
  await callApi();
  }

   Future swipeRefreshIndiactor()async {
   init();
  }

  resetall()async{
   allMembers=[];
   mycontroller =
      List.generate(25, (i) => TextEditingController());
     selectedMember = null;
     file;
 apicalledPic = false;
 profilePicchanged = false;
      notifyListeners();
  }


  callApi()async{
  String url = 'InnerWheel/GEtallMembersmater';
   await GetAllMemModel.getValues(url).then((value) {
    if(value.stcode! >=200 && value.stcode! <=210){
      if(value.allMembers!= null){
      log("datta: ${value.allMembers![0].address}");
      allMembers = value.allMembers!;
      filterallMembers = allMembers;
      notifyListeners();
      }else{
        Get.defaultDialog(
          title: "Alert",
        middleText: "No data found..!!"
        ).then((value) {
          Get.back();
        });
      }
    }
    else{
      Get.defaultDialog(
        title: "Alert",
        middleText:'Server not responding try after some time..!!' //"${value.errorMsg}"
      ).then((value) {
          Get.back();
        });
    }});
  }

   String design(int id){
    String   iddes = '';
    for(int i=0; i<Default.designationdata.length; i++){
      if(Default.designationdata[i].id == id){
           iddes = Default.designationdata[i].designation;
      }
    }
     return iddes;
  }

   String meeting(int id){
 for (int i = 0; i < Default.meetingData.length; i++) {
      if (id == Default.meetingData[i].id) {
        return Default.meetingData[i].meetingDescription;
      }
    }
    return '';
  }

  void mapData(GetAllMembers members) {
    selectedMember = members;
    mycontroller[0].text = members.regNo.toString();
    mycontroller[1].text = members.firstName;
    mycontroller[2].text = members.lastName;
    mycontroller[3].text = design(members.designationId);//members.designation;
    mycontroller[4].text = members.mobileNo;
    mycontroller[5].text = members.email;
    mycontroller[6].text = config.alignDateT( members.dob);
    mycontroller[7].text = members.address;
    mycontroller[8].text = members.area;
    mycontroller[9].text = members.pincode;//pincode
    mycontroller[10].text = members.bloodGroup;
    mycontroller[11].text = members.profession;
    mycontroller[12].text = members.pan;
    mycontroller[13].text = members.spouceName;
    mycontroller[14].text = meeting(members.meetings);//meeting type
    mycontroller[15].text = members.proposedMember .toString();
    mycontroller[16].text = members.educationQualification .toString();
    mycontroller[17].text = members.memberShipInOtherClubs .toString();
    mycontroller[18].text = members.selfIntroduction .toString();
    mycontroller[19].text = members.panPicURL.toString();
    mycontroller[20].text =members.address2;
    notifyListeners();
  }

   filterList(String v) {
    if (v.isNotEmpty) {
      filterallMembers = allMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
           //   e.lastName .toLowerCase().contains(v.toLowerCase()) ||
           //   e.profession .toLowerCase().contains(v.toLowerCase()) ||
              e.month .toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo .toLowerCase().contains(v.toLowerCase())||
              e.designation.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterallMembers = allMembers;
      notifyListeners();
    }
  }

  void deleteDesign(String api) async {
      String meth  = 'InnerWheel/$api';
     //';
     Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
     await ServiceDelete.callApi(meth, UserDetails.token).then((value) {
      notifyListeners();
      Get.back();
       init();
     });
  }

    mapMemberDetails(GetAllMembers members){   //Address: Address Line 2: 
  //  String data = 
  //  "Name\n${members.firstName} ${members.lastName}\n\nEmail\n${members.email}\n\nPhone Number\n${members.mobileNo}\n\nAddress\n${members.address}\n${members.address2}\nCity: ${members.area}\nPin Code: ${members.pincode}\n\nDate of Birth\n${config.alignDateT(members.dob)}\n\nBlood Group\n${members.bloodGroup}\n\n\Education Qualification\n${members.educationQualification}\n\nProfession\n${members.profession}\n\nMembership in Other Clubs\n${members.memberShipInOtherClubs}\n\nHusband Name\n${members.spouceName}\n\nSelf Introduction\n${members.selfIntroduction}\n\nIntroduced by\n${members.proposedMember}\n\nPan Number\n${members.pan}";
   String data = "Name\n${members.firstName} ${members.lastName}\n\nEmail\n${members.email}\n\nPhone Number\n${members.mobileNo}\n\nAddress\n${members.address}\n${members.address2}\nCity: ${members.area}\nPin Code: ${members.pincode}\n\nDate of Birth\n${Config.getDOB(members.dob)}";
    mycontroller[1].text = data;
    notifyListeners();
  }
File ?file;
bool apicalledPic = false;
bool profilePicchanged = false;


   Future imagetoBinary(ImageSource source) async {
    if (Platform.isIOS) {
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      file = File(image.path);
      callProfileApi();
      notifyListeners();
    } else if (Platform.isAndroid) {
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      file = File(image.path);
      callProfileApi();
      notifyListeners();
    }
  }

  callProfileApi()async{
    apicalledPic = true;
    profilePicchanged = false;
    notifyListeners();
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
     String urlProfilePic = await fileUpload(UserDetails.token, this.file!);
     if(urlProfilePic == ''){
      apicalledPic = false;
      notifyListeners();
     Get.defaultDialog(
              title: 'Try again',
              middleText: "Something went wrong"
            );
    return;
   }

   String url = 'InnerWheel/UpdateMemberprofilePic?MemberId=${UserDetails.memberId}&ProfilePicurl=${urlProfilePic}';

   await ServicePatch.callApi(url, res.responceBody!).then((value) {
    if(value.resCode!>= 200 && value.resCode!<=210){
       apicalledPic = false;
       profilePicchanged = true;
      notifyListeners();
     Get.defaultDialog(
              title: 'Success',
              middleText: "Profile picture successfully changed..!!"
            ).then((value) {
              Get.back();
              init();
            });
    }else{
       apicalledPic = false;
      notifyListeners();
     Get.defaultDialog(
              title: 'Try again',
              middleText: "Server not responding try again after some time..!!"
            );
    return;
    }
   });
  }

  // File upload
      Future<String>  fileUpload(String token, File image )async{
    String  result ='';
      await FileUpLoadApi.filesend(image,token,'UploadProfilePic').then((valueres){
        if(valueres.resCode!>=200 && valueres.resCode! <=210){
        result = valueres.responceBody!;
        }else{
          apicalledPic = false;
          notifyListeners();
          Get.defaultDialog(
            title: 'Try again...!!!',
            middleText: '${valueres.responceBody}'
          ).then((value){

          });
        }
      });
  return result;
    }
}