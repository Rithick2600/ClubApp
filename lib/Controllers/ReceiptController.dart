// ignore_for_file: prefer_interpolation_to_compose_strings, unnecessary_new

import 'dart:developer';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Models/ServiceModels/RecieptModel/GetAllReceipt.dart';
import 'package:clubapp/Models/ServiceModels/RecieptModel/NewMemberRecieptPost.dart';
import 'package:clubapp/Models/ServiceModels/RecieptModel/ReceiptModelPost.dart';
import 'package:clubapp/Service/ServiceDelete.dart';
import 'package:clubapp/Service/ServiceGet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Constant/RoutesNames.dart';
import '../Constant/UserDetails.dart';
import '../Models/ServiceModels/FundModel/FundModel.dart';
import '../Models/ServiceModels/GetAllMembersM.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Pages/Receipt/Widgets/SearchDropdown.dart';
import '../Service/GetJWTToken.dart';

class ReceiptCon extends ChangeNotifier {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  TextEditingController searchTxtCont = new TextEditingController();
  Config config = new Config();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());

  List<String> modePayment = ["CASH", "IMPS", "NEFT", "UPI", "BANK TRANSFER"];
  String? selectedPaymnt;
  String? selectedPaymntNewMemPay;

  List<GetAllMembers> allMembers = [];
  List<GetAllMembers> filterallMembers = [];

  String? selectMembers;

  List<DataSelect> dataSelect = [];
  List<DataSelect> filterdataSelect = [];

  List<FundByPidm> projectlist = [];

  List<RecieptGetAll> getAllReceipt = [];
  List<RecieptGetAll> filterAllReceipt = [];

  List<NewMemRecieptPost> getAllNewMemReceipt = [];
  List<NewMemRecieptPost> filtergetAllNewMemReceipt = [];

  int selectedFProject = 0;
  int selecteddonar = 0;

  bool isUpdate = false;
  bool isbtnClicked = false;



  RecieptGetAll? Selectedreciept;

  String membermode = '1';

  String apicalledRecipt1 = '';
  String apicalledRecipt2 = '';

  resetAll() {
    formkey = GlobalKey<FormState>();
    searchTxtCont = new TextEditingController();
    mycontroller = List.generate(20, (i) => TextEditingController());
    allMembers = [];
    dataSelect = [];
    filterdataSelect = [];
    projectlist = [];
    filterallMembers = [];
    selectMembers = null;
    selectedFProject = 0;
    selecteddonar = 0;
    selectedPaymnt = null;
    getAllReceipt = [];
    filterAllReceipt = [];
    isUpdate = false;
    Selectedreciept = null;
    membermode = '1';
    selectedPaymntNewMemPay = null;
    apicalledRecipt1 = '';
    apicalledRecipt2 = '';
    delete = false;
    getAllNewMemReceipt = [];
    filtergetAllNewMemReceipt = [];
    isbtnClicked = false;
    getAllReceiptApi();
    getNewMemReciept();
  }

  Future swipeRefreshIndiactorReceipt() async {
    resetAll();
  }

  getAllReceiptApi() async {
    String meth = "InnerWheel/GetReceipt?periodId=${UserDetails.periodID}";
    await GetALLReceiptApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.getAllReceipt != null) {
          apicalledRecipt1 = '';
          getAllReceipt = value.getAllReceipt!;
          filterAllReceipt = getAllReceipt;
          notifyListeners();
        } else {
          apicalledRecipt1 = 'No data found create a receipt to show..!!';
        }
      } else {
        apicalledRecipt1 = 'Something went wrong try again..!!';
      }
    });
    notifyListeners();
  }

  filterreceipt(String v) {
    if (v.isNotEmpty) {
      filterAllReceipt = getAllReceipt
          .where((e) =>
              e.name.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.NonMemberName.toLowerCase().contains(v.toLowerCase()) ||
              e.referanceProjectName.toLowerCase().contains(v.toLowerCase()) ||
              e.month.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterAllReceipt = getAllReceipt;
      notifyListeners();
    }
  }

  filterreceiptNM(String v) {
    if (v.isNotEmpty) {
      filtergetAllNewMemReceipt = getAllNewMemReceipt
          .where((e) =>
              e.name.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo.toString().contains(v.toLowerCase()) ||
              e.month.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filtergetAllNewMemReceipt = getAllNewMemReceipt;
      notifyListeners();
    }
  }

  getNewMemReciept() async {
    String meth =
        "InnerWheel/GetMemberRegisterReciept?periodId=${UserDetails.periodID}";

    await GetALLNewMemberReceiptApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.getAllReceipt != null) {
          getAllNewMemReceipt = value.getAllReceipt!;
          filtergetAllNewMemReceipt = getAllNewMemReceipt;
        } else {
          apicalledRecipt2 = 'No data found create a receipt to show..!!';
        }
      } else {
        apicalledRecipt2 = 'Something wrong try again..!!';
      }
    });
    notifyListeners();
  }

  choosedPayment(String vchr) {
    selectedPaymnt = vchr;
    notifyListeners();
  }

  choosedMember(String vchr) {
    selectMembers = vchr;
    notifyListeners();
  }

  mapValues(RecieptGetAll reciept) {
    if (reciept.memberId != 0) {
      Selectedreciept = reciept;
      selectedFProject = reciept.fprojectId;
      mycontroller[0].text = reciept.receiptNo.toString();
      mycontroller[1].text = config.alignDateT(reciept.donationDt);
      mycontroller[2].text = reciept.amount.toString();
      mycontroller[3].text = reciept.name;
      mycontroller[4].text = reciept.address;
      mycontroller[5].text = reciept.area;
      mycontroller[6].text = reciept.pinCode;
      mycontroller[7].text = reciept.mobileNo;
      mycontroller[8].text = reciept.email;
      mycontroller[9].text = reciept.pan;
      // mycontroller[10].text = recieptList[0].amountinWords;
      mycontroller[11].text = reciept.remarks;
      mycontroller[12].text = reciept.referanceProjectName;
      mycontroller[13].text = reciept.modeOfPayment;
      isUpdate = true;
      membermode = "1";
    } else {
      Selectedreciept = reciept;
      selectedFProject = reciept.fprojectId;
      mycontroller[0].text = reciept.receiptNo.toString();
      mycontroller[1].text = config.alignDateT(reciept.donationDt);
      mycontroller[2].text = reciept.amount.toString();
      mycontroller[3].text = reciept.referanceMemberName.toString();
      mycontroller[4].text = reciept.nonmemberAddres;
      mycontroller[5].text = reciept.city;
      mycontroller[6].text = reciept.nonMemeberPincode;
      mycontroller[7].text = reciept.nonMemeberMobile;
      mycontroller[8].text = reciept.nonMemeberEmail;
      mycontroller[9].text = reciept.nonmememberPan;
      // mycontroller[10].text = recieptList[0].amountinWords;
      mycontroller[11].text = reciept.remarks;
      mycontroller[12].text = reciept.referanceProjectName;
      mycontroller[13].text = reciept.modeOfPayment;
      mycontroller[14].text = reciept.NonMemberName;
      selecteddonar = reciept.referanceMemberId;
      isUpdate = true;
      membermode = "2";
    }
    notifyListeners();
  }

  paymentMode(String values) {
    membermode = values;
    if (membermode == "2") {
      mycontroller[4].clear();
      mycontroller[5].clear();
      mycontroller[6].clear();
      mycontroller[7].clear();
      mycontroller[8].clear();
      mycontroller[9].clear();
    }
    notifyListeners();
  }

