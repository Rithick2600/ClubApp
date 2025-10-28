// ignore_for_file: unnecessary_new, non_constant_identifier_names

import 'dart:convert';
import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Controllers/Common/MediaPageControlls.dart';
import 'package:clubapp/Models/PaymentModel/PaymentModel.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/FundPostCmt.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/GetAllCmntFP.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/GetAllFundModel.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/GetDonarsList.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/PostAmotFP.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/PostViewFP.dart';
import 'package:clubapp/Models/comment.dart';
import 'package:clubapp/Pages/NewFundRaising/Screens/FundDetailsNew.dart';
import 'package:clubapp/Pages/PayementScreen/screen/PaymentScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import '../Constant/Configuration.dart';
import '../Constant/UserDetails.dart';
import '../Models/ServiceModels/FundModel/FundModel.dart';
import '../Models/ServiceModels/ProjectModel/GetProjectMediaModel.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';

class FunRsPCont extends ChangeNotifier
    with MediaControllData<ProjectMediaMap> {
  TextEditingController editYourComment = TextEditingController();
  TextEditingController searchTxtCont = new TextEditingController();
  Config config = new Config();
  Comment? cm;
  List<FundByPidm> projectlist = [];
  List<FundByPidm> filterProjectlist = [];
  List<FundByPidm> projectlistInactive = [];
  List<FundByPidm> filterProjectlistInactive = [];
  FundByPidm? selectedFunP;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  GlobalKey<FormState> formkeyDialog = GlobalKey<FormState>();
  bool cmtapicalled = false;
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  //List<FundPGetAllAmt> projectAmountlist =[];

  bool isdialogLoad = false;
  String amtapiMsg = '';
  List<FundPAllCmt> allcmtList = [];
  FundPAllCmt? lastCmd;
  bool lastCmdApi = false;
  bool isPaidSuccess = false;
  List<GetDonarDetails> donarsList = [];
  List<GetDonarDetails> filterdonarsList = [];
  List<ProjectMediaMap> mediaData = [];

  callmedia(int id, String baseImg) async {
    mediaData = [];
    print('projectId:' + id.toString());
    print('baseImg:' + baseImg.toString());

    String meth = 'InnerWheel/GEtallFProjectMediaMap?ProjectId=${id}';
    await ProjectMediaApi.getValues(meth).then((value) async {
      cmtapicalled = true;
      notifyListeners();
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          for (int i = 0; i < value.Projectlist!.length; i++) {
            print('OtherImg:' + baseImg.toString());

            // if (value.Projectlist![i].mediaUrl == baseImg) {

            mediaData.add(ProjectMediaMap(
                id: id,
                projectId: value.Projectlist![i].projectId,
                mediaType: value.Projectlist![i].mediaType,
                mediaUrl: value.Projectlist![i].mediaUrl,
                isActive: value.Projectlist![i].isActive,
                isSelected: 0));
            // }
          }
          // selectedMediaProject = mediaData[0];
          notifyListeners();
        }
      } else {
        Get.defaultDialog(title: 'Alert', middleText: '${value.errorMsg}')
            .then((value) {
          //  Get.back();
        });
      }
    });
    print('close:' + baseImg.toString());

    notifyListeners();
  }

  bool textExpaned = false;
 Future<void> restetAll() async {
    mediaData = [];

    searchTxtCont = new TextEditingController();
    config = new Config();
    filterProjectlist = [];
    projectlist = [];
    cmtapicalled = false;
    mycontroller = List.generate(10, (i) => TextEditingController());
    isdialogLoad = false;
    amtapiMsg = '';
    allcmtList = [];
    lastCmdApi = false;
    textExpaned = false;
    donarsList = [];
    projectlistInactive = [];
    isPaidSuccess = false;
    selectedFunP = null;
    await callProjectListApi();
  }

  Future swipeRefreshIndiactor() async {
    restetAll();
  }

  /// apis
  Future callProjectListApi() async {
    String meth =
        'InnerWheel/GetallFprojectmaster?PeriodId=${UserDetails.periodID}&MemberId=${UserDetails.memberId}';
    await FundApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          GetAllAmount(value.Projectlist!);
        } else {
          Get.defaultDialog(
                  title: 'Alert',
                  middleText: value
                      .errorMsg! //'No fund projects found..!! \nCreate new Fund Projects and check here..!!'
                  )
              .then((value) {
            Get.back();
          });
        }
        //  projectlist = value.Projectlist!;
        //  filterProjectlist = projectlist;
        //  selectedFunP = projectlist.first;
        notifyListeners();
      } else {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Server not responding try after some time..!!',
        ).then((value) {
          Get.back();
        });
      }
    });
  }

  Future postview([int? id]) async {
    String meth = 'InnerWheel/PostFProjectlikemap';
    FundPostView funp = FundPostView(
        id: 0,
        projectId: selectedFunP == null ? id! : selectedFunP!.id,
        memberId: UserDetails.memberId,
        likedOn: config.currentDateTimeWithTS());
    await FundPostView.getValues(meth, funp);
  }

  GetAllAmount(List<FundByPidm> projectlist) async {
    String meth =
        'InnerWheel/GetDonationTransByPeriodId?PeriodId=${UserDetails.periodID}';
    await FundAmountApi.getValues(meth).then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.projectlist != null) {
          await mergeAmount(projectlist, value.projectlist!);
        }
      } else {}
    });
  }

  postAmount(int fpID) async {
    if (formkeyDialog.currentState == null) {}
    // if(formkeyDialog.currentState!.validate()){
    FundPostAmt postamt = FundPostAmt(
        id: 0,
        periodId: UserDetails.periodID,
        memberId: UserDetails.memberId,
        donationDt: config.currentDateTimeWithTS(),
        fprojectId: fpID,
        amount: int.parse(mycontroller[0].text),
        referenceNo: mycontroller[1].text,
        remarks: mycontroller[2].text);
    String meth = 'InnerWheel/PostDonation';
    amtapiMsg = '';
    isdialogLoad = true;
    notifyListeners();
    await FundPostAmt.getValues(meth, postamt).then((value) {
      // if(value.resCode! >= 200 && value.resCode!<= 210){
      Get.offAllNamed(RoutesName.dashboard);
      //         isPaidSuccess = true;
      //  amtapiMsg = 'Successfully donated..!!';
      //  isdialogLoad = false;
      //  notifyListeners();
      // }else{
      //         amtapiMsg = 'something went wrong try again..!!';
      //  isdialogLoad = false;
      //  notifyListeners();
      // }
    });
    //   }
  }

  Future mergeAmount(
      List<FundByPidm> projectlist, List<FundPGetAllAmt> amtlist) async {
    for (int i = 0; i < projectlist.length; i++) {
      for (int j = 0; j < amtlist.length; j++) {
        if (projectlist[i].id == amtlist[j].fprojectId) {
          projectlist[i].paidAmt = projectlist[i].paidAmt + amtlist[j].amount;
        }
      }
      double totaldivd = projectlist[i].paidAmt / projectlist[i].projectValue;

      int percentage = (totaldivd * 100).round();

      if (percentage > 100) {
        projectlist[i].percent = 100;
      } else {
        projectlist[i].percent = percentage;
      }
    }

    await splitActiveInactive(projectlist);
    // filterProjectlist = this.projectlist;
    notifyListeners();
  }

  Future splitActiveInactive(List<FundByPidm> fundprojectlist) async {
    //     projectlistInactive = [];
    //  filterProjectlistInactive = [];
    var seen = Set<String>();

    fundprojectlist = fundprojectlist
        .where((fundprojectlist) => seen.add(fundprojectlist.id.toString()))
        .toList();
    projectlistInactive;
    for (int i = 0; i < fundprojectlist.length; i++) {
      if (fundprojectlist[i].isActive == 1) {
        this.projectlist.add(fundprojectlist[i]);
      } else {
        this.projectlistInactive.add(fundprojectlist[i]);
      }
    }
    filterProjectlistInactive = this.projectlistInactive;
    filterProjectlist = this.projectlist;
    notifyListeners();
  }

  Future getallComt(int projectID) async {
    String meth =
        'InnerWheel/GEtallfProjectCommandsMap?FprojectId=${projectID}';
    await FundPCmtApi.getValues(meth).then((value) async {
      lastCmdApi = true;
      cmtapicalled = false;
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.projectlist!.isNotEmpty) {
          allcmtList = value.projectlist!;
          lastCmd = allcmtList.last;

          notifyListeners();
        } else {
          allcmtList = [];
          lastCmd = null;
        }
      }
    });
    notifyListeners();
  }

  resetdialog() {
    amtapiMsg = '';
    isdialogLoad = false;
    notifyListeners();
  }

  callPostCmt() async {
    if (formkey.currentState!.validate()) {
      cmtapicalled = true;
      notifyListeners();

      FundPostCmt cmt = FundPostCmt(
          id: 0,
          projectId: selectedFunP!.id,
          memberId: UserDetails.memberId,
          comments: editYourComment.text,
          sentTs: config.currentDateTimeWithTS(),
          replyToCommentId: 0);

      Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      String meth = 'InnerWheel/PostFProjectCmd';
      await FundPostCmt.getValues(meth, UserDetails.token, cmt).then((value) {
        cmtapicalled = false;
        notifyListeners();
        if (res.resCode! >= 200 && res.resCode! <= 210) {
          Get.defaultDialog(
                  title: 'Success', middleText: 'Comment successfully post..!!')
              .then((value) async {
            allcmtList.clear();
            editYourComment.clear();
            lastCmd = null;
            await getallComt(
              selectedFunP!.id,
            );
          });
        } else {
          Get.defaultDialog(
              title: 'Success', middleText: 'Comment successfully post..!!');
        }
      });
    }
  }

  //

  String getrichTextData(String controller) {
    if (!controller.contains("[{")) {
      return controller;
    }
    var data = jsonDecode(controller);
    QuillController contro = QuillController(
        document: Document.fromJson(data),
        selection: TextSelection.collapsed(offset: 0));

    return contro.document.toPlainText();
  }

  QuillController? getrichTextDataDtails(String json) {
    if (!json.contains("[{")) {
      return null;
    }
    var myJSON = jsonDecode(json);
    QuillController controll = QuillController(
        document: Document.fromJson(myJSON),
        selection: TextSelection.collapsed(offset: 0));
    return controll;
  }

  showmore() {
    textExpaned = !textExpaned;
    notifyListeners();
  }

  // filter
  filterList(String v) {
    if (v.isNotEmpty) {
      filterProjectlist = projectlist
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
      filterProjectlist = projectlist;
      notifyListeners();
    }
  }

  //
  filterListMembers(String v) {
    if (v.isNotEmpty) {
      filterdonarsList = donarsList
          .where((e) =>
              e.donarName.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterdonarsList = donarsList;
      notifyListeners();
    }
  }

 FundByPidm? getListDetails(String fundId) {
    FundByPidm? filterProjectlist2;
    for (int i = 0; i < filterProjectlist.length; i++) {
      if (filterProjectlist[i].id.toString() == fundId) {
        filterProjectlist2 = filterProjectlist[i];
        return filterProjectlist2;
        break;
      }
    }
  }

  Future gotoFPDetailsPage(FundByPidm seldFunP, int active) async {
    await callmedia(seldFunP.id, seldFunP.media_Url);
    Get.to(() => NewFundDetailsPage(
                  titles: 'Fund Raising',
                  isActive: active,
                )
            //  FDRaisingDetailsPage(titles: 'Fund Raising',)
            )!
        .then((value) async {
      // projectlist.clear();
      // filterProjectlist.clear();
      selectedFunP = null;
      //  await callProjectListApi();
    });

    lastCmdApi = false;
    selectedFunP = seldFunP;
    notifyListeners();
    //await getallComt(selectedFunP!.id,);
    await callDonarsList();
    Future.delayed(Duration(seconds: 2), () {
      postview();
    });

    notifyListeners();
  }

  //

  gotoDetailsPage(int fundId) async {
    String meth =
        'InnerWheel/GetallFprojectmaster?PeriodId=${UserDetails.periodID}&MemberId=${UserDetails.memberId}';
    await FundApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          gotoFPDetailsPage(value.Projectlist![0], 1);
        } else {
          Get.defaultDialog(
                  title: 'Alert',
                  middleText: value
                      .errorMsg! //'No fund projects found..!! \nCreate new Fund Projects and check here..!!'
                  )
              .then((value) {
            Get.back();
          });
        }
        notifyListeners();
      } else {
        Get.defaultDialog(title: '${value.errorMsg}').then((value) {
          Get.back();
        });
      }
    });
  }

  callDonarsList() async {
    String meth =
        'InnerWheel/GetProjectDonationDetails?FprojectId=${selectedFunP!.id}';
    GetDonarsApi.getValues(meth).then((value) {
      lastCmdApi = true;
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.projectlist != null) {
          donarsList = value.projectlist!;
          filterdonarsList = donarsList;
          gettotalAmt();
          notifyListeners();
        }
      } else {
        Get.defaultDialog(title: '', middleText: '');
      }
    });
  }

  double totalPaidfund = 0;
  gettotalAmt() async {
    totalPaidfund = 0;
    for (int i = 0; i < donarsList.length; i++) {
      totalPaidfund = totalPaidfund + donarsList[i].donatedAmount;
    }
  }

  void refreshList() async {
    projectlist.clear();
    filterProjectlist.clear();
    isPaidSuccess = false;
    notifyListeners();
    await callProjectListApi();
  }

  //

  List<DonarData> donardata = [
    DonarData(amt: 1000, name: "Bala"),
    DonarData(amt: 5000, name: "Paramesh"),
    DonarData(amt: 3000, name: "Sri ram"),
    DonarData(amt: 4000, name: "Tamil"),
    DonarData(amt: 5400, name: "Anbu"),
    DonarData(amt: 12000, name: "jegan"),
  ];

  /// payment

  gotoPaymentPage(int fid, String title) async {
    if (formkeyDialog.currentState!.validate()) {
      PaymentModel paymentModel = new PaymentModel(
          title: "Payment Regarding for $title",
          amount: double.parse(mycontroller[0].text),
          reference: mycontroller[2].text,
          typeId: '1',
          fundId: fid.toString());
      Get.to(() => PaymentScreen(
            titles: "Payment",
            payment: paymentModel,
            FPId: fid,
          ));
    }
  }

  String getrichTextString(String json) {
    if (!json.contains("[{")) {
      return '';
    }
    var myJSON = jsonDecode(json);
    QuillController controll = QuillController(
        document: Document.fromJson(myJSON),
        selection: TextSelection.collapsed(offset: 0));
    return controll.document.toPlainText();
  }

  String sharetextMember(FundByPidm data, String? fundLink) {
    return 'Title\n${data.title}\n\nDescription\n${getrichTextString(data.description).toString().trim()}\n\nProject Cost\n${data.projectValue}\n\nDate\n${config.alignDateT(data.createdOn)}\n\nDonation Url\n${fundLink}';
  }

  String sharetextNon_Member(FundByPidm data) {
    return 'Title\n${data.title}\n\nDescription\n${getrichTextString(data.description).toString().trim()}\n\nProject Cost\n${data.projectValue}\n\nDate\n${config.alignDateT(data.createdOn)}\n\nDonation Url\nhttps://innerwheel.co.in/cause_details/${data.websiteID}';
  }
}

class DonarData {
  String name;
  double amt;

  DonarData({required this.amt, required this.name});
}
