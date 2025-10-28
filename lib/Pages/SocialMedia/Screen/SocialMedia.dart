import 'dart:io';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Controllers/LinkShareController.dart';
import 'package:clubapp/Widgets/Appbar.dart';
import 'package:clubapp/Widgets/NewAppBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_linkify/flutter_linkify.dart';


class SocialMediaPage extends StatefulWidget {
  const SocialMediaPage(
      {super.key, required this.title, 
      });
  final String title;
  @override
  State<SocialMediaPage> createState() => _MemberDetailsPageState();
}

class _MemberDetailsPageState extends State<SocialMediaPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<LinkshareContoller>().reset("social");
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(

      backgroundColor: Colors.grey[200],
      appBar: appbarNew(
          "Social Media",
          theme,
          context,
        ),
      body: Container(
        padding: Paddings.padding2(context),
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Clipboard.setData(ClipboardData(
                              text: context
                                  .read<LinkshareContoller>()
                                  .mycontroller[0]
                                  .text))
                          .then((value) {
                            if(Platform.isIOS){
                              Get.snackbar("","",titleText:
                              Container(
                                padding: EdgeInsets.all(8),
                                alignment: Alignment.centerLeft,
                                child: Text('Text Copied'),
                              ),
                              padding:EdgeInsets.zero,
                              
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor:Colors.green
                        );
                            }
                        
                      });
                    },
                    child: Container(
                      child: Icon(Icons.copy,
                      color: theme.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),

                  InkWell(         
                        onTap: () {
                          print("object");
                        Share.share(
                          context.read<LinkshareContoller>().mycontroller[0].text
                        );
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Icon(Icons.share,
                          color: theme.primaryColor,
                          ),
                        ),
                      ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: ScreenSpace.width(context),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    border: Border.all(color: theme.primaryColor, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: 
                Linkify(
  onOpen: (link) async {
    if (!await launchUrl(Uri.parse(link.url))) {
      throw Exception('Could not launch ${link.url}');
    }
  },
  text: context.watch<LinkshareContoller>().mycontroller[0].text,
)
    //             RichText(
    // text: TextSpan(
    //     children: [
            //TextSpan(text: 'some text'),
            // TextSpan(
            //     text: context.watch<LinkshareContoller>().mycontroller[0].text,
            //     style: new TextStyle(
            //         color: Colors.blue,
            //        // decoration: TextDecoration.underline
            //     ),
                // recognizer: TapGestureRecognizer()
                // ..onTap = () async {
                //     if (await canLaunch(url)) {
                //       await launch(url);
                //     } else {
                //       throw 'Could not launch $url';
                //     }
                // },
//             ),
//         ]
//     ),
// )
                
              //   TextSpan(
              //  text:   context.watch<LinkshareContoller>().mycontroller[0].text,
              //   ),
              ),
            SizedBox(height: 20,),
            ],
          ),
        ),
      ),
    );
  }
}
