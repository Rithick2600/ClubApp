import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/DesignationController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Constant/padings.dart';
import '../../../Widgets/NewAppBar.dart';

class DesignationsPage extends StatefulWidget {
  DesignationsPage({super.key, required this.title});
  final String title;
  @override
  State<DesignationsPage> createState() => _DesignationsPageState();
}

class _DesignationsPageState extends State<DesignationsPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DesignationController>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
       appBar: appbarNew(
         widget.title,
          theme,
          context,
        ),
      body:context.watch<DesignationController>().designationlist.isEmpty?
      Center(child: CircularProgressIndicator())
      : Container(
        width: ScreenSpace.width(context),
        padding: Paddings.padding2(context),
        child:
         Column(
          children: [
            Expanded(
              child: ListView.builder(
                    itemCount: context.watch<DesignationController>().designationlist.length,
                   // physics: NeverScrollableScrollPhysics(),
                   // shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        // margin: const EdgeInsets.only(bottom:10.0),
                        padding: EdgeInsets.symmetric(
                            vertical: ScreenSpace.bodyheight(context) * 0.01,
                            horizontal: ScreenSpace.width(context) * 0.01),
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10.0)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Column(
                                  children: [
                                    Stack(
                                      children: [
                                        Container(
                                            alignment: Alignment.center,
                                            width: ScreenSpace.bodyheight(context) *
                                                0.06,
                                            height: ScreenSpace.bodyheight(context) *
                                                0.06,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.grey[200]),
                                            padding: EdgeInsets.all(10),
                                            child: Center(
                                              child: Icon(
                                                Icons.dashboard_customize_rounded,
                                                color: theme.primaryColor,
                                                size:
                                                    ScreenSpace.bodyheight(context) *
                                                        0.04,
                                              ),
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(width: ScreenSpace.width(context) * 0.06),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                     context.watch<DesignationController>().designationlist[index].designation,
                                      style: theme.textTheme.titleMedium?.copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    // SizedBox(
                                    //     height:
                                    //         ScreenSpace.bodyheight(context) * 0.01),
                                   
                                  ],
                                )
                              ],
                            ),

                             Container(
                              alignment: Alignment.centerRight,
                              width: ScreenSpace.width(context)*0.2,
                               child: Text(
                                    context.watch<DesignationController>().designationlist[index].id.toString(),
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(color: Colors.grey),
                                  ),
                             ),
                          ],
                        ),
                      );
                    },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(RoutesName.addDesignation)!.then((value) {
        context.read<DesignationController>().init();
        });
      },
      child: Icon(Icons.add),
      ),
      );
  }
}