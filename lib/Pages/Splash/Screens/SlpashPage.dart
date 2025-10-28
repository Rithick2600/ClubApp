// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/dynamic_link_helper.dart';
import 'package:clubapp/Pages/Splash/Widgets/upgrader_box.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/SlpashController.dart';
import '../../../Widgets/CustomImage.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      Config config = Config();
      String projectfileVersion = await config.showVersion();

      String? storeversion =
          await config.getStoreVersion('com.innerwheel.clubapp');
      bool alertbox = true;
      //  alertbox = await fetchRemoteConfigValues('forceupdate');
       print("store version:: $alertbox::" +      storeversion.toString());
      //  alertbox = true;
      if (storeversion != null) {
        if (alertbox != false) {
          if (projectfileVersion != storeversion) {
            await showDialog(
                context: context,
                builder: ((context) => Upgraderdialogbox(
                      storeversion: storeversion,
                    ))).then((value) {
              // exit(0);
            });
          } else {
                context.read<Splashcon>().checkAlredyLogin();

          }
        } else {
               context.read<Splashcon>().checkAlredyLogin();

        }
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        body: SafeArea(
      child: Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.padingHeight(context),
        padding: EdgeInsets.all(1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(),
            BodyWidgetSplash(),
            FooterWidgetsplash(theme: theme),
          ],
        ),
      ),
    ));
  }
}

class FooterWidgetsplash extends StatelessWidget {
  const FooterWidgetsplash({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenSpace.width(context),
      //  height: ScreenSpace.padingHeight(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Container(
          //   child: Text("Version 1.0.2",
          //    style: theme.textTheme.bodySmall
          //   ),
          // ),
          // Container(
          //   child: Text("de239wdqwh83o12ewn",
          //    style: theme.textTheme.bodySmall),
          // )
        ],
      ),
    );
  }
}

class BodyWidgetSplash extends StatelessWidget {
  const BodyWidgetSplash({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CustomImageWidget(
            width: ScreenSpace.width(context) * 0.45,
            height: ScreenSpace.fullHeight(context) * 0.22,
            assest: 'assets/dhanamLogo.png',
          ),
          SizedBox(
            height: ScreenSpace.padingHeight(context) * 0.1,
          ),
          Container(
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          )
        ],
      ),
    );
  }
}
