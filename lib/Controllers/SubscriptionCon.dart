// ignore_for_file: unnecessary_new

import 'dart:convert';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/PaymentModel/PaymentModel.dart';
import 'package:clubapp/Models/ServiceModels/SubscriptionModel.dart/GetSubscription.dart';
import 'package:clubapp/Models/ServiceModels/SubscriptionModel.dart/LoginSetupSubs/GetSubsLoginAmt.dart';
import 'package:clubapp/Models/ServiceModels/SubscriptionModel.dart/SubscriptionModel.dart';
import 'package:clubapp/Models/ServiceModels/SubscriptionModel.dart/SubscriptionView.dart';
import 'package:clubapp/Models/ServiceModels/SubscriptionModel.dart/SubsviewPostApi.dart';
import 'package:clubapp/Pages/PayementScreen/screen/PaymentScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';

class SubscriptionCon extends ChangeNotifier{
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  Config config = new Config();

   List<GlobalKey<FormState>> formkey =  List.generate(10,(i)=>GlobalKey<FormState>());

  List<FocusNode> focus = List.generate(10,(i)=>FocusNode());

  List<SubscriptionGet> subsCriptionDetails = [];
  bool apicalled = false;
  List<FocusNode> editorFocusNode =  List.generate(4,(i)=>FocusNode());
  resetAll(TickerProvider ts){
    controll = null;
    config = new Config();
    controllerclub = QuillController.basic();
    controllertrust = QuillController.basic();
    controllercharity = QuillController.basic();
    mycontroller = List.generate(20, (i) => TextEditingController());
    apicalled = false;
    subsCriptionDetails = [];
    isCharityFixed = false;
    isTrustFixed = false;
    isClub = false;
    myTabs = <Tab>[];
    getSubsApi( ts);
    callSubsPage();
    notifyListeners();
  }
  //
  getSubsApi(TickerProvider? ts)async{
    String meth   =  'InnerWheel/GetSubscriptionByPeriodId?PeriodId=${UserDetails.periodID}';
  await  SubscriptionGetApi.getValues(meth).then((value)async {
       apicalled = true;
      if(value.stcode!>= 200 && value.stcode!<= 210){
        if(value.Projectlist!.isNotEmpty){
            subsCriptionDetails = value.Projectlist!;
        await  mapPreviousData();
        if(ts != null){
        await  showTabs(ts);
        }
         notifyListeners();
        }
        else {
           if(ts != null){
          constant(ts);
           }
        }
      }else{
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Server not responding try after some time..!!'
        ).then((value) {
          Get.back();
        });
      }
    });
  }

  constant(TickerProvider ts)async{
    myTabs.add(Tab(text: 'Club A/C',));
    myTabs.add(Tab(text: 'Charity A/C',));
    myTabs.add(Tab(text: 'Trust A/C',));
    createcontroller(ts);
    notifyListeners();
  }

 List<Tab> myTabs = <Tab>[];
