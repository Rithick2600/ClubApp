// ignore_for_file: annotate_overrides, unnecessary_new
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/AttendanvceChhoGet.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/FoodChsGet.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/GetAllCmtMeeting.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/GetMeetingsDetails.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/PostFoodChoosed.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/PostMeetingCmt.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/PostMeetingview.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Constant/UserDetails.dart';
import '../Models/ServiceModels/GetMeettings/AttendanceChosdPost.dart';
import '../Models/ServiceModels/GetMeettings/GetMeetings.dart';
import '../Models/comment.dart';
import '../Pages/Meetings/Screens/MeetingsDetails.dart';
import '../Widgets/photo_Network_page.dart';

class MeetingCon extends ChangeNotifier {
  TextEditingController editYourComment = TextEditingController();
  TextEditingController searchTxtCont = new TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  List<String> atteningList = []; //'Attending', 'Not Attending'
  String? selectedattenDance;
  List<String> foodList = [];
  String? selectedFood;
  Config config = new Config();
  List<MeetingByPidm> meetinglist = [];
  List<MeetingByPidm> filtermeetinglist = [];
  Comment? cm;

  bool cmtapicalled = false;

  MeetingByPidm? selectedMeeting;

  List<GetMeetingAllCmt> allCmts = [];
  GetMeetingAllCmt? lastcmd;

  bool cmdApicall = false;

  List<MeetingMerge> meetingMergedata =[];
  List<MeetingMerge> filtermeetingMergedata =[];

   AttendCounts ?attendCounts;
   List<Memberlist> memberlist = [];
   List<Memberlist> filtermemberlist = [];

    
  restAll() async {
    selectedattenDance = null;
    selectedFood = null;
    meetinglist = [];
    config = new Config();
    selectedMeeting = null;
    cmtapicalled = false;
    allCmts = [];
    lastcmd = null;
    cmdApicall = false;
    attendCounts = null;
    memberlist = [];
    // super.restetAll();
    notifyListeners();
    await callMeetingListApi();
  }

    Future swipeRefreshIndiactor()async {
    restAll();
  }

  choosedAttending(String selected) {
    selectedattenDance = selected;
    if(selectedattenDance == "ATTENDING"){
      if(foodList.length==1){
      selectedFood = foodList.first;
      choosedFoodApi();
    }
    }
    
     choosedAttendanceApi();

  }

  choosedFood(String selected) {
    selectedFood = selected;
    choosedFoodApi();
  }

