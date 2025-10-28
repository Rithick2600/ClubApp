// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/CreationController/RulesCreation.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';


class TitleRulesBox extends StatefulWidget {
  TitleRulesBox({Key? key}) : super(key: key);
  @override
  State<TitleRulesBox> createState() => _TitleRulesBoxState();
}

class _TitleRulesBoxState extends State<TitleRulesBox> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {});
  }

  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        insetPadding: EdgeInsets.all(08),
        contentPadding: EdgeInsets.all(0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: displayDialog(context));
  }

  Container displayDialog(
    BuildContext context,
  ) {
    final theme = Theme.of(context);
    return Container(
        width: ScreenSpace.width(context),
        padding: EdgeInsets.all(10),
        child: Container(
            width: ScreenSpace.width(context),
            height: ScreenSpace.fullHeight(context)*0.5,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SearchWidgetMember(
                    theme: theme,
                    cont: textEditingController,
                    filter: context.read<RulesCreationContoller>().filterTitleList),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                Expanded(
                  child: ListView.builder(
                    itemCount: context.watch<RulesCreationContoller>().filtertitle.length,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: () {
                          Get.back();
                          context.read<RulesCreationContoller>().mycontroller[0].text = context.read<RulesCreationContoller>().filtertitle[index];
                          setState(() { });
                        },
                        child: Container(
                           margin: const EdgeInsets.only(bottom:10.0),
                          padding: EdgeInsets.symmetric(
                              vertical: ScreenSpace.bodyheight(context) * 0.01,
                              horizontal: ScreenSpace.width(context) * 0.01),
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10.0)),
                            //color: theme.cardColor,
                          ),
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [],
                              ),
                              SizedBox(
                                  width: ScreenSpace.width(context) * 0.06),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    context.read<RulesCreationContoller>().filtertitle[index],
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold),
                                  ),
                                 
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            )));
  }
}
