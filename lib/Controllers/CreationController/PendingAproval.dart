import 'dart:developer';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/PutModel/PendingAprovalModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Models/DropDown.dart';
import '../../Models/ServiceModels/GetAllMembersM.dart';
import '../../Models/ServiceModels/PostModels/PatchDeisng.dart';
import '../../Models/ServiceModels/ResPonceModel.dart';
import '../../Service/GetJWTToken.dart';

class PendingAprovalCon extends ChangeNotifier {
  List<GetAllMembers> allMembers = [];
  List<GetAllMembers> filterallMembers = [];
  List<GetAllMembers> approvedMembers = [];
  List<GetAllMembers> filterapprovedMembers = [];
  List<GetAllMembers> get getallMembers => allMembers;
  List<GetAllMembers> rejectedMembers = [];
  List<GetAllMembers> filterRejectedAllMembers = [];

  List<GetAllMembers> inactiveMembers = [];
  List<GetAllMembers> filterinactiveMembers = [];
  Config config = new Config();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());

  bool isclickedApprove = false;
  bool isclickedreject = false;

  bool isactiveBtn = false;

  String respMsg = '';
  int apicalled = 0;

  String approvalsMsg = '';
  String rejectedMsg = '';
  String approvedMemMsg = '';
  String inactiveMemMsg = '';

  TextEditingController textEditingController1 = TextEditingController();

  TextEditingController textEditingController2 = TextEditingController();
  TextEditingController textEditingController3 = TextEditingController();
  TextEditingController textEditingController4 = TextEditingController();

  init() async {
    resetall();
    await callApi();
    await callRejectedApi();
    await callApprovedApi();
    await callInactiveApi();
  }

  resetall() async {
    allMembers = [];
    mycontroller = List.generate(20, (i) => TextEditingController());
    isclickedApprove = false;
    isclickedreject = false;
    respMsg = '';
    apicalled = 0;
    rejectedMembers = [];
    filterRejectedAllMembers = [];
    approvalsMsg = '';
    rejectedMsg = '';
    isactiveBtn = false;
    inactiveMemMsg = '';
    textEditingController1 = TextEditingController();
   textEditingController2 = TextEditingController();
   textEditingController3 = TextEditingController();
   textEditingController4 = TextEditingController();
    notifyListeners();
  }

  String design(int id) {
    String iddes = '';
    for (int i = 0; i < Default.designationdata.length; i++) {
      if (Default.designationdata[i].id == id) {
        iddes = Default.designationdata[i].designation;
      }
    }
    return iddes;
  }

  String meeting(int id) {
    for (int i = 0; i < Default.meetingData.length; i++) {
      if (id == Default.meetingData[i].id) {
        return Default.meetingData[i].meetingDescription;
      }
    }
    return '';
  }

  void mapData(GetAllMembers members) {
    mycontroller[0].text = members.regNo.toString();
    mycontroller[1].text = members.firstName;
    mycontroller[2].text = members.lastName;
    mycontroller[3].text = design(members.designationId);
    mycontroller[4].text = members.mobileNo;
    mycontroller[5].text = members.email;
    mycontroller[6].text = config.alignDateT(members.dob);
    mycontroller[7].text = members.address;
    mycontroller[8].text = members.area;
    mycontroller[9].text = members.pincode; //pincode
    mycontroller[10].text = members.bloodGroup;
    mycontroller[11].text = members.profession;
    mycontroller[12].text = members.pan;
    mycontroller[13].text = members.spouceName;
    mycontroller[14].text = meeting(members.meetings); //meeting type
    mycontroller[15].text = members.proposedById.toString();
    notifyListeners();
  }

  mapMemberDetails(GetAllMembers members){   //Address: Address Line 2: 
   String data = "Name\n${members.firstName} ${members.lastName}\n\nEmail\n${members.email}\n\nPhone Number\n${members.mobileNo}\n\nAddress\n${members.address}\n${members.address2}\nCity: ${members.area}\nPin Code: ${members.pincode}\n\nDate of Birth\n${config.alignDateT(members.dob)}\n\nBlood Group\n${members.bloodGroup}\n\n\Education Qualification\n${members.educationQualification}\n\nProfession\n${members.profession}\n\nMembership in Other Clubs\n${members.memberShipInOtherClubs}\n\nHusband Name\n${members.spouceName}\n\nSelf Introduction\n${members.selfIntroduction}\n\nIntroduced by\n${members.proposedMember}\n\nPan Number\n${members.pan}";
    mycontroller[16].text = data;
    notifyListeners();
  }

  filterList(String v) {
    if (v.isNotEmpty) {
      filterallMembers = allMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName.toLowerCase().contains(v.toLowerCase()) ||
              e.profession.toLowerCase().contains(v.toLowerCase()) ||
              e.email.toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterallMembers = allMembers;
      notifyListeners();
    }
  }

  filterApprovedList(String v) {
    if (v.isNotEmpty) {
      filterapprovedMembers = approvedMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName.toLowerCase().contains(v.toLowerCase()) ||
              e.profession.toLowerCase().contains(v.toLowerCase()) ||
              e.email.toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterapprovedMembers = approvedMembers;
      notifyListeners();
    }
  }

  filterListReject(String v) {
    if (v.isNotEmpty) {
      filterRejectedAllMembers = rejectedMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName.toLowerCase().contains(v.toLowerCase()) ||
              e.profession.toLowerCase().contains(v.toLowerCase()) ||
              e.email.toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterRejectedAllMembers = rejectedMembers;
      notifyListeners();
    }
  }

   filterListInActive(String v) {
    if (v.isNotEmpty) {
      filterinactiveMembers = inactiveMembers
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName.toLowerCase().contains(v.toLowerCase()) ||
              e.profession.toLowerCase().contains(v.toLowerCase()) ||
              e.email.toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterinactiveMembers = inactiveMembers;
      notifyListeners();
    }
  }

  // apis

  Future callApi() async {
    String url = 'InnerWheel/GetPendingMembers';
    await GetAllMemModel.getValues(url).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.allMembers != null && value.allMembers!.isNotEmpty) {
          log("datta: ${value.allMembers![0].address}");
          allMembers = value.allMembers!;
          filterallMembers = allMembers;
          respMsg = '';
          apicalled = apicalled + 1;
          notifyListeners();
        } else {
          apicalled = apicalled + 1;
          approvalsMsg = 'No members for approvals';
          //   respMsg= 'No data';
          //    Get.defaultDialog(
          //   title: 'Alert',
          //   middleText: 'No pending data..!!'
          // ).then((value) {
          //   Get.back();
          // });
        }
      }
      // else{
      //   respMsg= '';
      //   Get.defaultDialog(
      //     title: 'Alert',
      //     middleText: 'Something went wrong..!!'
      //   ).then((value) {
      //     Get.back();
      //   });
      // }
      notifyListeners();
    });
  }

  /// Approved data
  Future callApprovedApi() async {
    String url = 'InnerWheel/Getapprovedmembers';
    await GetAllMemModel.getValues(url).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.allMembers != null && value.allMembers!.isNotEmpty) {
          approvedMembers = value.allMembers!;
          filterapprovedMembers = approvedMembers;
          respMsg = '';
          apicalled = apicalled + 1;
          notifyListeners();
        } else {
          apicalled = apicalled + 1;
          approvedMemMsg = 'No members are approved';
        }
      }
      notifyListeners();
    });
  }

  // rejected api nnerWheel/Getrejectmembers?

  Future callRejectedApi() async {
    String url = 'InnerWheel/Getrejectmembers?';
    await GetAllMemModel.getValues(url).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.allMembers != null && value.allMembers!.isNotEmpty) {
          log("datta: ${value.allMembers![0].address}");
          rejectedMembers = value.allMembers!;
          filterRejectedAllMembers = rejectedMembers;
          respMsg = '';
          apicalled = apicalled + 1;
          notifyListeners();
        } else {
          apicalled = apicalled + 1;
          rejectedMsg = 'No rejected members';
          //   respMsg= 'No data';
          //    Get.defaultDialog(
          //   title: 'Alert',
          //   middleText: 'No pending data..!!'
          // ).then((value) {
          //   Get.back();
          // });
        }
      } else {
        respMsg = '';
        Get.defaultDialog(
                title: 'Alert', middleText: 'Something went wrong..!!')
            .then((value) {
          Get.back();
        });
      }
      notifyListeners();
    });
  }

  callInactiveApi()async{
    String url = 'InnerWheel/GetInactivemembers?';
    await GetAllMemModel.getValues(url).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.allMembers != null && value.allMembers!.isNotEmpty) {
          log("datta: ${value.allMembers![0].address}");
          inactiveMembers = value.allMembers!;
          filterinactiveMembers = inactiveMembers;
          inactiveMemMsg = '';
          apicalled = apicalled + 1;
          notifyListeners();
        } else {
          apicalled = apicalled + 1;
          inactiveMemMsg = 'No Inactive members';
          //   respMsg= 'No data';
          //    Get.defaultDialog(
          //   title: 'Alert',
          //   middleText: 'No pending data..!!'
          // ).then((value) {
          //   Get.back();
          // });
        }
      } else {
        inactiveMemMsg = '';
        Get.defaultDialog(
                title: 'Alert', middleText: 'Something went wrong..!!')
            .then((value) {
          Get.back();
        });
      }
      notifyListeners();
    });
  }

  approveapi(int regno) async {
    isclickedApprove = true;
    notifyListeners();
    String meth = 'InnerWheel/MemberApproval?Id=$regno&status=2';
    await PutMembers.getValues(meth).then((value) {
      isclickedApprove = false;
      isclickedreject = false;
      notifyListeners();
      if (value.stCode! >= 200 && value.stCode! <= 210) {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Successfully Approved..!!',
        ).then((value) async {
          Get.back();
          allMembers.clear();
          filterallMembers.clear();
          await callApi();
        });
      } else {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Try again..!!',
        ).then((value) {});
      }
    });
  }

  rejectapi(int regno) async {
    isclickedreject = true;
    notifyListeners();
    String meth = 'InnerWheel/MemberApproval?Id=$regno&status=-1';
    await PutMembers.getValues(meth).then((value) async {
      isclickedApprove = false;
      isclickedreject = false;
      notifyListeners();
      if (value.stCode! >= 200 && value.stCode! <= 210) {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Successfully Rejected..!!',
        ).then((value) async {
          Get.back();
          allMembers.clear();
          filterallMembers.clear();
          await callApi();
        });
      } else {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Try again..!!',
        ).then((value) {});
      }
    });
  }


  /// inactive to Active
  /// 
  activeUser(GetAllMembers selectedMember)async{
        PatchDesign design = PatchDesign(
      designationId: selectedMember.designationName!=null && 
      selectedMember.designationName!="null" && 
      selectedMember.designationName!.isNotEmpty?getdesgId(selectedMember.designationName!):
      getdesgId(selectedMember.designation), 
      meetings:selectedMember.meetingName!=null && 
      selectedMember.meetingName!="null" && 
      selectedMember.meetingName!.isNotEmpty?
       getMeetingId(selectedMember.meetingName!):selectedMember.meetings, 
      isActive: 0);

  String meth = 'InnerWheel/patchmember/${selectedMember.id}';
  // Responce    res = await GetJWTTokenS.callApi();
  await  PatchDesign.putValues(meth, UserDetails.token,design).then((value) {
    if(value.resCode! >= 200 && value.resCode! <= 210 ){
      Get.back();
      init();
    }
  });
  }


     int getdesgId(String val){
    for(int i=0; i<Default.designationdata .length; i++){
      if(val == Default.designationdata[i].designation){
        return Default.designationdata[i].id;
      }
    }
    return -1;
  }

     int getMeetingId(String val){
    for(int i=0; i<Default.meetingData .length; i++){
      if(val == Default.meetingData[i].meetingDescription){
        return Default.meetingData[i].id;
      }
    }
    return -1;
  }
}
