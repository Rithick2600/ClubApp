// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors
import 'dart:io';
// import 'package:camera/camera.dart';
import 'package:chewie/chewie.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerPage extends StatefulWidget {
  final String filePath;

  const VideoPlayerPage({Key? key, required this.filePath}) : super(key: key);

  @override
  VideoPlayerPageState createState() => VideoPlayerPageState();
}

class VideoPlayerPageState extends State<VideoPlayerPage> {
  @override
  void initState() {
    super.initState();
    print("path: " + widget.filePath.toString());
    loadVideos();
  }

  @override
  void dispose() {
    chewieController.dispose();
   // videoPlayerController.dispose();
    super.dispose();
  }

  bool isplay = true;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
    backgroundColor: theme.primaryColor,
    automaticallyImplyLeading: false,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        theme.platform == TargetPlatform.iOS
            ? ModalRoute.of(context)!.settings.name=="/Dashboard"?Container():
            InkWell(
              onTap: (){
              Get.back();
              },
              child: Container(
    child: Icon(Icons.arrow_back_ios_new,color: Colors.white,)),
            )
            : Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration()),

          Container(
            child: 
            Text('Video Player'),
          ),
          Container()
      ],
    ),
  ),
     // extendBodyBehindAppBar: true,
      body: Container(
        width: ScreenSpace.width(context),
         height: ScreenSpace.bodyheight(context),
          padding: EdgeInsets.symmetric(
            vertical:30),

        //color: Colors.red,
        child: Chewie(
                        controller: chewieController
                        //chewieController,
                      )
        // Stack(
        //   children: [
        //     Center(
        //       child: Container(
        //         width: ScreenSpace.width(context),
        //         height: ScreenSpace.bodyheight(context) * 0.6,
        //         padding: EdgeInsets.symmetric(
        //             // horizontal: ScreenSpace.width(context)*0.02,
        //             vertical: ScreenSpace.bodyheight(context) * 0.02),
        //        // color: Colors.amber,
        //         child: FutureBuilder(
        //           future: initVideoPlayer(),
        //           builder: (context, state) {
        //             if (state.connectionState == ConnectionState.waiting) {
        //               return const Center(child: CircularProgressIndicator());
        //             } else {
        //               return VideoPlayer(videoPlayerController);
        //             }
        //           },
        //         ),
        //       ),
        //     ),
        //     // Positioned(
        //     //   top: ScreenSpace.bodyheight(context),
        //     //   child: Container(
        //     //     width: ScreenSpace.width(context),
        //     //     height: ScreenSpace.bodyheight(context)*0.08,
        //     //     color: Colors.white54,

        //     //     child: Row(
        //     //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     //       children: [
        //     //             InkWell(
        //     //           onTap: () async {
        //     //             log("isplay: " + isplay.toString());
        //     //             if (isplay == true) {
        //     //               log("isplay22: " + isplay.toString());
            
        //     //               await videoPlayerController.play();
        //     //             } else {
        //     //               await videoPlayerController.play();
        //     //             }
        //     //             setState(() {});
        //     //           },
        //     //           child: Container(
        //     //             width: ScreenSpace.width(context)*0.1,
        //     //             height: ScreenSpace.bodyheight(context) * 0.1,
        //     //             // color: Colors.redAccent,
        //     //             child: Icon(
        //     //               isplay == true
        //     //                   ? Icons.play_circle_outlined
        //     //                   : Icons.pause_circle_outline_outlined,
        //     //               color: Colors.white54,
        //     //               size: ScreenSpace.bodyheight(context) * 0.07,
        //     //             ),
        //     //           ),
        //     //         ),
        //     //         Container(
        //     //             width: ScreenSpace.width(context)*0.82,
        //     //             height: ScreenSpace.bodyheight(context) * 0.012,
        //     //             //  color: Colors.redAccent,
        //     //             child: VideoProgressIndicator(
        //     //               videoPlayerController,
        //     //               allowScrubbing: true,
        //     //               colors: VideoProgressColors(
        //     //                   backgroundColor: Colors.red,
        //     //                   bufferedColor: Colors.black,
        //     //                   playedColor: Colors.blueAccent),
        //     //             )),
                
        //     //       ],
        //     //     ),
        //     //   ),
        //     // ),
        //   ],
        // ),
      ),
    );
  }

  // static XFile? filevc;
  late VideoPlayerController videoPlayerController;
 late ChewieController chewieController;

 loadVideos()async{
   if (widget.filePath.contains('http')) {
  chewieController = ChewieController(
    autoPlay: true,
          videoPlayerController: VideoPlayerController.networkUrl(
        Uri.parse(widget.filePath)));}

        else{
          chewieController = ChewieController(
            autoPlay: true,
          videoPlayerController: VideoPlayerController.file(
       File(widget.filePath)));
        }
 }
  Future initVideoPlayer() async {
    if (widget.filePath.contains('http')) {
      var url = Uri.parse(widget.filePath);
      videoPlayerController = VideoPlayerController.networkUrl(url)
       ..initialize().then((_) {
            setState(() {});
            videoPlayerController.play();
          });
     
      // await videoPlayerController.initialize();
      // await videoPlayerController.setLooping(false);
      // await videoPlayerController.play();
    } else {
      videoPlayerController = VideoPlayerController.file(File(widget.filePath));
      await videoPlayerController.initialize();
      await videoPlayerController.setLooping(false);
      await videoPlayerController.play();
    }
  }

}
