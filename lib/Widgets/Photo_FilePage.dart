import 'dart:io';

import 'package:flutter/material.dart';

class PhotofilePage extends StatefulWidget {
  final File? initialImage;
  final List<File> images;
  const PhotofilePage(this.initialImage, this.images, {Key? key})
      : super(key: key);

  @override
  State<PhotofilePage> createState() => _PhotoBrowserPageState();
}

class _PhotoBrowserPageState extends State<PhotofilePage> {
  File ?image ;

  @override
  void initState() {
    image = widget.initialImage;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return 
  //   Scaffold(
  //     appBar: AppBar(
  //   backgroundColor: theme.primaryColor,
  //   automaticallyImplyLeading: false,
  //   title: Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [

  //       theme.platform == TargetPlatform.iOS
  //           ? ModalRoute.of(context)!.settings.name=="/Dashboard"?Container():
  //           InkWell(
  //             onTap: (){
  //             Get.back();
  //             },
  //             child: Container(
  //   child: Icon(Icons.arrow_back_ios_new,color: Colors.white,)),
  //           )
  //           : Container(
  //         padding: EdgeInsets.all(10),
  //         decoration: BoxDecoration()),

  //         Container(
  //           child: 
  //           Text('Photo Viewer'),
  //         ),
  //         Container()
  //     ],
  //   ),
  // ),
    //  body: 
      Container(
        color: Colors.black,
        child: Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                maxScale: 4.0,
                child: Image.file(
                  image!,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            _closeButton(context),
            _imagesList()
          ],
        ),
     // ),
    );
  }

  Widget _closeButton(BuildContext context) {
    return Positioned(
      top: 48.0,
      right: 24.0,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).pop();
        },
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withOpacity(.4),
          ),
          child: const Icon(
            Icons.close,
            size: 30.0,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _imagesList() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 140.0,
        padding: const EdgeInsets.all(16.0),
        color: Colors.black.withOpacity(0.4),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: widget.images.length,
          itemBuilder: (context, index) {
            return AspectRatio(
              aspectRatio: 1.0,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    image = widget.images[index];
                  });
                },
                child: Image.file(
                  widget.images[index],
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(width: 16.0);
          },
        ),
      ),
    );
  }
}
