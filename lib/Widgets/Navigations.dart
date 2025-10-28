// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, avoid_unnecessary_containers, unnecessary_string_interpolations

import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Constant/ScreenSpace.dart';
import 'CustomImage.dart';


Drawer drawer(BuildContext context) {
  final theme = Theme.of(context);
  return Drawer(
      child: SafeArea(
        child: ListView(
          shrinkWrap:true,
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
  accountName: Text("BalaMurugan",
   style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white),),
  accountEmail: Text("BalaMurugan@gmail.com",
   style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white),),
  currentAccountPicture: CircleAvatar(
    backgroundColor:
        Theme.of(context).platform == TargetPlatform.iOS
            ? Colors.white
            : Colors.white,
    child: Text(
      "B",
      style: TextStyle(fontSize: 40.0),
    ),
  ),
),
        ListTile(
              leading: CustomImageWidget(assest: 'assets/home.png',
              width: ScreenSpace.width(context)*0.1,
              height: ScreenSpace.fullHeight(context)*0.05,
              ),
              title:  Text('Home',
            style: theme.textTheme.bodyMedium),
              onTap: () {
                Navigator.pop(context);
              },
            ),
      SizedBox(height: ScreenSpace.fullHeight(context)*0.02,),
        ListTile(
          
              leading: CustomImageWidget(
                 width: ScreenSpace.width(context)*0.1,
              height: ScreenSpace.fullHeight(context)*0.05,
                assest: 'assets/contacts.png',),
              title:  Text('Contacts',
            style: theme.textTheme.bodyMedium),
              onTap: () {
                Navigator.pop(context);
                Get.toNamed(RoutesName.contact);

              },
            ),
      SizedBox(height: ScreenSpace.fullHeight(context)*0.02,),
      
            ListTile(
              leading: CustomImageWidget(
                 width: ScreenSpace.width(context)*0.1,
              height: ScreenSpace.fullHeight(context)*0.05,
                assest: 'assets/power-off.png',),
              title:  Text('Logout',
            style: theme.textTheme.bodyMedium),
              onTap: () {
                Navigator.pop(context);
                Get.offAllNamed(RoutesName.login);
              },
            ),    
          ]),
      ));
}
