// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings, unused_local_variable, prefer_typing_uninitialized_variables, avoid_print, must_be_immutable, use_build_context_synchronously

import 'dart:io';

import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/Splash/Screens/SlpashPage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Controllers/SlpashController.dart';

class Upgraderdialogbox extends StatefulWidget {
  Upgraderdialogbox({
    Key? key,
    required this.storeversion,
  }) : super(key: key);
  String? storeversion;

  @override
  State<Upgraderdialogbox> createState() => ShowSearchDialogState();
}

class ShowSearchDialogState extends State<Upgraderdialogbox> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      Config config = Config();
      String projectfileVersion = await config.showVersion();
      String? storeversion =
          await config.getStoreVersion('com.innerwheel.clubapp');
      if (projectfileVersion == storeversion) {
        Navigator.pop(context);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => SplashPage()),
          (route) => route.isFirst,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      content: SizedBox(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context) * 0.3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Update available",
              style: theme.textTheme.titleMedium!
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: ScreenSpace.bodyheight(context) * 0.01,
            ),
            Text(
              "To use this app, download the latest version.",
              style: theme.textTheme.bodyMedium,
            ),
            IntrinsicHeight(
              child: Row(
                children: [
                  Container(
                    height: ScreenSpace.bodyheight(context) * 0.08,
                    width: ScreenSpace.width(context) * 0.18,
                    padding:
                        EdgeInsets.all(ScreenSpace.bodyheight(context) * 0.008),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.grey[200]),
                    child: Image.asset(
                      'assets/1.png',
                      fit: BoxFit.cover,
                      //  scale: 2,
                    ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    padding:
                        EdgeInsets.all(ScreenSpace.bodyheight(context) * 0.008),
                    // decoration: BoxDecoration(
                    //   borderRadius: BorderRadius.circular(5),
                    //   color: Colors.grey[200]
                    // ),
                    child: Text(
                      'Version : ${widget.storeversion}',
                      style: theme.textTheme.bodySmall!
                          .copyWith(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: ScreenSpace.width(context) * 0.25,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                      ),
                      onPressed: () async {
                        if (Platform.isAndroid || Platform.isIOS) {
                          // final appId = Platform.isAndroid
                          //     ? 'com.busondigitalservice.sellerkit'
                          //     : 'com.busondigitalservice.sellerkit';
                          final url = Uri.parse(
                            Platform.isAndroid
                                ? "https://play.google.com/store/apps/details?id=com.innerwheel.clubapp"
                                : "https://apps.apple.com/app/id6467376762",
                          );
                          launchUrl(
                            url,
                            mode: LaunchMode.externalApplication,
                          ).then((value) {
                            // exit(0);
                          });
                        }
                      },
                      child: Text('Update')),
                ),
                Container(
                  width: ScreenSpace.width(context) * 0.25,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                      ),
                      onPressed: () async {
                        context.read<Splashcon>().checkAlredyLogin();
                        Navigator.pop(context);
                      },
                      child: Text('Close')),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