// ! MEMBER MASTER API

  callMembersApi() async {
    String url = 'InnerWheel/GEtallMembersmater';
    await GetAllMemModel.getValues(url).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.allMembers != null) {
          log("datta: ${value.allMembers![0].address}");
          allMembers = value.allMembers!;
          filterallMembers = allMembers;
          notifyListeners();
        } else {
          Get.defaultDialog(title: "Alert", middleText: "No data found..!!")
              .then((value) {
            Get.back();
          });
        }
      } else {
        Get.defaultDialog(title: "Alert", middleText: "${value.errorMsg}")
            .then((value) {
          Get.back();
        });
      }
    });
  }

  Future callProjectListApi() async {
    String meth =
        'InnerWheel/GetallFprojectmaster?PeriodId=${UserDetails.periodID}';
    await FundApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          projectlist = value.Projectlist!;
          notifyListeners();
        } 
        // else {
        //   Get.defaultDialog(
        //           title: 'No Data Found',
        //           middleText:
        //               'No fund projects found..!! \nCreate new Fund Projects and check here..!!')
        //       .then((value) {
        //     Get.back();
        //   });
        // }
        notifyListeners();
      } else {
        Get.defaultDialog(title: '${value.errorMsg}').then((value) {
          Get.back();
        });
      }
    });
  }

