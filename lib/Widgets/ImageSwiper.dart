import 'dart:io';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';

class ImageSwiper extends StatefulWidget {
  int initialImage;
  final List<File> images;
  ImageSwiper(this.initialImage, this.images, {Key? key}) : super(key: key);

  @override
  State<ImageSwiper> createState() => _PhotoBrowserPageState();
}

class _PhotoBrowserPageState extends State<ImageSwiper> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: Colors.black,
      width: ScreenSpace.width(context),
      child: Stack(
        alignment: Alignment.center,
        children: [
          _imagesList(),
          _closeButton(context),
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
    return Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context) * 0.9,
        child: _swiper());
  }

  Swiper _swiper() {
    return Swiper(
      outer: false,
      loop: false,
      itemBuilder: (context, i) {
        return InteractiveViewer(
          maxScale: 4.0,
          child: Image.file(
            widget.images[widget.initialImage],
            fit: BoxFit.contain,
          ),
        );
      },
      index: widget.initialImage,
      autoplay: false,
      duration: 300,
      pagination: new SwiperPagination(margin: new EdgeInsets.all(5.0)),
      itemCount: widget.images.length,
      onIndexChanged: (val) {
        widget.initialImage = val;
      },
    );
  }
}
