import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constant/ScreenSpace.dart';
import '../../../Constant/padings.dart';
import '../../../Controllers/DesignationController.dart';
import '../../../Widgets/CustomBtn.dart';
import '../../../Widgets/NewAppBar.dart';

class NewDesignationPage extends StatefulWidget {
  const NewDesignationPage({super.key, required this.title});
  final String title;

  @override
  State<NewDesignationPage> createState() => _NewDesignationPageState();
}

class _NewDesignationPageState extends State<NewDesignationPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
     // context.read<DesignationController>().clear();
    });
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
       appBar: appbarNew(widget.title,theme, context,),
      body: Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        padding: Paddings.padding2(context),
        child: Form(
          key: context.read<DesignationController>().formkey,
          child: Column(
            children: [
              Column(
                children: [
                   Container(
                  padding: EdgeInsets.all(10),
                  child: TextFormField(
                   controller: context.read<DesignationController>().designationName,
                    readOnly: false,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        labelText: 'Designation name',
                        labelStyle: theme.textTheme.bodyMedium
                            ?.copyWith(color: theme.primaryColor)),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "*Required";
                      }
                      return null;
                    },
                  ),
                ),
                // SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                // Container(
                //   padding: EdgeInsets.all(10),
                //   child: TextFormField(
                //     // controller: context.read<NewRegCon>().mycontroller[0],
                //     readOnly: true,
                //     decoration: InputDecoration(
                //         focusedBorder: UnderlineInputBorder(
                //             borderSide: BorderSide(color: theme.primaryColor)),
                //         enabledBorder: UnderlineInputBorder(
                //             borderSide: BorderSide(color: theme.primaryColor)),
                //         border: UnderlineInputBorder(
                //             borderSide: BorderSide(color: theme.primaryColor)),
                //         labelText: 'Designation ID',
                //         labelStyle: theme.textTheme.bodyMedium
                //             ?.copyWith(color: theme.primaryColor)),
                //     validator: (value) {
                //       if (value!.isEmpty) {
                //         return "*Required";
                //       }
                //       return null;
                //     },
                //   ),
                // ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                Container(
                          // padding: EdgeInsets.symmetric(horizontal:10),
                          width: ScreenSpace.width(context),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: ScreenSpace.width(context) * 0.4,
                                child: Row(
                                  children: <Widget>[
                                    Container(
                                      child: Text(
                                        'Full rights',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                                color: theme.primaryColor),
                                      ),
                                    ),
                                    Radio(
                                      value: "1",
                                      groupValue:
                                          context.read<DesignationController>().rights,
                                      onChanged: (value) {
                                        context
                                            .read<DesignationController>()
                                            .selectroghts(value!);
                                      },
                                    )
                                  ], //<Widget>[]
                                ),
                              ),
                              Container(
                                width: ScreenSpace.width(context) * 0.4,
                                child: Row(
                                  children: <Widget>[
                                    Container(
                                      child: Text(
                                        'No rights',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                                color: theme.primaryColor),
                                      ),
                                    ),
                                    Radio(
                                      value: "2",
                                      groupValue:
                                          context.read<DesignationController>().rights,
                                      onChanged: (value) {
                                        context
                                            .read<DesignationController>()
                                            .selectroghts(value!);
                                      },
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                        
                ],
              ),
                CustomBtn(
              label: 'Add designation',
              onTap: () {
             context.read<DesignationController>().validateDesignation();
              },
              isclicked:false,
            ),
            ],
          ),
        ),
    ));
  }
}