//  Future convterDataDonar()async{
//   dataSelect.clear();
//     for(int i=0; i<allMembers.length; i++){
//       dataSelect.add(DataSelect(name:  allMembers[i].firstName +" "+ allMembers[i].lastName,
//         value: allMembers[i].id.toString()));
//     }
//   filterdataSelect =  dataSelect;
//     notifyListeners();
//   }

  Future convertDataProject() async {
    dataSelect.clear();
    for (int i = 0; i < projectlist.length; i++) {
      dataSelect.add(DataSelect(
          name: projectlist[i].title, value: projectlist[i].id.toString()));
    }
    filterdataSelect = dataSelect;
    notifyListeners();
  }

  filterList(String v) {
    if (v.isNotEmpty) {
      filterdataSelect = dataSelect
          .where(
              (e) => e.name.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterdataSelect = dataSelect;
      notifyListeners();
    }
  }

  filterListDonar(String v) {
    if (v.isNotEmpty) {
      filterallMembers = allMembers
          .where((e) =>
              e.firstName.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.email.toString().toLowerCase().contains(v.toLowerCase()) ||
              e.mobileNo.toString().toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterallMembers = allMembers;
      notifyListeners();
    }
  }

  void donarSelect(GetAllMembers data) {
    mycontroller[3].text = data.firstName + " " + data.lastName;
    selecteddonar = data.id;
    if (membermode == "1") {
      mycontroller[4].text = data.address;
      mycontroller[5].text = data.area;
      mycontroller[6].text = data.pincode;
      mycontroller[7].text = data.mobileNo;
      mycontroller[8].text = data.email;
      mycontroller[9].text = data.pan;
    }
    notifyListeners();
  }

  void projectSelect(DataSelect name) {
    mycontroller[12].text = name.name;
    selectedFProject = int.parse(name.value);
    notifyListeners();
  }

  void showDate(BuildContext context, int cont, [bool? isnewmem]) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2050),
    ).then((value) {
      if (value == null) {
        return;
      }
      String chooseddate = value.toString();
      var date = DateTime.parse(chooseddate);
      chooseddate = "";
      chooseddate =
          "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
      if (isnewmem == true) {
        newMemCon[cont].text = chooseddate;
      } else {
        mycontroller[cont].text = chooseddate;
      }
      notifyListeners();
    });
  }

  // ?  POST NEW RECEIPT
  validateCreate() async {
    if (formkey.currentState!.validate()) {
      isbtnClicked = true;
      notifyListeners();
      RecieptPost post;
      if (membermode == "1") {
        post = new RecieptPost(
          id: 0,
          periodId: UserDetails.periodID,
          memberId: selecteddonar,
          receiptNo: mycontroller[0].text,
          donationDt: config.updateDateTime(mycontroller[1].text),
          fprojectId: selectedFProject,
          amount: double.parse(mycontroller[2].text),
          modeOfPayment: selectedPaymnt,
          referenceNo: '',
          remarks: mycontroller[11].text,
          address: null,
          city: null,
          email: null,
          isNonMember: 0,
          mobileNo: null,
          panNo: null,
          pincode: null,
          referanceMemberId: null,
          referanceProjectName: mycontroller[12].text,
          nonMemberName: null,
        );
      } else {
        post = new RecieptPost(
          id: 0,
          periodId: UserDetails.periodID,
          memberId: 0,
          receiptNo: mycontroller[0].text,
          donationDt: config.updateDateTime(mycontroller[1].text),
          fprojectId: selectedFProject,
          amount: double.parse(mycontroller[2].text),
          modeOfPayment: selectedPaymnt,
          referenceNo: '',
          remarks: mycontroller[11].text,
          address: mycontroller[4].text,
          city: mycontroller[5].text,
          email: mycontroller[8].text,
          isNonMember: 1,
          mobileNo: mycontroller[7].text,
          panNo: mycontroller[9].text,
          pincode: mycontroller[6].text,
          referanceMemberId: selecteddonar,
          referanceProjectName: mycontroller[12].text,
          nonMemberName: mycontroller[13].text,
        );
      }

      Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      String meth = 'InnerWheel/PostDonation';
      await RecieptPost.getValues(meth, UserDetails.token, post).then((value) {
        isbtnClicked = false;
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          Get.defaultDialog(
                  title: 'Alert', middleText: 'Sucessfully Published..!!')
              .then((value) {
            Get.offAllNamed(RoutesName.dashboard);
          });
        } else {
          Get.defaultDialog(
                  title: 'Alert', middleText: 'Something went wrong..!!')
              .then((value) {});
        }
      notifyListeners();

      });
    }
  }

  // ! MAP EDIT

  mapEdit(RecieptGetAll? reciept) {
    if (reciept == null) {
      return;
    }
    if (reciept.memberId != 0) {
      membermode = "1";
      Selectedreciept = reciept;
      mycontroller[0].text = reciept.receiptNo.toString();
      mycontroller[1].text = config.alignDateT(reciept.donationDt);
      mycontroller[2].text = reciept.amount.toString();
      mycontroller[3].text = reciept.name;
      mycontroller[4].text = reciept.address;
      mycontroller[5].text = reciept.area;
      mycontroller[6].text = reciept.pinCode;
      mycontroller[7].text = reciept.mobileNo;
      mycontroller[8].text = reciept.email;
      mycontroller[9].text = reciept.pan;
      // mycontroller[10].text = recieptList[0].amountinWords;
      mycontroller[11].text = reciept.remarks;
      mycontroller[12].text = reciept.referanceProjectName;
      mycontroller[13].text = reciept.NonMemberName;
      isUpdate = true;
      membermode = "1";
      selectedPaymnt =
          reciept.modeOfPayment.isEmpty ? null : reciept.modeOfPayment;
    } else {
      membermode = "2";
      selecteddonar = reciept.referanceMemberId;
      Selectedreciept = reciept;
      mycontroller[0].text = reciept.receiptNo.toString();
      mycontroller[1].text = config.alignDateT(reciept.donationDt);
      mycontroller[2].text = reciept.amount.toString();
      mycontroller[3].text = reciept.referanceMemberName.toString();
      mycontroller[4].text = reciept.nonmemberAddres;
      mycontroller[5].text = reciept.city;
      mycontroller[6].text = reciept.nonMemeberPincode;
      mycontroller[7].text = reciept.nonMemeberMobile;
      mycontroller[8].text = reciept.nonMemeberEmail;
      mycontroller[9].text = reciept.nonmememberPan;
      // mycontroller[10].text = recieptList[0].amountinWords;
      mycontroller[11].text = reciept.remarks;
      mycontroller[12].text = reciept.referanceProjectName;
      mycontroller[13].text = reciept.NonMemberName;
      mycontroller[14].text = reciept.NonMemberName;
      selectedPaymnt =
          reciept.modeOfPayment.isEmpty ? null : reciept.modeOfPayment;
      isUpdate = true;
      membermode = "2";
    }

    notifyListeners();
  }

  //InnerWheel/PutDonation/1

  validateUpdate() async {
    if (formkey.currentState!.validate()) {
         isbtnClicked = true;
      notifyListeners();
      RecieptPost post;
      if (membermode == "1") {
        post = new RecieptPost(
          id: Selectedreciept!.receipt,
          periodId: UserDetails.periodID,
          memberId:
              selecteddonar != 0 ? selecteddonar : Selectedreciept!.memberId,
          receiptNo: mycontroller[0].text,
          donationDt: config.updateDateTime(mycontroller[1].text),
          fprojectId: selectedFProject != 0
              ? selectedFProject
              : Selectedreciept!.fprojectId,
          amount: double.parse(mycontroller[2].text),
          modeOfPayment: selectedPaymnt,
          referenceNo: '',
          remarks: mycontroller[11].text,
          address: null,
          city: null,
          email: null,
          isNonMember: 0,
          mobileNo: null,
          panNo: null,
          pincode: null,
          referanceMemberId: null,
          referanceProjectName: mycontroller[12].text,
          nonMemberName: null,
        );
      } else {
        post = new RecieptPost(
          id: Selectedreciept!.receipt,
          periodId: UserDetails.periodID,
          memberId: 0,
          receiptNo: mycontroller[0].text,
          donationDt: config.updateDateTime(mycontroller[1].text),
          fprojectId: selectedFProject != 0
              ? selectedFProject
              : Selectedreciept!.fprojectId,
          amount: double.parse(mycontroller[2].text),
          modeOfPayment: selectedPaymnt,
          referenceNo: '',
          remarks: mycontroller[11].text,
          address: mycontroller[4].text,
          city: mycontroller[5].text,
          email: mycontroller[8].text,
          isNonMember: 1,
          mobileNo: mycontroller[7].text,
          panNo: mycontroller[9].text,
          pincode: mycontroller[6].text,
          referanceMemberId:
              selecteddonar != 0 ? selecteddonar : Selectedreciept!.memberId,
          referanceProjectName: mycontroller[12].text,
          nonMemberName: mycontroller[13].text,
        );
      }

      Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      String meth = 'InnerWheel/PutDonation/${Selectedreciept!.receipt}';
      await RecieptPost.updateValues(meth, UserDetails.token, post)
          .then((value) {
        isbtnClicked = false;
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          Get.defaultDialog(
                  title: 'Alert', middleText: 'Sucessfully Updated..!!')
              .then((value) {
            Get.offAllNamed(RoutesName.dashboard);
          });
        } else {
          Get.defaultDialog(
                  title: 'Alert', middleText: 'Something went wrong..!!')
              .then((value) {});
        }
      notifyListeners();
      });
    }
  }

  // !  **** NEW MEMBER RECIEPTS ****
  List<TextEditingController> newMemCon =
      List.generate(20, (i) => TextEditingController());
  TextEditingController searchTxtNewMem =  new TextEditingController();

  GlobalKey<FormState> newMemformkey = GlobalKey<FormState>();
  bool delete = false;
  bool isbtnnewclicked = false;

  bool editNewMem = false;

  newMemReswt() {
    newMemCon = List.generate(20, (i) => TextEditingController());
    selectedPaymntNewMemPay = null;
    delete = false;
    editNewMem = false;
    isbtnnewclicked = false;
    searchTxtNewMem = new TextEditingController();
    getNewMemReciept();
    notifyListeners();
  }

  getVoucherNo(bool? isnewmember,bool? isnewreceipt) async {
    if (isnewreceipt == true) {
      String meth = 'InnerWheel/GetRecieptNumber';
      // Responce res = await GetJWTTokenS.callApi();
      await ServiceGet.callApi(meth, UserDetails.token).then((value) {
        // voucherapiCalled = true;
        if (value.resCode! >= 200 && value.resCode! <= 210) {
          if(isnewmember == false){
          mycontroller[0].text = value.responceBody!;
          }else{
          newMemCon[0].text = value.responceBody!;
          }
        }
      });
    }
    notifyListeners();
  }

  choosedPaymentModeNW(String vchr) {
    selectedPaymntNewMemPay = vchr;
    notifyListeners();
  }

  postNewMemberReceipt() async {
    if(newMemformkey.currentState!.validate()){
    isbtnnewclicked = true;
    notifyListeners();
    NewMemRecieptPost data = new NewMemRecieptPost(
        periodId: UserDetails.periodID,
        mobileNo: newMemCon[3].text,
        receiptNo: newMemCon[0].text,
        donationDt: config.updateDateTime(newMemCon[1].text),
        amount: double.parse(newMemCon[2].text),
        modeOfPayment: selectedPaymntNewMemPay,
        referanceProjectName: "New Member Register");

    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    String meth = 'InnerWheel/CreateNewmemeberReciept';

    await NewMemRecieptPost.postdata(meth, UserDetails.token, data)
        .then((value) {
          isbtnnewclicked = false;
          notifyListeners();
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        Get.defaultDialog(
                title: 'Successfully created',
                middleText: 'Successfully recipt created..!!')
            .then((value) {
          Get.offAllNamed(RoutesName.dashboard);
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again later..!!')
            .then((value) {});
      }
    });
    }
  }

  mapview(NewMemRecieptPost recieptdata) {
    newMemCon[0].text = recieptdata.receiptNo.toString();
    newMemCon[1].text = config.alignDateT(recieptdata.donationDt.toString());
    newMemCon[2].text = recieptdata.amount!.toStringAsFixed(2);
    newMemCon[3].text = recieptdata.mobileNo.toString();
    selectedPaymntNewMemPay =
        recieptdata.modeOfPayment!.isEmpty ? null : recieptdata.modeOfPayment;
// Get.to(()=> NewMemberReceipt(titles: 'Receipt Details',isMap: false,));
    notifyListeners();
  }

  // *** DELETE RECIEPT ****

  deleteReceipt(int ids) async {
    String meth = 'InnerWheel/DeleteDonation/$ids';
    delete = true;
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    await ServiceDelete.callApi(meth, UserDetails.token).then((value) {
      delete = false;
      notifyListeners();
      Get.offAllNamed(RoutesName.dashboard);
    });
  }

  // *** EDIT ***

  void enableEdit() {
    editNewMem = true;
    notifyListeners();
  }

  editNewMemberReceipt(String recieptno) async {
    if(newMemformkey.currentState!.validate()){
    isbtnnewclicked = true;
    notifyListeners();
    NewMemRecieptPost data = new NewMemRecieptPost(
        periodId: UserDetails.periodID,
        mobileNo: newMemCon[3].text,
        receiptNo: newMemCon[0].text,
        donationDt: config.updateDateTime(newMemCon[1].text),
        amount: double.parse(newMemCon[2].text),
        modeOfPayment: selectedPaymntNewMemPay,
        referanceProjectName: "New Member Register");
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    String meth = 'InnerWheel/UpdateNewMemebrReciept/$recieptno';

    await NewMemRecieptPost.updateValues(meth, UserDetails.token, data)
        .then((value) {
          isbtnnewclicked = false;
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        Get.defaultDialog(
                title: 'Successfully created',
                middleText: 'Successfully recipt created..!!')
            .then((value) {
          Get.offAllNamed(RoutesName.dashboard);
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again later..!!')
            .then((value) {});
      }
    notifyListeners();

    });
    }
  }

  //
  //*** VALIDATIONS ****

  bool isValidPanCardNo(String panCardNo) {
    String regex = "[A-Z]{5}[0-9]{4}[A-Z]{1}";

    final alphanumeric = RegExp(regex);

    if (panCardNo == 'null') {
      return false;
    }

    print("datatta: " + alphanumeric.hasMatch('$panCardNo').toString());
    return alphanumeric.hasMatch('$panCardNo');
  }

  Future swipeRefreshIndiactorReceiptNM() async {
    newMemReswt();
  }
}
