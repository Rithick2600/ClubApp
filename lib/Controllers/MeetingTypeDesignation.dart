import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/MeetingTypeDesg/MeetingTypeDesig.dart';
import 'package:clubapp/Pages/MeetingTypeByDesignation/Widgets/MeetingTypeDialog.dart';
import 'package:clubapp/Service/PutByURl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Constant/Default.dart';
import '../Models/DropDown.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';

class MeetingTypeDesignation extends ChangeNotifier
{

 List<GetAllDesignMeeting> meetingDesign =[];
  String? selectedMeeting;

 List<DropDownValue>  meetingtypeValue = [];
  init(){
    clearData();
    mapMeetingsValue();
    callApi();
  }

  clearData(){
    meetingDesign = [];
  }

  callApi()async{
    String meth = 'InnerWheel/GetMeetingTypes';
    await  MeetingTypeDetailsApi.getValues(meth).then((value) async{
      if(value.stcode! >= 200 && value.stcode! <= 210 ){
        value.Projectlist;
        meetingDesign = value.Projectlist!;
     // await  convertData(value.Projectlist!);
     //  await getIDtoValues();
       notifyListeners();
      }else{
        Get.defaultDialog(
          title: '',
          middleText: ''
        );
      }
    });
  }

   Future  mapMeetingsValue()async{
    meetingtypeValue = [];
   for(int i=0; i<Default.meetingData .length; i++){
    meetingtypeValue.add(DropDownValue(
      code: Default.meetingData[i].id, 
      value: Default.meetingData[i].meetingDescription
      ));
  }
    notifyListeners();
  }

  updateMeetingtypeByDesg(int desig, int meedting)async{
    String meth = 'InnerWheel/UpdateMeetingType?designationId=${desig}&MeetingType=${meedting}';
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
   await ServicePutBodyByUrl.callApi(meth, UserDetails.token).then((value) {
      if(value.resCode!>= 200 && value.resCode!<=210){
        
      }else{

      }
    });
  }

  void changeMeetingType(int design, String nameOfMeet, ind) {
    meetingDesign[ind].meetingDescription = nameOfMeet;
    int meetingID = getMeetingID(nameOfMeet);
    updateMeetingtypeByDesg(design,meetingID);
    notifyListeners();
  }

 int  getMeetingID(String nameOfMeet){
    int res =0;
    for(int i=0; i<Default.meetingData .length; i++){
      if(nameOfMeet == Default.meetingData[i].meetingDescription){
        return res = Default.meetingData[i].id;
      }
    }
    return res;
  }
//  Future convertData(List<List<MeetingTypeDetails>> Projectlist)async{
//     for(int i=0; i<Projectlist.length; i++){
//       for(int j=0; j<Projectlist[i].length; j++){
//         meetingDesign.add(
//           MeetingTypeDetails(
//             designationId: Projectlist[i][j].designationId, 
//             meetings: Projectlist[i][j].meetings
//             )
//         );

//       }
//     }
//   await getIDtoValues();
//   }

//  Future getIDtoValues()async{
//     for(int i=0; i<meetingDesign.length; i++){
//     meetingDesign[i].designationName =  getDesignationName(meetingDesign[i].designationId);
//     meetingDesign[i].meetingName =  getMeetingName(meetingDesign[i].meetings);
//     }
//     meetingDesign;
//   }


  // String getDesignationName(int id){
  //   String data = '';
  //   for(int i=0; i<Default.designationdata.length; i++){
  //     if(Default.designationdata[i].id == id){
  //       data =   Default.designationdata[i].designation;
  //     }
  //   }
  //   return data ;
  // }

  //  NewRegCon regcon = NewRegCon();
  //   String getMeetingName(int id){
  //   String data = '';
  //   for(int i=0; i<regcon.meetingList.length; i++){
  //     if(regcon.meetingList[i].code == id){
  //       data =   regcon.meetingList[i].value;
  //     }
  //   }
  //   return data ;
  // }


  // ? *** NEW CHANGES ***

  choosedMeetingType(int index,List<MeetingSelection> data){
     meetingDesign[index].meetingDescription = '';
    for(int i=0; i<data.length; i++){
      if(data[i].selection == 1){
        if(i==data.length-1){
    meetingDesign[index].meetingDescription = meetingDesign[index].meetingDescription + data[i].meetingName;

        }else{
    meetingDesign[index].meetingDescription = meetingDesign[index].meetingDescription + data[i].meetingName+', ';
        }
      } 
    }

    notifyListeners();
    Get.back();
  }

}