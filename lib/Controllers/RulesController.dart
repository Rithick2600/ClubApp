// ignore_for_file: unnecessary_new, prefer_interpolation_to_compose_strings, avoid_print

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/MediaPageControlls.dart';
import 'package:clubapp/Models/ServiceModels/RulesModel/GetRulesMedia.dart';
import 'package:clubapp/Models/ServiceModels/RulesModel/RulesGetApi.dart';
import 'package:clubapp/Models/ServiceModels/RulesModel/RulesViewPost.dart';
import 'package:clubapp/Pages/Rules/Screens/RulesDetails.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import '../Constant/Configuration.dart' as con;

class RulesContoller extends ChangeNotifier with MediaControllData<RulesMediaByPidm> {

  List<RulesByPidm> book = [];
  List<RulesByPidm> filterbook = [];
  List<RulesByPidm> get getbook => book;
  TextEditingController editYourComment = TextEditingController();
  TextEditingController searchTxtCont = new TextEditingController();
  con.Config config = new con.Config();

    @override
  List<RulesMediaByPidm> mediaData  =[];
  bool ismediaCalled = false;
   QuillController controller2 = QuillController.basic(); 

   // test
   List<BookMerge> bookmerge = [];
   List<BookMerge> filterbookmerge = [];


  void restetAll() async {
    book = [];
    filterbook = [];
    editYourComment = TextEditingController();
    searchTxtCont = new TextEditingController();
    config = new con.Config();
    mediaData = [];
     ismediaCalled = false;
    notifyListeners();
    await getAllRecord();
    controller2 = QuillController.basic();
    //  await getMedia();
    //  await mergeBookAMedia();
  }

  Future swipeRefreshIndiactor() async{
    restetAll();
  }

  Future getAllRecord() async {
    String url = 'InnerWheel/GetRuleswithViewCount?PeriodId=${UserDetails.periodID}&MemberId=${UserDetails.memberId}';
    await RulesApi.getValues(url).then((value) async{
      if (value.stcode! >= 200 && value.stcode! <= 210) {
       if(value.book!= null){
      await mapMedia(value.book!);

       }else{
            Get.defaultDialog(
              title: "Alert",
              middleText: value.errorMsg!
            ).then((value){
              Get.back();
            });
          }
        notifyListeners();
      } else {
        Get.defaultDialog(title: 'Alert',
        middleText: 'Server not responding try after some time..!!'
        ).then((value) {
          Get.back();
        });
      }
    });
  }

 String   getrichTextData(String controller){
  if(!controller.contains("[{")){
    return controller;
  }
 var data =  jsonDecode(controller);
 QuillController contro =   QuillController(
          document: Document.fromJson(data),
          selection: TextSelection.collapsed(offset: 0)) ;
  
  return contro.document.toPlainText();
          
   }

    QuillController?  getrichTextDataDtails(String json){
      if(!json.contains("[{")){
    return null;
  }
    var myJSON = jsonDecode(json);
 QuillController  controll= QuillController(
          document: Document.fromJson(myJSON),
          selection: TextSelection.collapsed(offset: 0));

          return controll;
   }


 Future mapMedia(List<RulesByPidm> bookdata) async{
//  for(int i=0; i<bookdata.length; i++){
//         }
book = bookdata;
        filterbook = book;
        mergeBook();
        notifyListeners();
  }

  mergeBook(){
    
    bookmerge = [];
    for(int i=0; i<book.length; i++){
      List<RulesByPidm> dataB =[];
      int ishave = checkAlreadyHaveData(book[i].title);
      if(ishave == -1){
        if(book[i].viewedByMember == 0){
           dataB.add(book[i]);
      bookmerge.add(BookMerge(
        data: dataB,
        title: book[i].title, isUnseen: true));
        }else{
           dataB.add(book[i]);
      bookmerge.add(BookMerge(
        data: dataB,
        title: book[i].title, isUnseen: false));
        }
        
      }else{
        if(book[i].viewedByMember == 0){
          bookmerge[ishave].data.add(book[i]);
          bookmerge[ishave].isUnseen = true;
        }
        else
        {
          bookmerge[ishave].data.add(book[i]);
          bookmerge[ishave].isUnseen = false;
        }
      }
    }
    filterbookmerge = bookmerge;
    //  log("BookMerge: ${bookmerge.toString()}");
    // log("mesage: ${bookmerge.length}");
  }

 int checkAlreadyHaveData(String title){
    if(bookmerge.isEmpty){
      return -1;
    }else{
      for(int i=0; i<bookmerge.length; i++){
          if(title == bookmerge[i].title){
            return i;
          }
      }
    }
    return -1;
  }

