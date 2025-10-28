// ignore_for_file: unnecessary_new, prefer_const_constructors

import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/FundModel.dart';
import 'package:clubapp/Models/ServiceModels/GetVoucherData.dart';
import 'package:clubapp/Models/ServiceModels/PostModels/VoucherCreation.dart';
import 'package:clubapp/Pages/MediaPage/Screens/MediaPage.dart';
import 'package:clubapp/Pages/Receipt/Widgets/SearchDropdown.dart';
import 'package:clubapp/Service/ServiceGet.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../Constant/Helper.dart';
import '../Constant/RoutesNames.dart';
import '../Constant/UserDetails.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Models/ServiceModels/VoucherModel/VoucherModel.dart';
import '../Service/FileUpload2.dart';
import '../Service/GetJWTToken.dart';
import '../Service/ServiceDelete.dart';
import '../Widgets/URlPDF.dart';
import '../Widgets/photo_Network_page.dart';

class Vouchercont extends ChangeNotifier {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  Config config = new Config();
  String vocherDateServer = '';
  String invoiceDateServer = '';
  bool isclicked = false;
  List<File> files = [];
  VoucherGet? selectedvoucher;
  List<String> mediaUrls = [];
  List<String> modePayment = ["CASH", "CHEQUE", "ONLINE PAYMENT"];
  String? selectedPaymnt;
  TextEditingController searchTxtCont = new TextEditingController();

