// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../Controllers/SlpashController.dart';

AppBar appbar(String titles, ThemeData theme, BuildContext context,
    {GlobalKey<ScaffoldState>? key}) {
  //VoidCallback ontap
  return AppBar(
      backgroundColor: theme.primaryColor,
      automaticallyImplyLeading: true,
      title: Center(
        child: Text("$titles"),
      ));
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