  /// apis
  Future callMeetingListApi() async {
    String meth =
        'InnerWheel/GEtallMeetingMaster?PeriodId=${UserDetails.periodID}&MemberId=${UserDetails.memberId}';
    await MeetingGetApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if(value.Projectlist!=null){
           meetinglist = value.Projectlist!;
        filtermeetinglist = meetinglist;
          selectedMeeting = meetinglist.first;
         // mergeMeeting();
        notifyListeners();
        }else{
          Get.defaultDialog(title: "Alert", middleText: 'No data found')
              .then((value) => Get.back());
        }
       

        //  selectedMeeting = new MeetingByPidm(
        //   meetingMaster: meetingMaster,
        //   periodId: periodId, title: title,
        //   createdBy: createdBy, description: description,
        //   createdOn: createdOn, meetingUrl: meetingUrl,
        //   meetingType: meetingType, venue: venue,
        //   meetingTs: meetingTs, lastDtToReg: lastDtToReg,
        //   theme: theme, meetingLikescount: meetingLikescount,
        //   meetingCmdCount: meetingCmdCount, createdByName:
        //   createdByName, meetingMediaMaps: meetingMediaMaps)
      
      } else {
        Get.defaultDialog(
          title: "Alert",
          middleText: 'Server not responding try after some time..!!').then((value) {
          Get.back();
        });
      }
    });
  }

   mergeMeeting(){
    meetingMergedata = [];
    for(int i=0; i<meetinglist.length; i++){
      List<MeetingByPidm> dataB =[];
      int ishave = checkAlreadyHaveData(meetinglist[i].title);
      if(ishave == -1){
        if(meetinglist[i].memetingviewed == false){
          dataB.add(meetinglist[i]);
      meetingMergedata.add(MeetingMerge(
        mergedData: dataB,
        title: meetinglist[i].title, isUnseen: true));
        }else{
          dataB.add(meetinglist[i]);
      meetingMergedata.add(MeetingMerge(
        mergedData: dataB,
        title: meetinglist[i].title, isUnseen: false));
        }}else{
        if(meetinglist[i].memetingviewed == false){
      meetingMergedata[ishave].mergedData.add(meetinglist[i]);
  meetingMergedata[ishave].isUnseen = true;
        }else{
      meetingMergedata[ishave].mergedData.add(meetinglist[i]);
  meetingMergedata[ishave].isUnseen = false;
        }}}
    filtermeetingMergedata = meetingMergedata;
    //  log("BookMerge: ${meetingMergedata.toString()}");
    // log("mesage: ${meetingMergedata.length}");
  }

   int checkAlreadyHaveData(String title){
    if(meetingMergedata.isEmpty){
      return -1;
    }else{
      for(int i=0; i<meetingMergedata.length; i++){
          if(title == meetingMergedata[i].title){
            return i;
          }
      }
    }
    return -1;
  }



  getAllCmt() async {}

  callPostLikeApi() async {
    MeetingsPostLike postview = MeetingsPostLike(
        id: 0,
        meetingId: selectedMeeting!.meetingMaster,
        memberId: UserDetails.memberId,
        likedOn: config.currentDateTimeWithTS());

    String meth = 'InnerWheel/PostMeetinglikes';
    await MeetingsPostLike.getValues(meth, postview);
  }

  callPostCmt() async {
    if (formkey.currentState!.validate()) {
      cmtapicalled = true;
      notifyListeners();
      MeetingsPostComment cmt = MeetingsPostComment(
          id: 0,
          meetingId: selectedMeeting!.meetingMaster,
          memberId: UserDetails.memberId,
          comments: editYourComment.text,
          sentTs: config.currentDateTimeWithTS(),
          replyToCommentId: 0);
      // Responce res = await GetJWTTokenS.callApi();
      String meth = 'InnerWheel/postMeetingCmd';

      MeetingsPostComment.getValues(meth, UserDetails.token, cmt).then((value) {
        cmtapicalled = false;
        notifyListeners();
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          editYourComment.clear();
          //  await  refrreshCmtApi();
          Get.defaultDialog(
                  title: 'Success',
                  middleText: 'Coment Successfully Posted..!!')
              .then((value) {
            allCmts.clear();
            lastcmd = null;
            callGetcmtApi(selectedMeeting!.meetingMaster);
          });
        } else {
          Get.defaultDialog(
              title: 'Alert', middleText: 'Something went wrong try again..!!');
        }
      });
    }
  }

  filterList(String v) {
    if (v.isNotEmpty) {
      filtermeetinglist = meetinglist
          .where((e) =>
              e.title.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.periodId.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.periodId.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.createdByName
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filtermeetinglist = meetinglist;
      notifyListeners();
    }
  }

    filterListMembers(String v) {
    if (v.isNotEmpty) {
      filtermemberlist = memberlist
          .where((e) =>
              e.meetingmemberlist
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
        filtermemberlist = memberlist;
      notifyListeners();
    }
  }

  void gotoDetailsPage(MeetingByPidm value) async {
    Get.to(() => MeetingsDetailsPage(titles: 'Meeting'))!.then((value) {
      selectedMeeting = null;
      // cmdApicall = false;
      // meetinglist.clear();
      // filtermeetinglist.clear();
      notifyListeners();
      // callMeetingListApi();
    });
    selectedMeeting = value;
    foodList = [];
    atteningList = []; 
    selectedFood = null; 
    selectedattenDance = null;// atteningList
    memberlist =[];
    String result = await getChoosedFoodApi();
    String resultAten = await getAttendanceChoosed();
    await callCountapi(selectedMeeting!.meetingMaster);
    attendanceFunc(resultAten);
    foodchoseFucntion(result);
    await callPostLikeApi();
    //await callGetcmtApi(selectedMeeting!.meetingMaster);
  }


  // notify

  gotoMeetingDetails(int meetID, )async{
String meth =
        'InnerWheel/GetMeetingMaster/${meetID}?MemberId=${UserDetails.memberId}';
    await MeetingGetApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if(value.Projectlist!=null){
         gotoDetailsPage(value.Projectlist![0]);
        }else{
          Get.defaultDialog(
            title: "No Data",
            middleText: '${value.errorMsg}'
          
          ).then((value) {
          Get.back();
        });
        }} else {
        Get.defaultDialog(
          title: "Alert",
          middleText: 'Something went wrong try again...!!').then((value) {
          Get.back();
        });
      }
    });
  }

  // ATTENDANCE


  attendanceFunc(String resultAten){
      if (resultAten.isEmpty) {
      atteningList =
          selectedMeeting!.meetingMemberPreferance.toUpperCase().split(",");
      notifyListeners();
    } else {
      String prefAtten = selectedMeeting!.meetingMemberPreferance.toUpperCase();
      atteningList = prefAtten.split(',');
      //  String check  =  result.toUpperCase().substring(0,3);
      //     for(String data in atenListdata){
      //       if(data.contains(check)){
      //         atteningList.add(result.toUpperCase());
      //       }else{
      //         atteningList.add(data);
      //       }
      //     }
      /// foodList.add(result.toUpperCase());
      selectedattenDance = resultAten.toUpperCase();
      notifyListeners();
    }
  }

  Future<String> getAttendanceChoosed() async {
    String meth = 'InnerWheel/GetMeetingMember/Id?MeetingId=${selectedMeeting!.meetingMaster}&memberId=${UserDetails.memberId}';
    //old url its show all members attensing and non
    //'InnerWheel/GetMeetingMember?MeetingId=${selectedMeeting!.meetingMaster}';
    String result = '';
    await AttendanceChoosedGetApi.getValues(meth).then((value) {
      if(value.stcode!>=200 && value.stcode!<=210){
         if (value.Projectlist != null) {
        result = value.Projectlist!.last.isActive == 0
            ? "NOT ATTENDING"
            : "ATTENDING";
      }
      }
    });
    return result;
  }

   choosedAttendanceApi() async {
    AttendanceChoosedPostApi postattenCh = AttendanceChoosedPostApi(
      id: 0, 
      meetingId: selectedMeeting!.meetingMaster,
      memberId: UserDetails.memberId, 
      isActive: selectedattenDance!.toUpperCase()=="ATTENDING"?1:0, 
      updatedOn: config.currentDateTimeWithTS());

    String meth = 'InnerWheel/PostMeetingMember';
    Responce res = new Responce();
   if(selectedattenDance!.toUpperCase()!="ATTENDING"){
    selectedFood = null;
   }
    // res = await GetJWTTokenS.callApi();
    await AttendanceChoosedPostApi.getValues(meth, UserDetails.token, postattenCh);
    await callCountapi(selectedMeeting!.meetingMaster);
    notifyListeners();
  }
  // FOOD CHOOSED

  foodchoseFucntion(String result) {
    if (result.isEmpty) {
      if (selectedMeeting!.meetingFoodMasters.isNotEmpty) {
        String preffood =
            selectedMeeting!.meetingFoodMasters[0].foodPreferance.toUpperCase();
        foodList = preffood.split(','); //.toString().trim()
      }
      notifyListeners();
    } else {
      String preffood =
          selectedMeeting!.meetingFoodMasters[0].foodPreferance.toUpperCase();
      List<String> foodListdata = preffood.split(',');
     // String check = result.toUpperCase().substring(0, 3);
      for (String data in foodListdata) {
        // if (data == result) {
        //   foodList.add(result.toUpperCase());
        // } else {
          foodList.add(data);
        // }
      }
      /// foodList.add(result.toUpperCase());
      selectedFood = result.toUpperCase();
      notifyListeners();
    }
  }

  choosedFoodApi() async {
    FoodTypeChoosedPost postFoodCh = FoodTypeChoosedPost(
        memberid: UserDetails.memberId,
        meetingId: selectedMeeting!.meetingMaster,
        preferance: selectedFood!.toUpperCase(),
        updatedon: config.currentDateTimeWithTS(),
        isActive: 1
        );

    String meth = 'InnerWheel/PostMeetingPreferance';
    Responce res = new Responce();

    // res = await GetJWTTokenS.callApi();
    await FoodTypeChoosedPost.getValues(meth, UserDetails.token, postFoodCh);
   await callCountapi(selectedMeeting!.meetingMaster);
    notifyListeners();
  }

  Future<String> getChoosedFoodApi() async {
    String meth = 'InnerWheel/GetMeetingpreferance?MeetingId=${selectedMeeting!.meetingMaster}';
    String result = '';

    await FooodChsGetApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          result = value.Projectlist!.last.preference;
        } else {
          result = '';
        }
      } else {
        result = '';
      }
    });
    return result;
  }

  void gotoviewMediaPage(MeetingMediaMap meetingMediaMap) {
    List<String> data = [];
    for (int i = 0; i < selectedMeeting!.meetingMediaMaps.length; i++) {
      if (selectedMeeting!.meetingMediaMaps[i].mediaType == 3) {
        data.add(selectedMeeting!.meetingMediaMaps[i].mediaUrl);
      }
    }
    Get.to(() => PhotoNetworkPage(meetingMediaMap.mediaUrl, data));
  }

  callGetcmtApi(int idm) async {
    String meth = 'InnerWheel/GetMeetingCmd?MeetingId=${idm}';
    await GetMeetCmtApi.getValues(meth).then((value) {
      cmdApicall = true;
      notifyListeners();
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          allCmts = value.Projectlist!;
          lastcmd = allCmts.last;
          notifyListeners();
        } else {}
      }
    });
  }

  // call counts api

  callCountapi(int id)async{
    String meth = 'InnerWheel/GetMeetingAttentCounts?meetingId=${id}';
    await GetMeetingMembersDetails.getValues(meth).then((value) {
      cmdApicall = true;
      if(value.stCode! >= 200 && value.stCode! <= 210){
        if(value.attendCounts != null && value.memberlist !=  null){
           attendCounts = value.attendCounts;
          memberlist = value.memberlist!; 
          filtermemberlist = memberlist;
          notifyListeners();
        }
      }
    });
  }


  //
   String sharetext(MeetingByPidm data){
    return 'Title\n${data.title}\n\nMeeting Date\n${config.alignDateT(data.meetingTs)}\n\nMeeting Time\n${config.splitTime24HrTo12(data.meetingTs)}\n\nVenue\n${data.venue}';
  }
  String sharetext_ONLINE(MeetingByPidm data){
    return 'Title\n${data.title}\n\nMeeting Date\n${config.alignDateT(data.meetingTs)}\n\nMeeting Time\n${config.splitTime24HrTo12(data.meetingTs)}\n\nLink\n${data.meetingUrl}';
  }
}




class MeetingMerge 
{
  String title;
   List<MeetingByPidm> mergedData;
   bool isUnseen;
   MeetingMerge({
    required this.mergedData,
    required this.title,
    required this.isUnseen
   });
}
