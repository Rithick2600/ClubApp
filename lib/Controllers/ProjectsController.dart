// ignore_for_file: unnecessary_new

import 'dart:convert';
import 'package:clubapp/Controllers/Common/MediaPageControlls.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/GetCommentsProject.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/GetDonarList.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/GetProjectModel.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/PostCmtApi.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/PostReactions.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/PostView.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import '../Constant/Configuration.dart';
import '../Constant/RoutesNames.dart';
import '../Constant/UserDetails.dart';
import '../Models/ServiceModels/ProjectModel/GetProjectMediaModel.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';

class ProjectsCon extends ChangeNotifier
    with MediaControllData<ProjectMediaMap> {
  TextEditingController editYourComment = TextEditingController();
  TextEditingController searchTxtCont = new TextEditingController();
  TextEditingController searchTxtNewMem = new TextEditingController();

  Config config = new Config();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  List<ProjectByPidm> projectlist = [];
  List<ProjectByPidm> filterProjectlist = [];
  //  List<ProjectMediaMap> mediaData = [];
  ProjectByPidm? selectedProject;
  ProjectMediaMap? selectedMediaProject;
  List<ProjectGetCmt> projectcmtlist = [];
  ProjectGetCmt? lastcomt;

  bool comtLoad = false;
  bool cmtapicalled = false;
  bool initialLoad = false;

  String apicalled = '';

  bool isLiked = false;

  // List<ProjectMerge> projectMerge = [];
  // List<ProjectMerge> filterProjectMerge = [];

  List<GetDonarData> donarData = [];
  List<GetDonarData> filterdonarData = [];
  double totalPaidfund = 0;
  @override
  List<ProjectMediaMap> mediaData = [];

  restetAll() async {
    searchTxtCont = new TextEditingController();
    config = new Config();
    filterProjectlist = [];
    projectlist = [];
    mediaData = [];
    projectcmtlist = [];
    lastcomt = null;
    selectedProject = null;
    selectedMediaProject = null;
    comtLoad = false;
    cmtapicalled = false;
    initialLoad = false;
    isLiked = false;
    //  projectMerge = [];
    // filterProjectMerge = [];
    totalPaidfund = 0;
    donarData = [];
    filterdonarData = [];
    apicalled = '';
    notifyListeners();
    await callProjectListApi();
  }

  Future swipeRefreshIndiactor() async {
    restetAll();
  }

  /// apis
  Future callProjectListApi() async {
    String meth =
        'InnerWheel/GetProjectwithCmdAndViewCount?PeriodId=${UserDetails.periodID}&MemberId=${UserDetails.memberId}';
    await ProjectApi.getValues(meth).then((value) {
      initialLoad = true;
      apicalled = '';
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          projectlist = value.Projectlist!;
          filterProjectlist = projectlist;
          //   mergeProject();
          apicalled = '';
        } else {
          apicalled = 'No projects to show..!!';
          Get.defaultDialog(title: "Alert", middleText: value.errorMsg!)
              .then((value) {
            Get.back();
          });
        }

        notifyListeners();
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Server not responding try after some time..!!')
            .then((value) {
          Get.back();
        });
      }
    });
  }

  //  mergeProject(){
  //   projectMerge = [];
  //   for(int i=0; i<projectlist.length; i++){
  //     List<ProjectByPidm> dataB =[];
  //     int ishave = checkAlreadyHaveData(projectlist[i].title);
  //     if(ishave == -1){
  //       if(projectlist[i].viewedByMember == 0){
  //     dataB.add(projectlist[i]);
  //     projectMerge.add(ProjectMerge(
  //       data: dataB,
  //       title: projectlist[i].title, isUnseen: true));
  //       }else{
  // dataB.add(projectlist[i]);
  //     projectMerge.add(ProjectMerge(
  //       data: dataB,
  //       title: projectlist[i].title, isUnseen: false));
  //       }

  //     }else{
  //       if(projectlist[i].viewedByMember == 0){
  //         projectMerge[ishave].data.add(projectlist[i]);
  //          projectMerge[ishave].isUnseen = true;
  //       }else{
  //         projectMerge[ishave].data.add(projectlist[i]);
  //       }

  //     }
  //   }
  //   filterProjectMerge = projectMerge;
  //   //  log("BookMerge: ${projectMerge.toString()}");
  //   // log("mesage: ${projectMerge.length}");
  // }

