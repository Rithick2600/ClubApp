import 'package:chewie/chewie.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Widgets/NewAppBar.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../Widgets/VideoPlayer.dart';

class MediaPage extends StatefulWidget {
  MediaPage({super.key, required this.titles, required this.urls});
  String titles;
  final List<MediaFiles> urls;
  @override
  State<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends State<MediaPage> {
  late ChewieController chewieController;
  late VideoPlayerController videoPlayerController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadVideo();
    
  }
List<MediaFilesViewer> data = [];
  loadVideo() {
    for (int i = 0; i < widget.urls.length; i++) {
      if (widget.urls[i].mediaType == 2) {
        data.add(MediaFilesViewer(
          mediaType: widget.urls[i].mediaType!, 
          mediaUrl: widget.urls[i].mediaUrl!, 
          chewieController:  chewieController = ChewieController(
            cupertinoProgressColors:ChewieProgressColors(),
            autoInitialize :true,
          videoPlayerController: VideoPlayerController.networkUrl(
        Uri.parse(widget.urls[i].mediaUrl!)),
          aspectRatio: 3 / 2,
          autoPlay: false,
          looping: false,
        ), 
        videoPlayerController: videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(widget.urls[i].mediaUrl!))
          ));
      }else {
         data.add(MediaFilesViewer(
          mediaType: widget.urls[i].mediaType!, 
          mediaUrl: widget.urls[i].mediaUrl!, 
          chewieController:  null,
          videoPlayerController: null,
          ));
      }
    }
    setState(() { });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          widget.titles,
          theme,
          context,
        ),
        body: Container(
          alignment: Alignment.center,
          width: ScreenSpace.width(context),
         height: ScreenSpace.bodyheight(context),
        //  color: Colors.red,
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
             children: [

               Container(  
              width: ScreenSpace.width(context),
              height: ScreenSpace.bodyheight(context)*0.7,

                child: _swiper()),
             ],
           ),
        ));
  }

  Swiper _swiper() {
    return Swiper(
      outer: false,
      loop: false,
      itemBuilder: (context, i) {
        return (widget.urls[i].mediaType == 3)
            ?  InteractiveViewer(
                          maxScale: 4.0,
              child: Image.network(
                data[i].mediaUrl!,
                 // widget.urls[i].mediaUrl!,
                  fit: BoxFit.contain,
                ),
            )
            : (widget.urls[i].mediaType == 2)
            ?InkWell(
              onTap: (){
                Get.to(()=>VideoPlayerPage(filePath: 
                 data[i].mediaUrl!,));
              },
              child: Chewie(
                  controller: data[i].chewieController!
                  //chewieController,
                ),
            ):
               InkWell(
                onTap: (){
                  print("object");
                   Get.to(()=>PDFViewerFromUrl(url: data[i].mediaUrl!, appbarreq: true,title: 'Projects',));
                },
                 child: Stack(
                   children: [
                     PDFViewerFromUrl(url: 
                     data[i].mediaUrl!,appbarreq:false,title: 'Project',),
                   InkWell(
                onTap: (){
                  print("object");
                   Get.to(()=>PDFViewerFromUrl(url: data[i].mediaUrl!, appbarreq: true,title: 'Projects',));
                },
                     child: Container(
                      
                     ),
                   )
                   ],
                 ),
               );
      },
      autoplay: false,
      duration: 300,
      pagination: new SwiperPagination(margin: new EdgeInsets.all(5.0)),
      itemCount:data.length
      // widget.urls.length,
    );
  }
}


class MediaFilesViewer {
  int? mediaType;
  String? mediaUrl;
  ChewieController? chewieController;
   VideoPlayerController? videoPlayerController; 

  MediaFilesViewer({
    required this.mediaType,
    required this.mediaUrl,
    required this.chewieController,
    required this.videoPlayerController
  });
}