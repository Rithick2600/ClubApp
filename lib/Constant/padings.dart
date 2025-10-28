// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';

import 'ScreenSpace.dart';

class Paddings{
 static EdgeInsets padding1(BuildContext context){
    return EdgeInsets.only(
      top: ScreenSpace.padingHeight(context)*0.05,
      bottom: ScreenSpace.padingHeight(context)*0.05,
      left: ScreenSpace.width(context)*0.03,
      right: ScreenSpace.width(context)*0.03,
    );
  }

  static EdgeInsets padding2(BuildContext context){
    return EdgeInsets.only(
      top: ScreenSpace.bodyheight(context)*0.01,
      bottom: ScreenSpace.bodyheight(context)*0.01,
      left: ScreenSpace.width(context)*0.05,
      right: ScreenSpace.width(context)*0.05,
    );
  }

  static  EdgeInsets padding3(BuildContext context){
    return EdgeInsets.only(
      top: ScreenSpace.padingHeight(context)*0.02,
      bottom: ScreenSpace.padingHeight(context)*0.02,
      left: ScreenSpace.width(context)*0.03,
      right: ScreenSpace.width(context)*0.03,
    );
  }


}