//  int checkAlreadyHaveData(String title){
//     if(projectMerge.isEmpty){
//       return -1;
//     }else{
//       for(int i=0; i<projectMerge.length; i++){
//           if(title == projectMerge[i].title){
//             return i;
//           }
//       }
//     }
//     return -1;
//   }

  // filter
  filterList(String v) {
    if (v.isNotEmpty) {
      filterProjectlist = projectlist
          .where((e) =>
              e.title.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.subTitile.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.month.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterProjectlist = projectlist;
      notifyListeners();
    }
  }
  //     filterList(String v) {
  //   if (v.isNotEmpty) {
  //      filterProjectMerge = projectMerge
  //         .where((e) =>
  //             e.title
  //                 .toString()
  //                 .toLowerCase()
  //                 .contains(v.toLowerCase()))
  //         .toList();
  //     notifyListeners();
  //   } else if (v.isEmpty) {
  //     filterProjectlist = projectlist;
  //     notifyListeners();
  //   }
  // }

  filterDonarDatas(String v) {
    if (v.isNotEmpty) {
      filterdonarData = donarData
          .where((e) =>
              e.donarName.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterdonarData = donarData;
      notifyListeners();
    }
  }

//
  String getrichTextData(String controller) {
    if (!controller.contains("[{")) {
      return controller;
    }
    var data = jsonDecode(controller);
    // print('test1' + data);

    QuillController contro = QuillController(
        document: Document.fromJson(data),
        selection: TextSelection.collapsed(offset: 0));

    return contro.document.toPlainText();
  }

  QuillController? getrichTextDataDtails(String json) {
    if (!json.contains("[{")) {
      print('test2');
      return null;
    }
    var myJSON = jsonDecode(json);
    QuillController controll = QuillController(
        document: Document.fromJson(myJSON),
        selection: TextSelection.collapsed(offset: 0));
    return controll;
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

  ///
  callMediaApi(ProjectByPidm data) async {
    selectedProject = data;
    donarData = [];
    filterdonarData = [];
    Get.toNamed(RoutesName.projectsDetails)!.then((value) {
      mediaData = [];
      projectlist.clear();
      filterProjectlist.cast();
      callProjectListApi();
      notifyListeners();
    });
    getCallDonarApi(data.fprojectId);
    getrichTextDataDtails(data.description);
    String meth =
        'InnerWheel/GEtallProjectMediaMap?ProjectId=${selectedProject!.id}';
    await ProjectMediaApi.getValues(meth).then((value) async {
      cmtapicalled = true;
      notifyListeners();
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          mediaData = value.Projectlist!;
          selectedMediaProject = mediaData[0];
          notifyListeners();
        }
        // else{
        //     Get.defaultDialog(title: 'Alert',
        //     middleText: 'No Media available..!!'
        //     ).then((value) {
        // //  Get.back();
        // });
        // }
      } else {
        Get.defaultDialog(title: 'Alert', middleText: '${value.errorMsg}')
            .then((value) {
          //  Get.back();
        });
      }
    });

    await callCmtApi();
    notifyListeners();
  }

  // get donar list

  getCallDonarApi(int fPID) async {
    if (fPID != 0) {
      String meth = 'InnerWheel/GetDonarList/$fPID';
      await GetDonarDataApi.getValues(meth).then((value) {
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          if (value.projectcmtlist!.isNotEmpty) {
            donarData = value.projectcmtlist!;
            filterdonarData = donarData;
            gettotalAmt();
          }
        } else {}
      });
    }
    notifyListeners();
  }

  gettotalAmt() async {
    totalPaidfund = 0;
    for (int i = 0; i < donarData.length; i++) {
      totalPaidfund = totalPaidfund + donarData[i].totalAmount!;
    }
  }

  // notify to details

  gotoDetailsPage(
    int prjID,
  ) {
    String meth =
        'InnerWheel/GetprojectmasterbyId?ProjectId=$prjID&MemberId=${UserDetails.memberId}';

    ProjectApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          callMediaApi(value.Projectlist![0]);
        }
      } else {}
    });
  }

