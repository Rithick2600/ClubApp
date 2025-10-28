import 'dart:io';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../Controllers/LinkShareController.dart';
import '../../../Widgets/NewAppBar.dart';

class LinkshareScreenState extends StatefulWidget {
  const LinkshareScreenState({super.key, required this.titles});
  final String titles;
  @override
  State<LinkshareScreenState> createState() => _LinkshareScreenStateState();
}

class _LinkshareScreenStateState extends State<LinkshareScreenState> {

@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    context.read<LinkshareContoller>().reset(widget.titles);
  });
}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          widget.titles,
          theme,
          context,
        ),
        body:(context.watch<LinkshareContoller>().
        apicalled == false && context.watch<LinkshareContoller>().apiMsg.isEmpty&&
   context.watch<LinkshareContoller>().dataLink.isEmpty     
        )?
Center(child: CircularProgressIndicator(),)
:(context.watch<LinkshareContoller>().
        apicalled == false && 
        context.watch<LinkshareContoller>().apiMsg.isNotEmpty
        &&
   context.watch<LinkshareContoller>().dataLink.isEmpty     )?
        Center(child: Text(context.watch<LinkshareContoller>().apiMsg),)
        : Container(
          width: ScreenSpace.width(context),
          height: ScreenSpace.bodyheight(context),
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Form(
              key: context.read<LinkshareContoller>().formkey,
              child: Column(
                children: [
                  SizedBox(
                    height: 15,
                  ),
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
                            if (Platform.isIOS) {
                              Get.snackbar("", "",
                                  titleText: Container(
                                    padding: EdgeInsets.all(8),
                                    alignment: Alignment.centerLeft,
                                    child: Text('Text Copied'),
                                  ),
                                  padding: EdgeInsets.zero,
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.green);
                            }
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Icon(
                            Icons.copy,
                            color: theme.primaryColor,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      InkWell(
                        onTap: () {
                          print("object");
                          Share.share(context
                              .read<LinkshareContoller>()
                              .mycontroller[0]
                              .text);
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Icon(
                            Icons.share,
                            color: theme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Container(
                    width: ScreenSpace.width(context),
                   // padding: EdgeInsets.all(10),
                    // decoration: BoxDecoration(
                    //     border: Border.all(color: theme.primaryColor, width: 1.5),
                    //     borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: TextFormField(
                      controller: context.read<LinkshareContoller>()
                              .mycontroller[0],
                      readOnly: UserDetails.designationId == 6?false:true,
                      maxLines: 15,
                    )
                  ),
                UserDetails.designationId == 6?
                  Column(
                    children: [
                      SizedBox(height: 20,),
                      CustomBtn(
                  label: 'Save', 
                  onTap: (){
                    context.read<LinkshareContoller>().
                    postJotFormLink(
                      widget.titles.toLowerCase().contains("mobile app")?1:
                      widget.titles.toLowerCase().contains("new member")?2
                      :3
                    );
                  },
                  isclicked:  context.watch<LinkshareContoller>().postapicalled,
                  )
                    ],
                  ):SizedBox(),

                  SizedBox(height: 10,)
                  
                ],
              ),
            ),
          ),
        ));
  }
}
