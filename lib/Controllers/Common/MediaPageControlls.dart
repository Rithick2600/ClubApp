
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Controllers/Common/AbsMediaContoll.dart';
import 'package:clubapp/Pages/MediaPage/Screens/MediaPage.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:clubapp/Widgets/VideoPlayer.dart';
import 'package:clubapp/Widgets/photo_Network_page.dart';
import 'package:get/get.dart';

 abstract mixin class MediaControllData<T extends MediaFiles> implements MediaControll<T>{

  @override
  gotoViewPage(T data, List<T> ListMedia) {
    // TODO: implement gotoViewPage
    // throw UnimplementedError();
       if(data.mediaType == 1){
      Get.to(()=>PDFViewerFromUrl(url: data.mediaUrl!, appbarreq: true,title: '',));
    }else if(data.mediaType == 3){
       List<String> mediaUrls =[]; 
      for(int i=0; i<ListMedia.length; i++){
        if(ListMedia[i].mediaType == 3
        ){
           mediaUrls.add(ListMedia[i].mediaUrl!);
        }
      } Get.to(()=>PhotoNetworkPage(data.mediaUrl!,mediaUrls));
    }else if(data.mediaType == 2){
      Get.to(()=>VideoPlayerPage(filePath:data.mediaUrl!,));
    }
  }

  @override
  gotoMedia( List<T> listData) {
    // TODO: implement gotoMedia
          List<MediaFiles> urls = [ ];

                                        for(int i=0; i<listData.length; i++){
                                          if(!listData[i].mediaUrl.toString().toString().contains("pdf")){
                                            urls.add(MediaFiles(
                                            mediaType: listData[i].mediaType,
                                             mediaUrl: listData[i].mediaUrl));
                                          }
                                          
                                        }
                                  Get.to(()=>MediaPage(titles: 'Media Page', urls: urls,));  

  }
}





