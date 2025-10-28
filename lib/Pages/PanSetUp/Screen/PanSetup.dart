import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/PanController.dart';
import '../../../Widgets/NewAppBar.dart';
import '../widget/PanEditdialog.dart';

class PanSetupPage extends StatefulWidget {
  PanSetupPage({super.key, required this.title});
  final String title;
  @override
  State<PanSetupPage> createState() => _PanSetupPageState();
}

class _PanSetupPageState extends State<PanSetupPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PanController>().init();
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
      body: context.watch<PanController>().getallPanDetails.isEmpty?
      Center(child:CircularProgressIndicator())
      : Container(
        width: ScreenSpace.width(context),
        padding:EdgeInsets.symmetric(
        vertical: ScreenSpace.bodyheight(context) * 0.01,
        horizontal: ScreenSpace.width(context) * 0.01),
        child: Column(
          children: [
             SearchWidgetMember(
                        theme: theme,
                        cont: context.read<PanController>().searchTxtCont,
                        filter: context.read<PanController>().filterList,
                      ),
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
            Expanded(
              child: RefreshIndicator(
                          onRefresh: () {
                            return context
                                .read<PanController>()
                                .swipeRefreshIndiactor();
                          },
                child: ListView.builder(
                      itemCount: context.watch<PanController>().filtergetallPanDetails.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: (){
                              showDialog<dynamic>(
                                context: context,
                                builder: (_) {
                                  return PanEditDialog(
                                    id: index,
                                  );
                                }).then((value) {
                                  if(context.read<PanController>().isupdated == true){
                              context.read<PanController>().init();
                                  }
                            });
                          },
                          child: Container(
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
                                  //  Container(
                                  //     alignment: Alignment.center,
                                  //               width: ScreenSpace.bodyheight(context) *
                                  //                   0.08,
                                  //               height: ScreenSpace.bodyheight(context) *
                                  //                   0.07,
                                  //               decoration: BoxDecoration(
                                  //                   shape: BoxShape.circle,
                                  //                   color: Colors.grey[200]),
                                  //    child: Text(
                                  //     context.read<PanController>().filtergetallPanDetails[index].id.toString()
                                  //    ),               
                                  //  ),
                                    SizedBox(width: ScreenSpace.width(context) * 0.03),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: 
                                      [Container(
                                        width: ScreenSpace.width(context)*0.6,
                                        child: Text(
                                           context.read<PanController>().filtergetallPanDetails[index].firstName +" "+
                                          context.read<PanController>().filtergetallPanDetails[index].lastName,
                                            style: theme.textTheme.titleMedium?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                      )],
                                    )
                                  ],
                                ),
                                 Container(
                                  alignment: Alignment.centerLeft,
                                  width: ScreenSpace.width(context)*0.3,
                                   child: Text(
                                    context.read<PanController>().filtergetallPanDetails[index].aadharNo.isEmpty?
                                    "Pan: "+ context.read<PanController>().filtergetallPanDetails[index].pan
                                    :
                                    "Pan: "+ context.read<PanController>().filtergetallPanDetails[index].pan+"\n"+
                                 "Aadhaar: "+ context.read<PanController>().filtergetallPanDetails[index].aadharNo  ,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(color: Colors.black),
                                      ),
                                 ),
                              ],
                            ),
                          ),
                        );
                      },
                ),
              ),
            ),
          ],
        ),
      )
      );
  }
}




 // Column(
                                  //   children: [
                                  //     Stack(
                                  //       children: [
                                  //         Container(
                                  //             alignment: Alignment.center,
                                  //             width: ScreenSpace.bodyheight(context) *
                                  //                 0.06,
                                  //             height: ScreenSpace.bodyheight(context) *
                                  //                 0.06,
                                  //             decoration: BoxDecoration(
                                  //                 shape: BoxShape.circle,
                                  //                 color: Colors.grey[200]),
                                  //             padding: EdgeInsets.all(10),
                                  //             child: Center(
                                  //               child: Icon(
                                  //                 Icons.padding_outlined,
                                  //                 color: theme.primaryColor,
                                  //                 size:
                                  //                     ScreenSpace.bodyheight(context) *
                                  //                         0.04,
                                  //               ),
                                  //             )),
                                  //       ],
                                  //     ),
                                  //   ],
                                  // ),