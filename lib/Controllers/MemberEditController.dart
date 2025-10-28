// ignore_for_file: unnecessary_new

import 'dart:async';
import 'dart:developer';
import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Models/ServiceModels/PostModels/PatchDeisng.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Constant/Configuration.dart';
import '../Constant/Helper.dart';
import '../Constant/UserDetails.dart';
import '../Models/DropDown.dart';
import '../Models/ServiceModels/GetAllMembersM.dart';
// ignore: unused_import
import '../Models/ServiceModels/PostModels/NewRegPost.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';


class MemberEditCon extends ChangeNotifier {

  List<GetAllMembers> allMembers=[];
  List<GetAllMembers> filterallMembers=[];

  List<GetAllMembers> allInActiveMembers=[];
  List<GetAllMembers> filterallInActiveMembers=[];
  Config config = new Config();
  List<TextEditingController> mycontroller = List.generate(20, (i) => TextEditingController());

  String? selectedDesign;

  List<DropDownValue> designationid = [];
  List<DropDownValue> meetingTypes = [];

  TextEditingController textEditingController =  TextEditingController();
  TextEditingController textEditingController2 =  TextEditingController();


   Responce res = new Responce();

  init()async{
  resetall();
  await mapDesignationValue();
  await mapMeetingValue();
  await callApi();
  await callInactiveMember();

}
  resetall()async{
   allMembers=[];
   selectedDesign = null; 
   mycontroller =List.generate(20, (i) => TextEditingController());
   res = new Responce();
   allInActiveMembers=[];
   designationid = [];
   meetingTypes = [];
   textEditingController.clear();
   textEditingController2.clear();
   textEditingController =  TextEditingController();
   textEditingController2 = TextEditingController();
   notifyListeners();
   getToken();

  }
  
  callApi()async{
  String url = 'InnerWheel/GEtallMembersmater?DesignationId=${UserDetails.designationId}';//
   await GetAllMemModel.getValues(url).then((value) async{
    if(value.stcode! >=200 && value.stcode! <=210){
      if(value.allMembers!= null){
        // print("All members::"+value.allMembers!.toString());
      allMembers = value.allMembers!;
      filterallMembers = allMembers;
   //  await splitMembers(value.allMembers!);
     await mapdesign();
     await mapdesigninActive();
     await mapMeetingName(true);
     await mapMeetingName(false);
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
        middleText: "${value.errorMsg}"
      ).then((value) {
          Get.back();
        });
    }});
  }

  callInactiveMember()async{
    String urls = 'InnerWheel/GetInactivemembers';

    await GetAllMemModel.getValues(urls).then((value){
       if(value.stcode! >=200 && value.stcode! <=210){
         if(value.allMembers!= null){
          allInActiveMembers = value.allMembers!;
          filterallInActiveMembers = allInActiveMembers;
           notifyListeners();
         }
       }
    });
    notifyListeners();
  }


//  Future splitMembers(List<GetAllMembers> members)async{
//     for(int i=0; i< members.length; i++){
//       if(members[i].isactive == true){
//         allMembers.add(members[i]);
//       }else if(members[i].isactive == false)
//       {
//         allInActiveMembers.add(members[i]);
//       }
//     }

//    filterallMembers = allMembers;
//    filterallInActiveMembers = allInActiveMembers;
//    notifyListeners();
//   }

  getToken()async{
    //  res = await GetJWTTokenS.callApi();
    // Timer.periodic(Duration(minutes: 30), (timer) async{
    //    res = await GetJWTTokenS.callApi();
    // });
    }

    Future  mapdesign()async{
    for(int i=0; i<allMembers.length; i++){
    allMembers[i].designationName = design(allMembers[i].designationId);
    }
    filterallMembers = allMembers;
    notifyListeners();
  }

    Future  mapdesigninActive()async{
    for(int i=0; i<allInActiveMembers.length; i++){
    allInActiveMembers[i].designationName = design (allInActiveMembers[i].designationId);
    }
    filterallInActiveMembers = allInActiveMembers;
    notifyListeners();
  }

    Future  mapMeetingName(bool inActive)async{
      if(inActive == true){
           for(int i=0; i<allInActiveMembers.length; i++){
    allInActiveMembers[i].meetingName = meeting (allInActiveMembers[i].meetings);
    }
    filterallInActiveMembers = allInActiveMembers;
      }
      else{
   for(int i=0; i<allMembers.length; i++){
    allMembers[i].meetingName = meeting (allMembers[i].meetings);
    }
    filterallMembers = allMembers;
      }
 
    notifyListeners();
  }

   int getdesgId(String val){
    for(int i=0; i<designationid.length; i++){
      if(val == designationid[i].value){
        return designationid[i].code;
      }
    }
    return -1;
  }

     int getMeetingId(String val){
    for(int i=0; i<meetingTypes.length; i++){
      if(val == meetingTypes[i].value){
        return meetingTypes[i].code;
      }
    }
    return -1;
  }

  changeActive(int ind){
    if(filterallMembers[ind].isactive == true){
    filterallMembers[ind].isactive = false;
    }else if(filterallMembers[ind].isactive == false){
    filterallMembers[ind].isactive = true;
    }else if(filterallMembers[ind].isactive == null){
    filterallMembers[ind].isactive = false;
    }
    //filterallMembers = allMembers;
    editpostValues(filterallMembers[ind]);
    notifyListeners();
  }

