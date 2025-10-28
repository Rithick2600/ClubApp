// ignore_for_file: unused_local_variable, unnecessary_new, unnecessary_this

import 'dart:io';
import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/Members/GetRandomnumber.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../Constant/Configuration.dart';
import '../Models/DropDown.dart';
import '../Models/ServiceModels/GetAllMembersM.dart';
import '../Models/ServiceModels/PostModels/NewRegPost.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/FileUpload2.dart';
import '../Service/GetJWTToken.dart';

class NewRegCon extends ChangeNotifier
{
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());

 bool isclicked = false;

List<DropDownValue> designationid = [];

String? selectedDesg;

List<DropDownValue> meetingList= [];


String? selectedMeeting;
String? selectDOB;
List<String> mediaUrls =[];
Config config = new Config();

bool editpage = false;
GetAllMembers? selectedMemberEdit;

init()async{
  restAll();
}
   restAll(){
    isclicked = false;
    selectedDesg = null; 
    selectedMeeting = null;
    selectedMemberEdit = null;
    editpage = false;
    formkey = GlobalKey<FormState>();
    image=null;
    mycontroller = List.generate(20, (i) => TextEditingController());
    base65code = '';
    mediaUrls =[];
    randomApi = true;
    initmapvalues();
    notifyListeners();
  //  callRandomApi();
   } 
    bool randomApi = false;
   callRandomApi()async{
    String meth  = 'InnerWheel/GetRandomNumber';
    await GetRandomCode.getValues(meth).then((value) {
        if(value.stcode!>=200 && value.stcode!<=210){
          mycontroller[0].text = value.randomCode.toString();
          notifyListeners();
          randomApi = true;
        }else{
          randomApi = false;
          Get.defaultDialog(title: 'Alert',
          middleText: 'Cannot get Random code try again..!!'
          ).then((value) {
            Get.back();
          });
        }
    });
   }
  
   initmapvalues()async{
    mycontroller[14].text = (await HelperFunctions.getCreatedBYID()).toString();
  notifyListeners();
   }

     validateLogin(){
   
    if(formkey.currentState!.validate()){

      mapValues();
    //    isclicked = true;
    // notifyListeners();
    //   Future.delayed(const Duration(seconds: 2),(){
    //   Get.back();
    //   isclicked = false;
    // notifyListeners();
    // });
    }} 

    desigChoosed(String res){
       selectedDesg = res;
    notifyListeners();
    } 

    propoasedbyChoosed(String res){
    notifyListeners();
    }  

    meetingChoosed(String res){
       selectedMeeting = res;
    notifyListeners();
    }       

    File? image;
    String base65code = '';

    File? panimage;

   
    Future pickImage() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(image == null) return;
    final imageTemp = File(image.path);
    this.image = imageTemp;
    mycontroller[13].text = image.path;
    //  List<int> intdata = this.image!.readAsBytesSync();
        // base65code =  base64Encode(intdata);
        //  log(base65code);

    notifyListeners();
    } on PlatformException catch(e) {
      print('Failed to pick image: $e');
    }
  } 

      Future pickImage2() async {
    try {
      final panimage = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(panimage == null) return;
    final panimageTemp = File(panimage.path);
    this.panimage = panimageTemp;
    mycontroller[19].text = panimage.path;
    //  List<int> intdata = this.image!.readAsBytesSync();
        // base65code =  base64Encode(intdata);
        //  log(base65code);

    notifyListeners();
    } on PlatformException catch(e) {
      print('Failed to pick image: $e');
    }
  } 

    void showDate(BuildContext context,int cont) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1330),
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
      selectDOB = "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      notifyListeners();
    });
  }

 int getdesgId(String val){
    for(int i=0; i<designationid.length; i++){
      if(val == designationid[i].value){
        return designationid[i].code;
      }
    }
    return -1;
  }


 int getmeetingId(String val){
    for(int i=0; i<meetingList.length; i++){
      if(val == meetingList[i].value){
        return meetingList[i].code;
      }
    }
    return -1;
  }

  closeimage(){
     image= null;
     mycontroller[13].clear();
     notifyListeners();
  }

   closeimage2(){
     panimage= null;
     mycontroller[19].clear();
     notifyListeners();
  }




  mapValues()async{
      isclicked = true;
    notifyListeners();
     Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
   String urlpic = await fileUpload(UserDetails.token, this.image!);
   if(urlpic == ''){
     Get.defaultDialog(
              title: 'Try again',
              middleText: "Something went wrong"
            );
    return;
   }
  int proposedID =  (await HelperFunctions.getCreatedBYID())??0;
    GetAllMembers members = new GetAllMembers(
    id: 0, regNo: mycontroller[0].text , firstName: mycontroller[1].text, 
    middleName: '', lastName: mycontroller[2].text, 
    //designationId: 2,//getdesgId(selectedDesg!), 
    mobileNo: mycontroller[3].text, 
    email: mycontroller[4].text, dob: selectDOB!, 
    address: mycontroller[6].text, 
    area: mycontroller[7].text, 
    bloodGroup: mycontroller[9].text, 
    profession: mycontroller[10].text,  
    pan: mycontroller[11].text, 
    spouceName: mycontroller[12].text, 
    profilePicUrl: urlpic, 
   // meetings: getmeetingId(selectedMeeting!),//1mycontroller[2].text, 
    proposedById:proposedID ,
    //int.parse(mycontroller[14].text),//mycontroller[2].text, 
    deviceCode: '', 
    fcmcode: '',
    pincode: mycontroller[8].text,
    address2:mycontroller[18].text,
    educationQualification: mycontroller[15].text,
    memberShipInOtherClubs: mycontroller[16].text, 
    selfIntroduction: mycontroller[17].text, 
    panPicURL: '', 
    designationId: 0, 
    meetings: 0, 
    month: '', 
    designation: '',
    );

      String meth = 'InnerWheel/PostMembersmaster';
     
  await  GetAllMembers.putValues(meth, res.responceBody!,members).then((value){
         isclicked = false;
         notifyListeners();
        if(value.resCode! >= 200 && value.resCode! <=210){
        Get.defaultDialog(
              title: 'Success',
              middleText: 'New Register sucessfully done..!!'
            ).then((value) {
              Get.back();
            });
        }else   if(value.resCode! >= 400 && value.resCode! <=410){
          //log("Errrrr: ${value.erros!.errors.membersMasterDob.first}");
            Get.defaultDialog(
              title: 'Try again',
              middleText: value.responceBody!
            );
        }else {
           Get.defaultDialog(
              title: 'Try again',
              middleText: 'Server error try after some time...!!'
            );
        }
      });
  }
    Future<String>  fileUpload(String token, File image )async{
    String  result ='';
      await FileUpLoadApi.filesend(image,token,'UploadProfilePic').then((valueres){
        if(valueres.resCode!>=200 && valueres.resCode! <=210){
        result = valueres.responceBody!;
        }else{
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
            title: 'Try again...!!!',
            middleText: '${valueres.responceBody}'
          ).then((value){

          });
        }
      });
  return result;
    }



  String design(int id){
    String   iddes = '';
    for(int i=0; i<Default.designationdata.length; i++){
      if(Default.designationdata[i].id == id){
           iddes = Default.designationdata[i].designation;
      }
    }
     return iddes;
  }

   

     String meeting(int id){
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
    mycontroller[3].text =  members.mobileNo; //design(members.designationId);//members.designation;
    mycontroller[4].text = members.email;
    mycontroller[5].text = config.alignDateT( members.dob);
    mycontroller[6].text = members.address;
    mycontroller[7].text = members.area;
    mycontroller[8].text = members.pincode;//pincode
    mycontroller[9].text = members.bloodGroup;
    mycontroller[10].text = members.profession;
    mycontroller[11].text =members.pan;
    mycontroller[12].text = members.spouceName;
    mycontroller[13].text = '  ';//meeting type
    selectedMeeting = meeting(members.meetings);
    editpage = true;
    selectedMemberEdit = members;
     mycontroller[18].text = members.address2;
     mycontroller[15].text = members.educationQualification;
     mycontroller[16].text = members.memberShipInOtherClubs;
     mycontroller[17].text = members.selfIntroduction;
     mycontroller[14].text = members.proposedById.toString();
    //  mycontroller[13].text =
  //  mycontroller[14].text = 
   // mycontroller[15].text = members.proposedById.toString();
   // selectedDesg = design(members.designationId);
notifyListeners();
downLoadMedia(members.profilePicUrl, members.panPicURL);
  }


   Future downLoadMedia(String media, String panpic)async{

List<String> data  =  media.split('/'); 
List<String> data2  =  panpic.split('/'); 

   
File? fil = await   downloadFile(media,data.last);
File? fil2 = await   downloadFile(panpic,data2.last);

if(fil != null){
   image = fil;
}
if(fil2 != null){
   panimage = fil2;
}
notifyListeners();
    }


   Future<File?> downloadFile(String url, String fileName) async {
        HttpClient httpClient = new HttpClient();
        File file;
        String filePath = '';
        String myUrl = '';
        File ?filesz;
    
        try {
          myUrl = url;
          var request = await httpClient.getUrl(Uri.parse(myUrl));
          var response = await request.close();
          if(response.statusCode == 200) {
            var bytes = await consolidateHttpClientResponseBytes(response);
            String dir = (await getTemporaryDirectory()).path;
            //(await getApplicationDocumentsDirectory()).path;
            filePath = '$dir/$fileName';
            file = File(filePath);
            
         // filesz =  
         return   await file.writeAsBytes(bytes);
        // return filesz;
          }
          else {
            return filesz;
          }
        }
        catch(ex){
          filePath = 'Can not fetch url';
        }
    
         return filesz;
      }


 //post edit

   editpostValues(GetAllMembers selectedMember)async{
    if(formkey.currentState!.validate()){
      isclicked = true;
    notifyListeners();
     Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
    String urlpic = '';
    String panurlpic = '';
   if(this.image!= null){
    urlpic = await fileUpload(UserDetails.token,this.image!);
   }

   if(this.panimage != null){
    panurlpic = await fileUpload(res.responceBody!,this.panimage!);
   }

  //  if(urlpic == ''){
  //    Get.defaultDialog(
  //             title: 'Try again',
  //             middleText: "Something went wrong"
  //           );
  //   return;
  //  }
  int proposedID =  (await HelperFunctions.getCreatedBYID()) ??0;
    GetAllMembers members = new GetAllMembers(
    id: selectedMember.id, regNo: mycontroller[0].text , firstName: mycontroller[1].text, 
    middleName: '', lastName: mycontroller[2].text, 
   // designationId: selectedMember.designationId,//getdesgId(selectedDesg!), 
    mobileNo: mycontroller[3].text, 
    email: mycontroller[4].text, dob: config.updateDateTime(mycontroller[5].text), 
    address: mycontroller[6].text, 
    area: mycontroller[7].text, 
    bloodGroup: mycontroller[9].text, 
    profession: mycontroller[10].text,  
    pan: mycontroller[11].text, 
    spouceName: mycontroller[12].text, 
    profilePicUrl: urlpic, 
   // meetings: getmeetingId(selectedMeeting!),//1mycontroller[2].text, 
    proposedById:proposedID ,
    deviceCode: selectedMember.deviceCode, 
    fcmcode: selectedMember.fcmcode,
    pincode: mycontroller[8].text, 
    address2:mycontroller[18].text,
    educationQualification: mycontroller[15].text,
    memberShipInOtherClubs: mycontroller[16].text, 
    selfIntroduction: mycontroller[17].text, 
    panPicURL: panurlpic, 
    designationId: 0, 
    meetings: 0, 
    month: '', 
    designation: '',
    );

      String meth = 'InnerWheel/PutMembersMaster/${selectedMember.id}';
     
  await  GetAllMembers.putValues(meth, res.responceBody!,members).then((value){
         isclicked = false;
         notifyListeners();
        if(value.resCode! >= 200 && value.resCode! <=210){
        Get.defaultDialog(
              title: 'Success',
              middleText: 'Update sucessfully..!!'
            ).then((value) {
              Get.back();
            });
        }else   if(value.resCode! >= 400 && value.resCode! <=410){
            Get.defaultDialog(
              title: 'Try again',
              middleText: value.responceBody!
            );
        }else {
           Get.defaultDialog(
              title: 'Try again',
              middleText: 'Server error try after some time...!!'
            );
        }
      });
  }
   }
}