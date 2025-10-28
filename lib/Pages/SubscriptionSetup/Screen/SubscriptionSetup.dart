// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sort_child_properties_last

import 'dart:io';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;
import 'package:provider/provider.dart';
import '../../../Controllers/SubscriptionCon.dart';
import '../../../Widgets/NewAppBar.dart';

class SubscriptionSetup extends StatefulWidget {
  const SubscriptionSetup({super.key, required this.titles});
  final String titles;
  @override
  State<SubscriptionSetup> createState() => _SubscriptionSetupState();
}

class _SubscriptionSetupState extends State<SubscriptionSetup>
    with TickerProviderStateMixin {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return
        //  Scaffold(
        //     appBar: appbarNew(
        //       widget.titles,
        //       theme,
        //       context,
        //     ),
        //     body:
        (context.watch<SubscriptionCon>().subsCriptionDetails.isEmpty &&
                context.watch<SubscriptionCon>().apicalled == false)
            ? Center(child: CircularProgressIndicator())
            : Container(
                width: ScreenSpace.width(context),
                // height: ScreenSpace.bodyheight(context),
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSpace.width(context) * 0.02,
                ),
                //Paddings.padding2(context),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      Row(
                        children: [
                          Container(
                            child: Text(
                              "Subscription ",
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                          Platform.isAndroid
                              ? Switch(
                                  // thumb color (round icon)
                                  activeColor: theme.primaryColor,
                                  activeTrackColor:
                                      theme.primaryColor.withOpacity(0.5),
                                  inactiveThumbColor: Colors.blueGrey.shade600,
                                  inactiveTrackColor: Colors.grey.shade400,
                                  splashRadius: 50.0,
                                  // boolean variable value
                                  value: context
                                      .read<SubscriptionCon>()
                                      .subsPageActive,
                                  // changes the state of the switch
                                  onChanged: (value) {
                                    context
                                        .read<SubscriptionCon>()
                                        .isactivesubs(value);
                                  })
                              : Container(
                                  child: CupertinoSwitch(
                                    // overrides the default green color of the track
                                    activeColor:
                                        theme.primaryColor.withOpacity(0.5),
                                    // color of the round icon, which moves from right to left
                                    thumbColor: theme.primaryColor,
                                    // when the switch is off
                                    trackColor: Colors.black12,
                                    // boolean variable value
                                    value: context
                                        .read<SubscriptionCon>()
                                        .subsPageActive,
                                    // changes the state of the switch
                                    onChanged: (value) {
                                      context
                                          .read<SubscriptionCon>()
                                          .isactivesubs(value);
                                    },
                                  ),
                                ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      PayementCard(
                        theme: theme,
                        payname: 'Club',
                        controller:
                            context.read<SubscriptionCon>().controllerclub,
                        txtController:
                            context.read<SubscriptionCon>().mycontroller[0],
                        checkboxMethod: context.watch<SubscriptionCon>().isClub,
                        fixed: context.watch<SubscriptionCon>().isClubFixed,
                        focus: context.watch<SubscriptionCon>().focus[0],
                        autoFocus: context.watch<SubscriptionCon>().isfocus[0],
                        formkey: context.read<SubscriptionCon>().formkey[0],
                        editorFocusNode:
                            context.read<SubscriptionCon>().editorFocusNode[0],
                      ),
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      PayementCard(
                        theme: theme,
                        payname: 'Charity',
                        txtController:
                            context.read<SubscriptionCon>().mycontroller[1],
                        controller:
                            context.read<SubscriptionCon>().controllercharity,
                        checkboxMethod:
                            context.read<SubscriptionCon>().isCharity,
                        fixed: context.read<SubscriptionCon>().isCharityFixed,
                        focus: context.watch<SubscriptionCon>().focus[1],
                        autoFocus: context.watch<SubscriptionCon>().isfocus[1],
                        formkey: context.read<SubscriptionCon>().formkey[1],
                        editorFocusNode:
                            context.read<SubscriptionCon>().editorFocusNode[1],
                      ),
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      PayementCard(
                        theme: theme,
                        payname: 'Trust',
                        txtController:
                            context.read<SubscriptionCon>().mycontroller[2],
                        controller:
                            context.read<SubscriptionCon>().controllertrust,
                        checkboxMethod: context.read<SubscriptionCon>().isTrust,
                        fixed: context.read<SubscriptionCon>().isTrustFixed,
                        focus: context.watch<SubscriptionCon>().focus[2],
                        autoFocus: context.watch<SubscriptionCon>().isfocus[2],
                        formkey: context.read<SubscriptionCon>().formkey[2],
                        editorFocusNode:
                            context.read<SubscriptionCon>().editorFocusNode[2],
                      ),
                      Container(
                        width: ScreenSpace.width(context),
                        height: ScreenSpace.bodyheight(context) * 0.06,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<SubscriptionCon>().callSave();
                          },
                          child: Text(
                            'Save',
                            style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          )),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              );
    //);
  }
}

class PayementCard extends StatelessWidget {
  PayementCard(
      {super.key,
      required this.theme,
      required this.payname,
      required this.controller,
      required this.txtController,
      required this.checkboxMethod,
      required this.fixed,
      required this.focus,
      required this.autoFocus,
      required this.formkey,
      required this.editorFocusNode});

  final ThemeData theme;
  final String payname;
  final fq.QuillController controller;
  final TextEditingController txtController;
  final bool checkboxMethod;
  final bool fixed;
  final FocusNode focus;
  final bool autoFocus;
  final GlobalKey<FormState> formkey;
  FocusNode editorFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<SubscriptionCon>().config.disableKeyBoard(context);
      },
      child: Card(
        child: Container(
          padding: EdgeInsets.all(10),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            child: Text(
                              "${payname}",
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(color: theme.primaryColor),
                            ),
                          ),
                          StatefulBuilder(builder: (context, st) {
                            return Checkbox(
                              checkColor: Colors.white,
                              value: checkboxMethod,
                              onChanged: (bool? value) {
                                st(() {
                                  context
                                      .read<SubscriptionCon>()
                                      .changeClub(value, payname);
                                });
                              },
                            );
                          }),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            child: Text(
                              "Fixed",
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(color: theme.primaryColor),
                            ),
                          ),
                          StatefulBuilder(builder: (context, st) {
                            return Checkbox(
                              checkColor: Colors.white,
                              //fillColor: ,//MaterialStateProperty.resolveWith(getColor),
                              value: fixed,
                              onChanged: (bool? value) {
                                st(() {
                                  context
                                      .read<SubscriptionCon>()
                                      .changefixed(value, payname);
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                fq.QuillProvider(
                  configurations:
                      fq.QuillConfigurations(controller: controller),
                  child: fq.QuillToolbar(
                          configurations: fq.QuillToolbarConfigurations(
                            
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                            // toolbarSectionSpacing
                            buttonOptions: fq.QuillToolbarButtonOptions(
                              codeBlock: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                                            
                              listBullets: fq.QuillToolbarToggleStyleButtonOptions(
                                 iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)
                              ),
                              listNumbers: fq.QuillToolbarToggleStyleButtonOptions(
                                 iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)
                              ),
                              
                              toggleCheckList: fq.QuillToolbarToggleCheckListButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              italic: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              quote: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              direction: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              
                                indentDecrease: fq.QuillToolbarIndentButtonOptions(
                                    iconTheme: fq.QuillIconTheme(
                                        iconUnselectedColor: Colors.black)),
                                indentIncrease: fq.QuillToolbarIndentButtonOptions(
                                    iconTheme: fq.QuillIconTheme(
                                        iconUnselectedColor: Colors.black)),
                                inlineCode:
                                    fq.QuillToolbarToggleStyleButtonOptions(
                                        iconTheme: fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                                search: fq.QuillToolbarSearchButtonOptions(
                                    iconTheme: fq.QuillIconTheme(
                                        iconUnselectedColor: Colors.black)),
                                selectAlignmentButtons:
                                    fq.QuillToolbarSelectAlignmentButtonOptions(
                                        iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                selectHeaderStyleButtons: fq.QuillToolbarSelectHeaderStyleButtonsOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                small: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                strikeThrough: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                subscript: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                superscript: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                bold: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                clearFormat: fq.QuillToolbarClearFormatButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                fontSize: fq.QuillToolbarFontSizeButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                fontFamily: fq.QuillToolbarFontFamilyButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                redoHistory: fq.QuillToolbarHistoryButtonOptions(isUndo: false, iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                undoHistory: fq.QuillToolbarHistoryButtonOptions(isUndo: true, iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                underLine: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                linkStyle: fq.QuillToolbarLinkStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                color: fq.QuillToolbarColorButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                backgroundColor: fq.QuillToolbarColorButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black))),
                            customButtons: [
                              
                              fq.QuillToolbarCustomButtonOptions(
                                // iconColor: Colors.amber,
                                iconTheme: fq.QuillIconTheme(
                                    iconUnselectedColor: Colors.black),
                              ),
                            ],

                            sectionDividerColor: Colors.red,
                            multiRowsDisplay: false,
                          ),
                        ),
                ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.015),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: ScreenSpace.width(context) * 0.02),
                  child: Text(
                    "Details",
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.primaryColor),
                    textAlign: TextAlign.left,
                  ),
                ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
                Container(
                  width: ScreenSpace.width(context),
                  height: ScreenSpace.bodyheight(context) * 0.15,
                  margin: EdgeInsets.all(10),
                  // padding: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: theme.primaryColor))),
                  child: fq.QuillProvider(
                    configurations: fq.QuillConfigurations(
                      controller: controller,
                    ),
                    child: fq.QuillEditor(
                      configurations: fq.QuillEditorConfigurations(
                        scrollable: true,
                        padding: EdgeInsets.all(5),
                        autoFocus: false,
                        readOnly: false,
                        expands: false,
                      ),

                      scrollController: ScrollController(),
                      focusNode: editorFocusNode,

                      // true for view only mode
                    ),
                  ),
                ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: ScreenSpace.width(context) * 0.02),
                  child: TextFormField(
                    controller: txtController,
                    focusNode: focus,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Amount',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "*Required";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
