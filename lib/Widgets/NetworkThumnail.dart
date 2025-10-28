// ignore_for_file: prefer_interpolation_to_compose_strings

import 'dart:io';

// import 'package:camera/camera.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
// import 'package:video_thumbnail/video_thumbnail.dart' as vv;

class ThumnailPageNetwork extends StatefulWidget {
  final String url;
   const ThumnailPageNetwork({Key? key, required this.url}) : super(key: key);

  @override
  ThumnailPageNetworkState createState() =>ThumnailPageNetworkState();
}

class ThumnailPageNetworkState extends State<ThumnailPageNetwork> {
   File? file; 
  @override
  void initState() {
    super.initState();
    print("path: "+widget.url.toString());
    // getfiles ();
  }

  // getfiles () async{
  //   loadthumb();
  // }

//    loadthumb()async
//   {
//      final fileName = await vv.VideoThumbnail.thumbnailFile(
//   video:// widget.url,
//   "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
//   thumbnailPath: (await getTemporaryDirectory()).path,
//   imageFormat: vv.ImageFormat.PNG,
//   maxHeight: 50, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
//   quality: 50,
// );
// file = File(fileName!);
// setState(() {});
//   }

  @override
  Widget build(BuildContext context) {
   
            return 
            Scaffold(
    extendBodyBehindAppBar: true,
              body: Container(
                width: ScreenSpace.width(context),
                height: 700,
                child:
              //   file == null?
              //   Center(child: CircularProgressIndicator(
              //     strokeWidth: 2,
              //   ))
              //   : Image.file(file!)
              // )
              FutureBuilder(
                future:initVideoPlayer(),
                builder: (context, state) {
                  if (state.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else {
                    return VideoPlayer(videoPlayerController);
                  }
                },
              ),
            ));
  }

  // static XFile? filevc;
     late VideoPlayerController videoPlayerController;

  Future initVideoPlayer() async {
    var uri = Uri.parse(
      //"https://app.innerwheel.co.in/projectsMedia/asia_-_23712%20(540p).mp4"
      widget.url
      );
    videoPlayerController = VideoPlayerController.networkUrl(uri);
    await videoPlayerController.initialize();
    // await videoPlayerController.setLooping(false);
  // setState(() {  });
  
  }

  @override
  void dispose() {
    // ignore: todo
    // TODO: implement dispose
    super.dispose();
    videoPlayerController.dispose();
  }
}
