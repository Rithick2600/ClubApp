// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CustomImageWidget extends StatelessWidget {
   CustomImageWidget({
    super.key,
    required this.assest,
    this.height,
    this.width,
    this.color
  });

   String? assest ='';
   double? width = 100;
   double? height = 100;
   Color ?color = Colors.transparent;

  @override
  Widget build(BuildContext context) {
    return Container(

             width: width,
      height:height,
              decoration: BoxDecoration(
      color: color,
      image: DecorationImage(
                      image: AssetImage(assest!),
                      fit: BoxFit.cover))
                      );
  }
}