//  gotoviePage(ProjectMediaMap index){
//     if(index.mediaType == 1){
//       Get.to(()=>PDFViewerFromUrl(url: index.mediaUrl!, appbarreq: true,title: 'Projects',));
//     }else if(index.mediaType == 3){
//        List<String> data =[];
//       for(int i=0; i<mediaData .length; i++){
//         if(mediaData[i].mediaType == 3
//         ){
//            data.add(mediaData[i].mediaUrl!);
//         }
//       }
//       Get.to(()=>PhotoNetworkPage(index.mediaUrl!,data ));
//     }else if(index.mediaType == 2){
//          Get.to(()=>VideoPlayerPage(filePath:index.mediaUrl!,));
//     }
//   }

  selectMedia(int index) {
    selectedMediaProject = mediaData[index];
    for (int i = 0; i < mediaData.length; i++) {
      if (index == i) {
        mediaData[index].isSelected = 1;
      } else {
        mediaData[i].isSelected = 0;
      }
    }
    notifyListeners();
  }

  ///

  Future callCmtApi() async {
    String meth =
        'InnerWheel/GetProjectCmdByProjectId?ProjectId=${selectedProject!.id}';
    await ProjectCmtApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.projectcmtlist != null) {
          projectcmtlist = value.projectcmtlist!;
          lastcomt = new ProjectGetCmt(
              projectCommentsMap: projectcmtlist.last.projectCommentsMap,
              commandBy: projectcmtlist.last.commandBy);
          cmtapicalled = true;
          //  lastcomt!.projectCommentsMap = ;
          //lastcomt!.commandBy =
          notifyListeners();
          Future.delayed(Duration(seconds: 3), () {
            callviewPostApi();
          });
        } else {
          projectcmtlist.clear();
          lastcomt = null;
          cmtapicalled = true;
          Future.delayed(Duration(seconds: 3), () {
            callviewPostApi();
          });

          notifyListeners();
        }
      } else {
        cmtapicalled = true;
        notifyListeners();
        Get.defaultDialog(
                title: 'Alert', middleText: 'Coments not loaded try again..!!')
            .then((value) {
          //  Get.back();
        });
      }
    });
  }

  // post cmt

  Future postCmtApi() async {
    if (formkey.currentState!.validate()) {
      comtLoad = true;
      notifyListeners();
      String meth = "InnerWheel/PostProjectCmd";
      Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      ProjectPostCmt postcmt = new ProjectPostCmt(
          id: 0,
          projectId: selectedProject!.id,
          memberId: UserDetails.memberId,
          comments: editYourComment.text,
          sentTs: config.currentDateTimeWithTS(),
          replyToCommentId: 0);

      await ProjectPostCmt.getValues(meth, UserDetails.token, postcmt)
          .then((value) async {
        comtLoad = false;
        notifyListeners();
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          editYourComment.clear();
          await refrreshCmtApi();
          Get.defaultDialog(
              title: 'Success', middleText: 'Coment Successfully Posted..!!');
        } else {
          Get.defaultDialog(
              title: 'Alert', middleText: 'Something went wrong try again..!!');
        }
      });
      notifyListeners();
    }
  }

  Future callviewPostApi() async {
    String meth = 'InnerWheel/PostProjectLikemap';
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    ProjectPostView postView = ProjectPostView(
        id: 0,
        projectId: selectedProject!.id,
        memberId: UserDetails.memberId,
        likedOn: config.currentDateTimeWithTS());
    await ProjectPostView.getValues(meth, UserDetails.token, postView)
        .then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        notifyListeners();
      }
    });
  }

  refreshProjectDetailsPage() async {
    editYourComment.clear();

    notifyListeners();
  }

  refrreshCmtApi() async {
    String meth =
        'InnerWheel/GetProjectCmdByProjectId?ProjectId=${selectedProject!.id}';
    await ProjectCmtApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.projectcmtlist != null) {
          projectcmtlist = value.projectcmtlist!;
          lastcomt = new ProjectGetCmt(
              projectCommentsMap: projectcmtlist.last.projectCommentsMap,
              commandBy: projectcmtlist.last.commandBy);
          //  lastcomt!.projectCommentsMap = ;
          //lastcomt!.commandBy =
          notifyListeners();
        }
      }
    });
  }

  liked() {
    if (selectedProject!.likedbymember == 1) {
      selectedProject!.likedbymember = 0;
    } else {
      selectedProject!.likedbymember = 1;
    }
    // notifyListeners();
    callLikeApi(selectedProject!.likedbymember);
  }

  callLikeApi(int liked) async {
    ProjectReactions like = new ProjectReactions(
        id: 0,
        projectId: selectedProject!.id,
        memberId: UserDetails.memberId,
        isActive: liked,
        updatedOn: config.currentDateTimeWithTS());
    String meth = 'InnerWheel/projectMemberLike';
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    await ProjectReactions.getValues(meth, UserDetails.token, like);
  }

  String sharetext(ProjectByPidm data) {
    return data.subTitile.isNotEmpty
        ? 'Title\n${data.title}\n\nSubtitle\n${data.subTitile}\n\nDescription\n${getrichTextString(data.description).toString().trim()}\n\nProject Cost\n${data.amount}\n\nBeneficiaries\n${data.noofBeneficials}\n\nDate\n${config.alignDateT(data.projectDt)}'
        : 'Title\n${data.title}\n\nDescription\n${getrichTextString(data.description).toString().trim()}\n\nProject Cost\n${data.amount}\n\nBeneficiaries\n${data.noofBeneficials}\n\nDate\n${config.alignDateT(data.projectDt)}';
  }
}

class ProjectMerge {
  String title;
  List<ProjectByPidm> data;
  bool isUnseen;

  ProjectMerge(
      {required this.data, required this.title, required this.isUnseen});
}