Future showTabs(TickerProvider ts)async{
  
  if(subsCriptionDetails.isNotEmpty){
    for(SubscriptionGet data in subsCriptionDetails){
      if(data.id == 1){
        controllerclub = getrichTextDataDtails(data.name);
        mycontroller[0].text = data.amount.toStringAsFixed(2);
        myTabs.add(Tab(text: 'Club A/C',));
        isClub = data.isFixedAmount == 1?true:false;
      }else  if(data.id == 2){
         myTabs.add(Tab(text: 'Charity A/C',));
         controllercharity = getrichTextDataDtails(data.name);
        mycontroller[1].text = data.amount.toStringAsFixed(2);
        isCharityFixed = data.isFixedAmount == 1?true:false;
      }else  if(data.id == 3){
        controllertrust = getrichTextDataDtails(data.name);
        mycontroller[2].text = data.amount.toStringAsFixed(2);
        myTabs.add(Tab(text: 'Trust A/C',));
        isTrustFixed = data.isFixedAmount == 1?true:false;
      }
    }
   createcontroller( ts);
  }
 // notifyListeners();
return myTabs;
  }

 List<Widget> generateWidegt(){
    return <Widget>[

    ];
  }

  TabController? controll;

 TabController  createcontroller(TickerProvider ts){
  controll =
     TabController(vsync: ts, length: myTabs.length,
         initialIndex: 0
         );
         return controll!;
  }

    QuillController  getrichTextDataDtails(String json){
      
      if(!json.contains("[{")){
     QuillController  controll= QuillController(
      document: Document.fromJson([{'insert':'$json\n'}]),// "\n" is mandatory
         selection: TextSelection.collapsed(offset: 0),
    );
    return controll;
     }
    var myJSON = jsonDecode(json);
    QuillController  controll= QuillController(
    document: Document.fromJson(myJSON),
    selection: TextSelection.collapsed(offset: 0));
          return controll;
   }

  // ! *** Setup screen controller ***

  resetSetup
  (TickerProvider? ts){
      controllerclub = QuillController.basic();
   controllertrust = QuillController.basic();
   controllercharity = QuillController.basic();
    mycontroller = List.generate(20, (i) => TextEditingController());
  isClub = false;
   isClubFixed = false;
   isCharity = false;
   isCharityFixed = false;
   isTrust = false;
   isTrustFixed = false;
   isfocus = [false,false,false];
   subsPageActive = false;
    callSubsPage();
    getSubsApi(ts);
    
    notifyListeners();
  }
  QuillController controllerclub = QuillController.basic();
  QuillController controllertrust = QuillController.basic();
  QuillController controllercharity = QuillController.basic();

  bool isClub = false;
  bool isClubFixed = false;
  bool isCharity = false;
  bool isCharityFixed = false;
  bool isTrust = false;
  bool isTrustFixed = false;
  List<bool> isfocus = [false,false,false];
  bool subsPageActive = false;


  void changeClub(bool? value, String name) {
    if(name.toLowerCase() == "club"){
    isClub = value!;
    }
    else if(name.toLowerCase() == "charity"){
      isCharity = value!;
    }
    else if(name.toLowerCase() == "trust"){
      isTrust = value!;
    }
    notifyListeners();
  }

   void changefixed(bool? value, String name) {
    if(name.toLowerCase() == "club"){
    isClubFixed = value!;

    }
    else if(name.toLowerCase() == "charity"){
      isCharityFixed = value!;
    }
    else if(name.toLowerCase() == "trust"){
      isTrustFixed = value!;
    }
    notifyListeners();
  }

  callPutapi()async{
     Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    String meth = 'InnerWheel/PutSubscription';
    List<SubscriptionPost> postdata = [];
    
    postdata.addAll([
      SubscriptionPost(
      id: isClub == true ? 1:-1, 
      periodId: UserDetails.periodID, 
      name:jsonEncode(controllerclub.document.toDelta().toJson()) , 
      isFixedAmount: isClubFixed == true?1:0, 
      amount: double.parse(mycontroller[0].text.isEmpty?'0':mycontroller[0].text) , 
      // bankId: 0, 
      // subscriptionFrom: '', 
      // subscriptionTo: '', 
      // intervalType: 0, 
      // interval: 0
      ),
      
      SubscriptionPost(
      id: isCharity == true ? 2:-2,  
      periodId: UserDetails.periodID, 
      name:jsonEncode(controllercharity.document.toDelta().toJson()) , 
      isFixedAmount: isCharityFixed == true?1:0, 
      amount: double.parse(mycontroller[1].text.isEmpty?'0':mycontroller[1].text) , 
      // bankId: 0, 
      // subscriptionFrom: '', 
      // subscriptionTo: '', 
      // intervalType: 0, 
      // interval: 0
      ),
      
      SubscriptionPost(
      id: isTrust == true ? 3:-3, 
      periodId: UserDetails.periodID, 
      name:jsonEncode(controllertrust.document.toDelta().toJson()) , 
      isFixedAmount: isTrustFixed == true?1:0, 
      amount: double.parse(mycontroller[2].text.isEmpty?'0':mycontroller[2].text) , 
      // bankId: 0, 
      // subscriptionFrom: '', 
      // subscriptionTo: '', 
      // intervalType: 0, 
      // interval: 0
      ),
      ]);
  await  SubscriptionPost.putValues(meth, UserDetails.token, postdata).then((value) {
      if(value.stcode !>=200 && value.stcode!<=210){
         Get.defaultDialog(
          title: "Alert",
          middleText: 'Successfully Done..!!'
        ).then((value){
          Get.back();
        });
      }else{
        Get.defaultDialog(
          title: "Alert",
          middleText: 'Try again something went wrong..!!'
        );

      }
    });
  }


  callSave(){
  if(validateSave() == false){
    Get.defaultDialog(
      title: "Alert",
      middleText: "Filds are empty..!!",
    );
    return;
  }
callPutapi();
  }

 bool validateSave(){
  bool validate = true;
    if(isClub == true){
      if(controllerclub.document.toPlainText().isEmpty || 
      mycontroller[0].text.isEmpty
      ){
      validate = false;
      }
      if(formkey[0].currentState!.validate()){
          focus[0].requestFocus();
          isfocus[0] = true;
      }
    }
    else if(isCharity == true){
     if(controllercharity.document.toPlainText().isEmpty || 
      mycontroller[1].text.isEmpty
      ){
      validate = false;
      }
    }
    else if(isTrust == true){
      if(controllertrust.document.toPlainText().isEmpty || 
      mycontroller[2].text.isEmpty
      ){
      validate = false;
      }
    }
    return validate;
  }


  isactivesubs(bool){
    subsPageActive = bool;
notifyListeners();
callsubsviewPutApi(subsPageActive);
  }

  callsubsviewPutApi(bool active)async{
    SubscriptionViewPost post =  new SubscriptionViewPost(
      id: 1, 
      isActive: active == true?1:0, );
      Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
      String meth = 'InnerWheel/SubScriptionIsactive?Id=1';
SubscriptionViewPost.putValues(meth,UserDetails.token, post).then((value) {});
  }

  // call active or inactive api subc page

  callSubsPage()async{
   String meth = "InnerWheel/GetSUbStatus";
   await SubscriptionViewGetApi.getValues(meth).then((value) {
      if(value.stcode!>=200 && value.stcode!<=210){
        if(value.Projectlist != null){
        subsPageActive = value.Projectlist![0].isActive == 1?true:false;
        notifyListeners();
        }
      }
    });
  }

  Future  mapPreviousData()async {
      for(SubscriptionGet data in subsCriptionDetails){
        if(data.id == 1){
          isClub = true;
          isClubFixed = data.isFixedAmount == 1?true:false;
          controllerclub =  getrichTextDataDtails(data.name);
          mycontroller[0].text = data.amount.toStringAsFixed(0);
        }
        if(data.id == 2){
          isCharity = true;
          isCharityFixed = data.isFixedAmount == 1?true:false;
          controllercharity =  getrichTextDataDtails(data.name);
          mycontroller[1].text = data.amount.toStringAsFixed(0);
        }
         if(data.id == 3){
          isTrust = true;
          isTrustFixed= data.isFixedAmount == 1?true:false;
          controllertrust =  getrichTextDataDtails(data.name);
          mycontroller[2].text = data.amount.toStringAsFixed(0);
        }
      }
      notifyListeners();
    }




    /// Login Subs
    /// 
    TextEditingController amtLoginSubs =TextEditingController();

   GlobalKey<FormState> loginSubsFormKey = GlobalKey<FormState>();
  bool isclicked = false;
  initLoginsubs()async{
    amtLoginSubs = TextEditingController();
    getAmount();
  }

  getAmount()async{
    String meth = 'InnerWheel/GetPeriodmasterByMemberId?Id=${UserDetails.memberId}';
    await LoginSubsGetApi.getValues(meth).then((value) {
      if(value.stcode! >= 200 && value.stcode! <= 210 ){
        if(value.Projectlist!= null){
          amtLoginSubs.text = value.Projectlist![0].amount.toStringAsFixed(2);
          notifyListeners();
        }
      }
    });
  }

  validateLoginSubs(){
   
    if(loginSubsFormKey.currentState!.validate()){
      callLoginPostApi();
    }
  }
  
  void callLoginPostApi() async{
     isclicked = true;
    notifyListeners();
     String meth = 'InnerWheel/PostInitialAmount?periodId=${UserDetails.periodID}&Amount=${amtLoginSubs.text}';
    await LoginSubsGetApi.postAmt(meth).then((value) {
       isclicked = false;
    notifyListeners();
      if(value.resCode!>=200 && value.resCode!<=210 ){
        Get.defaultDialog(
          title: 'Success',
          middleText: 'Successfull'
        ).then((value) {
          Get.back();
        });
      }else {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Something went wrong try again..!!'
        );
      }
    });
  }

  clearLoginSetup(){
     amtLoginSubs = TextEditingController();
  }

  // trust pay

   gotoPaymentPage(int contrlamt, int ref)async {
  // if(formkeyDialog.currentState!.validate()){
     PaymentModel paymentModel = new PaymentModel(
        title: "Payment Regarding for Subscripton",
         amount: double.parse(mycontroller[contrlamt].text), 
        reference: 'Subscription pay', typeId: '4',fundId: '3');
      Get.to(()=>PaymentScreen(titles: "Payment",
       payment: paymentModel,FPId: null,));
  // } 
 }
} 