  resetAll() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    isclicked = false;
    files = [];
    selectedvoucher = null;
    mediaUrls = [];
    vocherApicalled = false;
    delete = false;
    allvocher = [];
    filtervocher = [];
    searchTxtCont = new TextEditingController();
    selectedPaymnt = null;
    dataSelect = [];
    filterdataSelect = [];
    projectlist = [];
    selectedFProject = 0;
    notifyListeners();
    callvoucherApi();
    callProjectListApi();
  }

  List<VoucherGet> allvocher = [];
  List<VoucherGet> filtervocher = [];
  bool vocherApicalled = false;

  callvoucherApi() async {
    String meth =
        'InnerWheel/GetVoucherlistByPeriodId?PeriodId=${UserDetails.periodID}';
    await GetVoucherMod.getValues(meth).then((value) {
      vocherApicalled = true;
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.allMembers != null) {
          allvocher = value.allMembers!;
          filtervocher = allvocher;
          notifyListeners();
        }
      } else {
        Get.defaultDialog(
            title: 'Alert', middleText: 'Try again something wrong...!!');
      }
    });
    notifyListeners();
  }

  filterList(String v) {
    if (v.isNotEmpty) {
      filtervocher = allvocher
          .where((e) =>
              e.month.toLowerCase().contains(v.toLowerCase()) ||
              e.invoiceName .toLowerCase().contains(v.toLowerCase()) ||
              e.forProject.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filtervocher = allvocher;
      notifyListeners();
    }
  }

  mapValues(VoucherGet voucher) {
    mycontroller[0].text = voucher.docNo;
    mycontroller[1].text = config.alignDateT(voucher.docDate);
    mycontroller[2].text = voucher.amount.toString();
    mycontroller[3].text = voucher.refNo;
    mycontroller[4].text = config.alignDateT(voucher.refDate);
    mycontroller[5].text = voucher.invoiceName;
    mycontroller[6].text = voucher.paidTo;
    mycontroller[7].text = voucher.forProject;
    mycontroller[8].text = voucher.modeofPayment.toString();
    notifyListeners();
  }

  gotoviePage(VoucherMediaMap index) {
    if (index.mediaType == 1) {
      Get.to(() => PDFViewerFromUrl(
            url: index.mediaUrl,
            appbarreq: true,
            title: 'Voucher',
          ));
    } else if (index.mediaType == 3) {
      List<String> data = [];
      for (int i = 0; i < selectedvoucher!.voucherMediaMaps.length; i++) {
        if (selectedvoucher!.voucherMediaMaps[i].mediaType == 3) {
          data.add(selectedvoucher!.voucherMediaMaps[i].mediaUrl);
        }
      }
      Get.to(() => PhotoNetworkPage(index.mediaUrl, data));
    }
  }

  choosedPayment(String vchr) {
    selectedPaymnt = vchr;
    notifyListeners();
  }
// creation

  clearALL() {
    mycontroller[0].clear();
    mycontroller[1].clear();
    mycontroller[2].clear();
    mycontroller[3].clear();
    mycontroller[4].clear();
    mycontroller[5].clear();
    mycontroller[6].clear();
    mycontroller[7].clear();
    mycontroller[8].clear();
  }

  void showDate(BuildContext context, int cont) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1940),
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
      mycontroller[cont].text = chooseddate;
      if (cont == 1) {
        vocherDateServer =
            "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
      } else {
        invoiceDateServer =
            "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
      }
      notifyListeners();
    });
  }

  // cal api

  validateLogin() async {
    if (formkey.currentState!.validate()) {
      isclicked = true;
      notifyListeners();
      String? createBy = (await HelperFunctions.getCreatedBYID()).toString();
      VoucherPostModel voucherPostModel = new VoucherPostModel(
          id: 0,
          periodId: UserDetails.periodID,
          bankId: 0,
          docNo: mycontroller[0].text,
          docDate: vocherDateServer,
          amount: double.parse(mycontroller[2].text),
          paidTo: '', //mycontroller[6].text,
          refNo: mycontroller[3].text,
          refDate: invoiceDateServer,
          remarks: '', //mycontroller[5].text,
          forProject: mycontroller[7].text,
          modeofPayment: selectedPaymnt,
          //int.parse(mycontroller[8].text),
          createdBy: int.parse(createBy),
          createdOn: config.currentDateOnly(),
          updatedBy: int.parse(createBy),
          updatedOn: config.currentDateOnly(),
          status: 0,
          invoice: mycontroller[5].text);

      Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      await fileUpload(UserDetails.token);
      String meth = 'InnerWheel/PostVoucherTrans';
      await VoucherPostModel.getValues(
              meth, res.responceBody!, voucherPostModel)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          callMediaApi(resvalue, res.responceBody!);
          //    isclicked = false;
          // notifyListeners();
//  Get.defaultDialog(
//             title: 'Sucess',
//             middleText: 'voucher Sucessfully created...!!'
//           ).then((value) {
//             Get.back();
//           });
        } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        }
      });
    }
  }

  Future imagetoBinary(ImageSource source) async {
    if (Platform.isIOS) {
      // String _url = "photos-redirect://";
      // if (await canLaunch(_url)) {
      //   launch(_url);
      // }
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      files.add(File(image.path));
      mycontroller[9].text = '     ';
      notifyListeners();
    } else if (Platform.isAndroid) {
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      files.add(File(image.path));
      mycontroller[9].text = '     ';
      notifyListeners();
    }
  }

  getFiels() async {
    isclicked = false;
    notifyListeners();
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.media,
      //allowedExtensions: ['png','jpg','jpeg','webp','pdf'],
    );
    if (result != null) {
      List<File> files = result.paths.map((paths) => File(paths!)).toList();
      // filedata = [];
      for (File fl in files) {
        this.files.add(fl);
      }
      mycontroller[9].text = '  ';
      notifyListeners();
      mycontroller[9].text = ' ';
    }
    notifyListeners();
  }

  openMediafiles(BuildContext context) {
    final theme = Theme.of(context);
    {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Wrap(
            children: [
              SizedBox(
                  height: ScreenSpace.padingHeight(context) * 0.13,
                  width: ScreenSpace.width(context) * 0.35,
                  child: IconButton(
                    color: theme.primaryColor,
                    onPressed: () {
                      getFiels();
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.image,
                      size: 60,
                    ),
                  )),
              SizedBox(
                  height: ScreenSpace.padingHeight(context) * 0.13,
                  width: ScreenSpace.width(context) * 0.4,
                  child: IconButton(
                    color: theme.primaryColor,
                    onPressed: () {
                      imagetoBinary(ImageSource.camera);
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.add_a_photo,
                      size: 60,
                    ),
                  ))
            ],
          );
        },
      );
    }
  }

  deleteFile(int index) {
    if (files.isNotEmpty) {
      files.removeAt(index);
    }
    notifyListeners();
  }

  Future fileUpload(String token) async {
    int statusSuccess = 0;
    mediaUrls = [];
    for (int i = 0; i < this.files.length; i++) {
      await FileUpLoadApi.filesend(this.files[i], token, 'uploadVoucherMedia')
          .then((valueres) {
        if (valueres.resCode! >= 200 && valueres.resCode! <= 210) {
          mediaUrls.add(valueres.responceBody!);
          statusSuccess = statusSuccess + 1;
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
                  title: 'Try again...!!!',
                  middleText: '${valueres.responceBody}')
              .then((value) {});
        }
      });
    }
  }

  callMediaApi(VoucherPostModel resvalue, String token) async {
    if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
      int statusSuccess = 0;
      // mediaUrls = [];
      for (int i = 0; i < mediaUrls.length; i++) {
        VoucherMediaDtos eventstrem = VoucherMediaDtos(
          id: 0,
          projectId: resvalue.id,
          mediaType: this
                  .files[i]
                  .path
                  .split('/')
                  .last
                  .toString()
                  .toLowerCase()
                  .contains('pdf')
              ? 1
              : this
                      .files[i]
                      .path
                      .split('/')
                      .last
                      .toString()
                      .toLowerCase()
                      .contains('mp4')
                  ? 2
                  : 3,
          mediaUrl: mediaUrls[i],
          isActive: true,
          rescode: null,
          resmeg: null,
          // formFiles: filedata[i].fileBytes,
          // medianame:filedata[i].fileName,
        );
        String meth = 'InnerWheel/PostVoucherMediamap';
        await VoucherMediaDtos.getValues(meth, token, eventstrem)
            .then((bookPDFvalue) {
          if (bookPDFvalue.rescode! >= 200 && bookPDFvalue.rescode! <= 210) {
            statusSuccess = statusSuccess + 1;
          } else {
            // statusSuccess = statusSuccess + 1;
          }
        });
      }
      isclicked = false;
      notifyListeners();
      if (statusSuccess == mediaUrls.length) {
        Get.defaultDialog(
                title: 'Alert', middleText: 'Sucessfully Published..!!')
            .then((value) {
          Get.offAllNamed(RoutesName.dashboard);
        });
      } else if (statusSuccess > 0) {
        Get.defaultDialog(title: 'Alert', middleText: 'Partially Published..!!')
            .then((value) {
          // Get.back();
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again..!!')
            .then((value) {});
      }
    } else {}
  }

  // edit

  void mapValueEdit(VoucherGet voucher) async {
//      formkey = GlobalKey<FormState>();
//  mycontroller = List.generate(20, (i) => TextEditingController());
//  isclicked = false;
//  files = [];
//  selectedvoucher=null;
//  mediaUrls = [];
//   voucherapiCalled = false;
    mycontroller[0].text = voucher.docNo;
    mycontroller[1].text = config.alignDateT(voucher.docDate);
    mycontroller[2].text = voucher.amount.toString();
    mycontroller[3].text = voucher.refNo;
    mycontroller[4].text = config.alignDateT(voucher.refDate);
    mycontroller[5].text = voucher.invoiceName;
    mycontroller[6].text = voucher.paidTo;
    mycontroller[7].text = voucher.forProject;
    mycontroller[8].text = voucher.modeofPayment.toString();
    selectedPaymnt = voucher.modeofPayment.toString();
    await downLoadMedia(voucher.voucherMediaMaps);
    notifyListeners();
  }

  Future callDeleteApi(int voucherID, String token) async {
    String url = 'InnerWheel/DeleteVoucherMediaMap?VoucherId=$voucherID';
    await ServiceDelete.callApi(url, token);
  }

  validateUpdate(int periodId, VoucherGet voucher) async {
    if (formkey.currentState!.validate()) {
         isclicked = true;
      notifyListeners();
      String? createBy = (await HelperFunctions.getCreatedBYID()).toString();
      VoucherPostModel voucherPostModel = new VoucherPostModel(
          id: voucher.id,
          periodId: periodId,
          bankId: 0,
          docNo: mycontroller[0].text,
          docDate: config.updateDateTime(mycontroller[1].text),
          amount: double.parse(mycontroller[2].text),
          paidTo: mycontroller[6].text,
          refNo: mycontroller[3].text,
          refDate: config.updateDateTime(mycontroller[4].text),
          remarks: mycontroller[5].text,
          forProject: mycontroller[7].text,
          modeofPayment: selectedPaymnt,
          //int.parse(mycontroller[8].text),
          createdBy: int.parse(createBy),
          createdOn: voucher.createdOn,
          updatedBy: int.parse(createBy),
          updatedOn: config.currentDateOnly(),
          status: 0,
          invoice: mycontroller[5].text);

      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      await callDeleteApi(voucher.id, UserDetails.token);
      await fileUpload(UserDetails.token);
      String meth = 'InnerWheel/PutVouchertrans/${voucher.id}';
      await VoucherPostModel.putValues(
              meth, UserDetails.token, voucherPostModel)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          callMediaApi(resvalue, UserDetails.token);
        } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        }
      });
    }
  }

  refreshafterUpdate() async {
    Get.offAllNamed(RoutesName.dashboard);
  }

  // get voucher number for new voucher
  bool voucherapiCalled = false;

  newVoucherInit() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    isclicked = false;
    files = [];
    selectedvoucher = null;
    mediaUrls = [];
    voucherapiCalled = false;
    getVoucherNo();
  }

  getVoucherNo() async {
    String meth = 'InnerWheel/GetVoucherNumber';
    // Responce res = await GetJWTTokenS.callApi();
    await ServiceGet.callApi(meth, UserDetails.token).then((value) {
      voucherapiCalled = true;
      if (value.resCode! >= 200 && value.resCode! <= 210) {
        mycontroller[0].text = value.responceBody!;
      }
    });
    notifyListeners();
  }

  //

  Future downLoadMedia(List<VoucherMediaMap> media) async {
    files.clear();
    for (int i = 0; i < media.length; i++) {
      List<String> data = media[i].mediaUrl.split('/');
      log("Last word: " + data.last);
      File? fil = await downloadFile(media[i].mediaUrl, data.last);
      files.add(fil!);
      if (files.isNotEmpty) {
        mycontroller[9].text = '   ';
        notifyListeners();
      }
    }
    notifyListeners();
  }

  Future<File?> downloadFile(String url, String fileName) async {
    HttpClient httpClient = new HttpClient();
    File file;
    String filePath = '';
    String myUrl = '';
    File? filesz;

    try {
      myUrl = url;
      var request = await httpClient.getUrl(Uri.parse(myUrl));
      var response = await request.close();
      if (response.statusCode == 200) {
        var bytes = await consolidateHttpClientResponseBytes(response);
        String dir = (await getTemporaryDirectory()).path;
        //(await getApplicationDocumentsDirectory()).path;
        filePath = '$dir/$fileName';
        file = File(filePath);

        // filesz =
        return await file.writeAsBytes(bytes);
        // return filesz;
      } else {
        return filesz;
      }
    } catch (ex) {
      log("messageL: ${ex}");
      filePath = 'Can not fetch url';
    }

    return filesz;
  }

  // *** DELETE VOUCHER ****
  bool delete = false;
  deleteVoucher(int ids) async {
    String meth = 'InnerWheel/DeleteVoucherTrans/$ids';
    delete = true;
    notifyListeners();
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    await ServiceDelete.callApi(meth, UserDetails.token).then((value) {
      delete = false;
      notifyListeners();
      Get.back();
    });
  }

  Future swipeRefreshIndiactor() async {
    resetAll();
  }

  // view media

  gotoMedia(List<VoucherMediaMap> listData) {
    // TODO: implement gotoMedia
    List<MediaFiles> urls = [];

    for (int i = 0; i < listData.length; i++) {
      if (!listData[i].mediaUrl.toString().toString().contains("pdf")) {
        urls.add(MediaFiles(
            mediaType: listData[i].mediaType, mediaUrl: listData[i].mediaUrl));
      }
    }
    Get.to(() => MediaPage(
          titles: 'Media Page',
          urls: urls,
        ));
  }

List<DataSelect> dataSelect = [];
List<DataSelect> filterdataSelect = [];
List<FundByPidm> projectlist = [];
int selectedFProject = 0;
    Future convertDataProject() async {
    dataSelect.clear();
    for (int i = 0; i < projectlist.length; i++) {
      dataSelect.add(DataSelect(
          name: projectlist[i].title, value: projectlist[i].id.toString()));
    }
    filterdataSelect = dataSelect;
    notifyListeners();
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

    void projectSelect(DataSelect name) {
    mycontroller[7].text = name.name;
    selectedFProject = int.parse(name.value);
    notifyListeners();
  }
}