  filterList(String v) {
    if (v.isNotEmpty) {
      filterbook = book
          .where((e) =>
              e.title
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()) ||
              e.bookTypeId
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase())||
              e.periodId
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase())||
              e.tags
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterbook = book;
      notifyListeners();
    }
  }

    filterListNEw(String v) {
    if (v.isNotEmpty) {
   filterbookmerge = bookmerge
          .where((e) =>
              e.title
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()) )
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
     filterbookmerge = bookmerge;
      notifyListeners();
    }
  }

  // todo book details page
  // ? here find all books details codes
  // !
  ////
  // *
  // 

  List<ListMedia> docList = [];
  viewDtailsPage(RulesByPidm post,) async {
    int periodID = (await HelperFunctions.getPeriodID())!;
    await  callBookMediaAPi(periodID,post);
   // });
 }

 // notification clicked

  viewDetailsPageByNatify(int id)async{
    String meth = 'InnerWheel/GetRulesbyRulesId?RulesId=$id&MemberId=${UserDetails.memberId}';
   
       await RulesApi.getValues(meth).then((value) async{
      if (value.stcode! >= 200 && value.stcode! <= 210) {
       if(value.book!= null){
            viewDtailsPage(value.book![0]);
       }else{
            Get.defaultDialog(
              title: "Alert",
              middleText: value.errorMsg!
            ).then((value){
              Get.back();
            });
          }
        notifyListeners();
      } else {
        Get.defaultDialog(title: 'Alert',
        middleText: 'Server not responding try after some time..!!'
        ).then((value) {
          Get.back();
        });
      }
    });
  }

   selectPdf(int index){
    for(int i=0; i<docList.length; i++){
      if(index == i){
      docList[index].isSelected = true;

      }else {
      docList[i].isSelected = false;
        
      }
    }
   notifyListeners();
   }

  Future<File> fromAsset(String asset, String filename) async {
    // To open from assets, you can copy them to the app storage folder, and the access them "locally"
    Completer<File> completer = Completer();

    try {
      var dir = await getApplicationDocumentsDirectory();
      File file = File("${dir.path}/$filename");
      var data = await rootBundle.load(asset);
      var bytes = data.buffer.asUint8List();
      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }

  // call book media api

Future  callBookMediaAPi(int bookID,RulesByPidm post)async{
  mediaData.clear();
    Get.to(() => RulesBookDetailsPage(
          titles: 'Rules',
          post: post,
          createdByname:post.createdByName,
        ));
    String meth = 'InnerWheel/GetallRulesMediaMap?RulesId=${post.id}';
    getrichTextDataDtails(post.description);
    await CallRulesMediaApi.getValues(meth).then((value) async{
      print("objecttttsss");
       ismediaCalled = true;
         countview(post);  
       if (value.stcode! >= 200 && value.stcode! <= 210) {
        if(value.bookMedia!= null){
           mediaData  = value.bookMedia!;
           mapMediaVal(post);
        }
        // else{
        //     Get.defaultDialog(title: 'Alert',
        //     middleText: 'No books available..!!'
        //     ).then((value) {
        // //  Get.back();
        // });
        // }
      } else {
        Get.defaultDialog(title: 'Alert',
            middleText:'${value.errorMsg}').then((value) {
            //  Get.back();
        });
      }
    });
  }
  
  void mapMediaVal(RulesByPidm post) async{
  //     docList = [];
  // pdfDocument= null;
  //   for (int i = 0;
  //       i <mediaData.length;
  //       i++) {
  //     if (!mediaData[i].mediaUrl
  //         .contains('localhost')) {
  //       log("url: " +
  //               mediaData[i].mediaUrl
  //               .toString());
  //       PDFDocument documt= await PDFDocument.fromURL((mediaData[i].mediaUrl));
  //       docList.add(ListMedia(
  //         isSelected: false, 
  //         pdfDocument: documt));
  //     }
  //   }
  //   pdfDocument = docList.isNotEmpty ? docList[0].pdfDocument : null;
   

       
        notifyListeners();
  }

 Future periodicState()async{
  Stream<int> timer = Stream.periodic(Duration(seconds: 1), 
  (int count) => count++);
  timer.listen((event) {
    if(event == 3){
    
    }
    print("Event: "+event.toString());
  });

  }

  countview(RulesByPidm post)async{
    Future.delayed(Duration(seconds: 3),()async{
      
      String meth = 'InnerWheel/PostruleslikesMap';
      RulesViewPost postdata  = RulesViewPost(
        id:0, bookId: post.id, memberId:  UserDetails.memberId , 
        likedOn: config.currentDateOnly()
        );
      await RulesViewPost.getValues(meth, postdata).then((value) {
        if(value.resCode! >= 200 && value.resCode! <= 210){
          notifyListeners();
        }else {
          // Get.defaultDialog();
        }
      });
    });
  }

    String  getrichTextString(String json){
      if(!json.contains("[{")){
    return '';
  }
    var myJSON = jsonDecode(json);
 QuillController  controll= QuillController(
          document: Document.fromJson(myJSON),
          selection: TextSelection.collapsed(offset: 0));
          return controll.document.toPlainText();
   }

  String sharetext(RulesByPidm data) {
    return 'Title\n${data.title}\n\nDescription\n${getrichTextString(data.description).toString().trim()}\n\nDate\n${config.alignDateT(data.createdOn)}';
  }
}

class ListMedia{
  bool isSelected = false;

  ListMedia({
    required this.isSelected,
  });
}

class BookMerge 
{
  String title;
   List<RulesByPidm> data;
  bool isUnseen;
   BookMerge({
    required this.data,
    required this.title,
    required this.isUnseen
   });
}
