// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers, prefer_const_literals_to_create_immutables

import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../Controllers/SlpashController.dart';

AppBar appbarNew(String titles, ThemeData theme, BuildContext context,
    {GlobalKey<ScaffoldState>? key}) {
  //VoidCallback ontap
  return AppBar(
    backgroundColor: Colors.white,
    //theme.primaryColor,
    toolbarHeight: 150,
    automaticallyImplyLeading: false,
    title: Container(
      width: ScreenSpace.width(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  Get.offAllNamed(RoutesName.dashboard);
                },
                child: Container(
                  // color: Colors.red,
                  width: ScreenSpace.width(context) * 0.222,
                  child: Image.asset(
                    'assets/1.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Container(
              //   width: ScreenSpace.width(context) * 0.22,
              //   child: Image.asset('assets/2.png'),
              // ),
              Container(
                width: ScreenSpace.width(context) * 0.22,
                child: Image.asset('assets/6.jpeg'),
              ),
              Container(
                width: ScreenSpace.width(context) * 0.22,
                child: Image.asset('assets/7.jpeg'),
              ),
            ],
          ),
          // Container(
          //   child: Text('Inner Wheel club of Coimbatore',
          //   style: theme.textTheme.bodySmall?.copyWith(
          //     color:theme.primaryColor,
          //     fontWeight: FontWeight.bold
          //   ),
          //   ),
          // ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    width: ScreenSpace.width(context) * 0.38,
                    child: Text(
                      "Hi, ${UserDetails.UserName}",
                      style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                      alignment: Alignment.centerLeft,
                      width: ScreenSpace.width(context) * 0.38,
                      child: IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            color: theme.primaryColor,
                          ))),
                ],
              ),
              Row(
                children: [
                  Column(
                    children: [
                      Container(
                        width: ScreenSpace.width(context) * 0.3,
                        child: Text(
                          titles,
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.primaryColor,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        width: ScreenSpace.width(context) * 0.3,
                        // color: Colors.red,
                        child: Text(
                          'IWC of Coimbatore',
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.primaryColor,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: ScreenSpace.width(context) * 0.015,
                  ),
                  InkWell(
                    onTap: () {
                      showDialog(
                          context: context, builder: (c) => appBarDrop(theme));
                    },
                    child: Container(
                        width: ScreenSpace.width(context) * 0.2,
                        padding: EdgeInsets.all(3),
                        //alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: theme.primaryColor, //.withOpacity(1)
                            )),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              context.watch<Splashcon>().getselectedYr == null
                                  ? ''
                                  : context
                                      .watch<Splashcon>()
                                      .getselectedYr!
                                      .yr,
                              style: theme.textTheme.bodyLarge
                                  ?.copyWith(color: theme.primaryColor),
                            ),
                            Icon(
                              Icons.keyboard_arrow_down_sharp,
                              color: theme.primaryColor,
                            )
                          ],
                        ) //Period[0].yr
                        //  Icon(Icons.arrow_downward_sharp,
                        //  color: Colors.white,
                        //  )
                        ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget appBarDrop(ThemeData theme) {
  return AlertDialog(
    contentPadding: EdgeInsets.zero,
    titlePadding: EdgeInsets.zero,
    title: StatefulBuilder(builder: (context, st) {
      return Container(
          width: ScreenSpace.width(context) * 0.9,
          padding: EdgeInsets.all(20),
          height: ScreenSpace.bodyheight(context) * 0.6,
          color: Colors.grey[200],
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: context.watch<Splashcon>().Period.length,
                  itemBuilder: (BuildContext context, int index) {
                    print("data: ${context.read<Splashcon>().Period.length}");
                    return InkWell(
                      onTap: () {
                        st(() {
                          context.read<Splashcon>().yrbyChoosed(
                              context.read<Splashcon>().Period[index]);
                        });
                        Navigator.pop(context);
                      },
                      child: Card(
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child:
                              Text(context.read<Splashcon>().Period[index].yr),
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ));
    }),
  );
}
