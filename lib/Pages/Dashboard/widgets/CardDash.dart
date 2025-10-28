// ignore_for_file: prefer_const_constructors, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../Constant/RoutesNames.dart';
import '../../../Constant/ScreenSpace.dart';
import '../../../Controllers/Dashboardcontroller.dart';

class CardDash extends StatelessWidget {
  const CardDash({
    super.key,
    required this.theme,
    required this.category,
  });

  final ThemeData theme;
  final SecondContainer category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (category.names == "PROJECTS") {
          Get.toNamed(RoutesName.projects);
        } else if (category.names == "BOOKS") {
          Get.toNamed(RoutesName.books);
        } else if (category.names == "RULES") {
          Get.toNamed(RoutesName.rules);
        }else if (category.names == "UPCOMING EVENTS") {
          Get.toNamed(RoutesName.events);
        } else if (category.names == "MEETING") {
          Get.toNamed(RoutesName.meetings);
        } else if (category.names == "COMPLETED PROJECTS") {
          Get.toNamed(RoutesName.projects);
        } else if (category.names == "FUND RAISING PROJECTS") {
        Get.toNamed(RoutesName.fundRaising);
        } else if (category.names == "NEW REGISTRATION") {
          Get.toNamed(RoutesName.newRegisterPage);
        } else if (category.names == "MEMBERS") {
          Get.toNamed(RoutesName.members);
        } else if (category.names == "VOUCHER") {
          Get.toNamed(RoutesName.voucher);
        } else if (category.names == "RECEIPT") {
          Get.toNamed(RoutesName.receipt);
        } else if (category.names == "SUBSCRIPTION") {
          Get.toNamed(RoutesName.subscription);
        } else if (category.names == "ADMIN") {
          Get.toNamed(RoutesName.admin);
        }else if (category.names == "DONATIONS") {
          Get.toNamed(RoutesName.donations);
        }else if(category.names == "SOCIAL MEDIA"){
          Get.toNamed(RoutesName.socialmedia);
        }
      },
      child: Stack(
        children: [
          Container(
            width: ScreenSpace.width(context) * 0.3,
            height: ScreenSpace.bodyheight(context) * 0.2,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 8,
                ),
                Icon(
                  category.icon,
                  color: theme.primaryColor,
                  size: 25,
                ),
                SizedBox(
                  height: 15,
                ),
                Text(
                  category.names,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.2),
                )
              ],
            ),
          ),
          Visibility(
            visible: (category.viewcont == null || category.viewcont == 0)
                ? false
                : true,
            child: Positioned(
              // top: ScreenSpace.bodyheight(context)*0.01,
              // left: ScreenSpace.width(context)*0.35,
              child: Container(
                width: ScreenSpace.width(context) * 0.07,
                height: ScreenSpace.bodyheight(context) * 0.04,
                alignment: Alignment.center,
                child: Text(
                  category.viewcont == null ? '0' : "${category.viewcont}",
                  style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                decoration:
                    BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              ),
            ),
          )
        ],
      ),
    );
  }
}