   changeInActive(int ind){
    if(filterallInActiveMembers[ind].isactive == true){
    filterallInActiveMembers[ind].isactive = false;
    }else if(filterallInActiveMembers[ind].isactive == false){
    filterallInActiveMembers[ind].isactive = true;
    }else if(filterallInActiveMembers[ind].isactive == null){
    filterallInActiveMembers[ind].isactive = false;
    }
   // filterallInActiveMembers = allInActiveMembers;
    editpostValues(filterallInActiveMembers[ind]);
    notifyListeners();
  }

   String design(int id){
    String res = '';
    for(int i=0; i<Default.designationdata.length; i++ ){
      if(id == Default.designationdata[i].id){
        return res = Default.designationdata[i].designation;
      }
    }
  return res;
  }

   String meeting(int id){
     String res = '';
    for(int i=0; i<Default.meetingData .length; i++ ){
      if(id == Default.meetingData[i].id){
        return res = Default.meetingData[i].meetingDescription;
      }
    }
  return res;
    }


    void mapData(GetAllMembers members) {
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
    mycontroller[15].text = members.proposedById.toString();
    notifyListeners();
  }

     filterList(String v) {
    if (v.isNotEmpty) {
      filterallMembers = allMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName .toLowerCase().contains(v.toLowerCase()) 
              ||
              e.designation.toLowerCase().contains(v.toLowerCase())
              // e.email .toLowerCase().contains(v.toLowerCase()) ||
              // e.mobileNo .toLowerCase().contains(v.toLowerCase()
              // )
              )
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterallMembers = allMembers;
      notifyListeners();
    }
  }

      filterListinc(String v) {
    if (v.isNotEmpty) {
      filterallInActiveMembers = allInActiveMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName .toLowerCase().contains(v.toLowerCase()) ||
              e.profession .toLowerCase().contains(v.toLowerCase()) ||
              e.email .toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo .toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
       filterallInActiveMembers = allInActiveMembers;
      notifyListeners();
    }
  }

/// edit active desig id
/// 
 //post edit

  Future editpostValues(GetAllMembers selectedMember)async{

  int proposedID =  (await HelperFunctions.getCreatedBYID())??0;
    // MembersMaster members = new MembersMaster(
    // id: selectedMember.id, regNo: selectedMember.regNo.toString(),
    //  firstName: selectedMember.firstName, 
    // middleName: '', lastName:selectedMember.lastName, 
    // designationId: getdesgId(selectedMember.designationName!), 
    // mobileNo: selectedMember.mobileNo, 
    // email: selectedMember.email, 
    // dob: selectedMember.dob, 
    // address:selectedMember.address, 
    // area: selectedMember.area, 
    // bloodGroup: selectedMember.bloodGroup, 
    // profession: selectedMember.profession,  
    // pan: selectedMember.pan, 
    // spouceName: selectedMember.spouceName, 
    // profilePicUrl: selectedMember.profilePicUrl, 
    // meetings: getMeetingId(selectedMember.meetingName!),//1mycontroller[2].text, 
    // proposedById:proposedID ,
    // deviceCode: selectedMember.deviceCode, 
    // fcmcode: selectedMember.fcmcode,
    // pincode: selectedMember.pincode,
    // isActive: selectedMember.isactive == true?1:0
    // );

    PatchDesign design = PatchDesign(
      designationId: selectedMember.designationName!=null && 
      selectedMember.designationName!="null" && 
      selectedMember.designationName!.isNotEmpty?getdesgId(selectedMember.designationName!):
      getdesgId(selectedMember.designation), 
      meetings:selectedMember.meetingName!=null && 
      selectedMember.meetingName!="null" && 
      selectedMember.meetingName!.isNotEmpty?
       getMeetingId(selectedMember.meetingName!):selectedMember.meetings, 
      isActive:  selectedMember.isactive == true?1:-2);

  String meth = 'InnerWheel/patchmember/${selectedMember.id}';
     log("message::"+res.responceBody.toString());
  await  PatchDesign.putValues(meth, UserDetails.token,design).then((value) {
    if(value.resCode! >= 200 && value.resCode! <= 210 ){
      init();
    }
  });
  }

  void designationChoosed(String selectName,int i) {
    allMembers[i].designationName = selectName;
     filterallMembers = allMembers;
     log("filterallMembers::"+filterallMembers.length.toString());
    notifyListeners();
    editpostValues(filterallMembers[i]);
  }  

    void designationInActiveChoosed(String selectName,int i) {
    allInActiveMembers[i].designationName = selectName;
     filterallInActiveMembers = allInActiveMembers;
    notifyListeners();
    editpostValues(filterallInActiveMembers[i]);
  }     

//  map designation values

 Future  mapDesignationValue()async{
  for(int i=0; i<Default.designationdata.length; i++){
    designationid.add(DropDownValue(
      code: Default.designationdata[i].id, 
      value: Default.designationdata[i].designation
      ));
  }
    notifyListeners();
  }

  Future mapMeetingValue()async{
    for(int i=0; i<Default.meetingData.length; i++){
      meetingTypes.add(
        DropDownValue(
          code: Default.meetingData[i].id,
         value: Default.meetingData[i].meetingDescription
         ));
    }
  }

    void meetingtypeActiveChoosed(String selectName,int i) {
    allMembers[i].meetingName = selectName;
     filterallMembers = allMembers;
    notifyListeners();
    editpostValues(filterallMembers[i]);
  }  

   void meetingtypeInActiveChoosed(String selectName,int i) {
    allInActiveMembers[i].meetingName = selectName;
     filterallInActiveMembers = allInActiveMembers;
    notifyListeners();
    editpostValues(filterallInActiveMembers[i]);
  }   
}