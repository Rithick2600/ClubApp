// ignore_for_file: must_be_immutable

import 'dart:io';
import 'package:flutter/material.dart';

class ViewImageWidegt extends StatelessWidget {
   ViewImageWidegt({
    super.key,
    required this.path,
    required this.isAsset,
    required this.file
  });
String path;
File? file;
bool isAsset = true;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(20.0),
        bottomRight: Radius.circular(20.0),
      ),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: PageView.builder(
          pageSnapping: true,
          itemCount:1,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
               // cubit.photoBrowser(context, state.postImages[index]);
              },
              child: 
              isAsset == true?
              Image.asset(
                path,
                fit: BoxFit.cover,
              ):
              Image.file(file!)
              ,
            );
          },
        ),
      ),
    );
  }
}