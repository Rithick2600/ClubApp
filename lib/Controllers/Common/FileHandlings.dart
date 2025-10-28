// ignore_for_file: unused_local_variable

import 'dart:io';
import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaDataApi.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Service/FileUpload2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';


enum MediaTypes { Photo, Files, Camera }

abstract mixin class FilesHandling<T extends MediaFiles> implements AbsFileUpload<T> {
// ***  FILE SELECTION METHOD ***

  Future<void> selectFiles(MediaTypes type) async {
    List<File> filesList = [];
    selectedFiles;
    var selectedTytpe = type.name;
    switch (selectedTytpe) {
      case 'Photo':
        filesList = await selectINPhotos();
        selectedFiles.addAll(filesList);
        break;
      case 'Files':
        filesList = await selectINFiles();
        selectedFiles.addAll(filesList);
        break;
      case 'Camera':
        //filesList =   await selectINPhotos();
        break;
    }
    //  Get.back();
  }

  Future<List<File>> selectINPhotos() async {
    List<File> filesList = [];
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.media,
      // allowedExtensions: ['png','jpg','jpeg','webp','pdf'],
    );
    if (result != null) {
      List<File> files = result.paths.map((paths) => File(paths!)).toList();
      filesList = files;
    }
    return filesList;
  }

  Future<List<File>> selectINFiles() async {
    List<File> filesList = [];
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp', 'pdf', 'mp4'],
    );
    if (result != null) {
      List<File> files = result.paths.map((paths) => File(paths!)).toList();
      filesList = files;
    }
    return filesList;
  }

// ***  FILE UPLOAD API ***
  Future<void> fileUpload(
      String token, String urlMethod, List<File> data) async {
    mediaURLS = [];
    for (int i = 0; i < data.length; i++) {
      await FileUpLoadApi.filesend(data[i], token, urlMethod).then((valueres) {
        if (valueres.resCode! >= 200 && valueres.resCode! <= 210) {
          mediaURLS.add(valueres.responceBody!);
        }
      });
    }
  }

// *** SELECTING FILES

  onphotoSelection() async {
    selectFiles(MediaTypes.Photo);
  }

  onfilesSelection() async {
    selectFiles(MediaTypes.Files);
    // Get.back();
  }

// *** MEDIA API

  callPdfApi(String token, int ids,int stcode, String meth,[int? fundID]) async {
    if (stcode >= 200 && stcode <= 210) {
      int statusSuccess = 0;
      for (int i = 0; i < mediaURLS.length; i++) {
    mediaData    = MediaDataApi(
           MediaID: ids,
          mediaType: this.selectedFiles[i].path.split('/').last.toString().
        toLowerCase().contains('pdf')?1:
        this.selectedFiles[i].path.split('/').last.toString().
        toLowerCase().contains('mp4')?2:3, 
          mediaUrl: mediaURLS[i],
          isactive: true,
          stCode: null,
        resmsg: null
        );
       // String meth = 'InnerWheel/PostBookPdf';
        await MediaDataApi.getValues(meth, token, mediaData!)
            .then((bookPDFvalue) {
          if (bookPDFvalue.resCode! >= 200 && bookPDFvalue.resCode! <= 210) {
            statusSuccess = statusSuccess + 1;
          }
        });
      }
      if (statusSuccess == mediaURLS.length) {
        Get.defaultDialog(
                title: 'Alert', middleText: 'Sucessfully Published..!!')
            .then((value) {
              if(fundID == 0){
                Get.back();
              }
              else{
                Get.offAllNamed(RoutesName.dashboard);
              }
         
        });
      } else if (statusSuccess > 0) {
        Get.defaultDialog(title: 'Alert', middleText: 'Partially Published..!!')
            .then((value) {
          // Get.back();
        });
      } else {
        Get.defaultDialog(
       title: 'Alert',middleText: 'Something went wrong try again..!!')
            .then((value) {});
      }
    } else {}
  }   


// *** DOWNLOAD FILE

    Future downLoadMedia(List<T> media) async {
    for (int i = 0; i < media.length; i++) {
      List<String> data = media[i].mediaUrl!.split('/');
     await  downloadFile(media[i].mediaUrl!, data.last);
    }
  }

  Future<File?> downloadFile(String url, String fileName) async {
    HttpClient httpClient = new HttpClient();
    File file;
    String filePath = '';
    String myUrl = '';
  

    try {
      myUrl = url;
      var request = await httpClient.getUrl(Uri.parse(myUrl));
      var response = await request.close();
      if (response.statusCode == 200) {
        var bytes = await consolidateHttpClientResponseBytes(response);
        String dir = (await getTemporaryDirectory()).path;
        filePath = '$dir/$fileName';
        file = File(filePath);
        selectedFiles.add(await file.writeAsBytes(bytes));
      } 
    } catch (ex) {
      filePath = 'Can not fetch url';
    }
  }

}

abstract class AbsFileUpload<T extends MediaFiles> {
  abstract List<File> selectedFiles;

  abstract List<String> mediaURLS;

  abstract MediaDataApi? mediaData;

  Future selectFiles(MediaTypes type);

  Future selectINPhotos();

  Future selectINFiles();

  Future fileUpload(String token, String urlMethod, List<File> data);

  Future callPdfApi(String token,int ids,int stcode,String meth);

  Future downLoadMedia(List<T> media);

  Future downloadFile(String url, String fileName);
}
