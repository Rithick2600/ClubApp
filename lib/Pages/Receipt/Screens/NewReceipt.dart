// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings, sized_box_for_whitespace, deprecated_member_use, prefer_typing_uninitialized_variables

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Models/ServiceModels/RecieptModel/GetAllReceipt.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/ReceiptController.dart';
import '../../../Widgets/NewAppBar.dart';
import '../Widgets/DonarDropdown.dart';
import '../Widgets/SearchDropdown.dart';

class RecieptNewPage extends StatefulWidget {
  RecieptNewPage({super.key, required this.titles, this.recieptGetAll});

  final String titles;
  RecieptGetAll? recieptGetAll;

  @override
  State<RecieptNewPage> createState() => _RecieptNewPageState();
}

class _RecieptNewPageState extends State<RecieptNewPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ReceiptCon>().resetAll();
      context.read<ReceiptCon>().mapEdit(widget.recieptGetAll);
      if (widget.recieptGetAll == null) {
        context.read<ReceiptCon>().getVoucherNo( false,true);
      }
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
        ), //() { }
        body: context.watch<ReceiptCon>().allMembers.isEmpty &&
                context.watch<ReceiptCon>().projectlist.isEmpty
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                width: ScreenSpace.width(context),
                // height: ScreenSpace.bodyheight(context),
                child: SingleChildScrollView(
                  child: Form(
                    key: context.read<ReceiptCon>().formkey,
                    child: Column(
                      children: [
                        SizedBox(
                          height: ScreenSpace.bodyheight(context) * 0.02,
                        ),
                        Text(
                          widget.titles,
                          style: theme.textTheme.headlineMedium,
                        ),
                        SizedBox(
                          height: ScreenSpace.bodyheight(context) * 0.01,
                        ),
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
                                        'Member',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                                color: theme.primaryColor),
                                      ),
                                    ),
                                    Radio(
                                      value: "1",
                                      groupValue:
                                          context.read<ReceiptCon>().membermode,
                                      onChanged: (value) {
                                        context
                                            .read<ReceiptCon>()
                                            .paymentMode(value!);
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
                                        'Non Member',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                                color: theme.primaryColor),
                                      ),
                                    ),
                                    Radio(
                                      value: "2",
                                      groupValue:
                                          context.read<ReceiptCon>().membermode,
                                      onChanged: (value) {
                                        context
                                            .read<ReceiptCon>()
                                            .paymentMode(value!);
                                      },
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[0],
                            readOnly: true,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Receipt No',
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
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[1],
                            readOnly: true,
                            onTap: () {
                              context.read<ReceiptCon>().showDate(context, 1);
                            },
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              enabledBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              border: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              labelText: 'Date',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.calendar_month_outlined,
                                color: theme.primaryColor,
                              ),
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "*Required";
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),

                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[2],
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Amount Received',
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
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        context.read<ReceiptCon>().membermode == "2"
                            ? Column(
                                children: [
                                  Container(
                                    child: TextFormField(
                                      controller: context
                                          .read<ReceiptCon>()
                                          .mycontroller[13],
                                      decoration: InputDecoration(
                                          focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor)),
                                          enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor)),
                                          border: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor)),
                                          labelText: 'Non member name',
                                          labelStyle: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                  color: theme.primaryColor)),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "*Required";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                      height: ScreenSpace.bodyheight(context) *
                                          0.01),
                                ],
                              )
                            : Container(),

                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[3],
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText:
                                    context.read<ReceiptCon>().membermode == "2"
                                        ? 'Select Member as reference'
                                        : 'Select Member',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor),
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      showDialog<dynamic>(
                                          context: context,
                                          builder: (_) {
                                            return DonarDropDown();
                                          });
                                    },
                                    icon: Icon(
                                      Icons.arrow_downward,
                                      color: theme.primaryColor,
                                      size: ScreenSpace.width(context) * 0.05,
                                    ))
                                //  Icon(Icons.arrow_drop_down_outlined,
                                //  color: theme.primaryColor,
                                //  size: ScreenSpace.width(context)*0.08,
                                //  )
                                ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "*Required";
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[4],
                            textCapitalization: TextCapitalization.words,
                            readOnly:
                                context.read<ReceiptCon>().membermode == "1"
                                    ? true
                                    : false,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Address',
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
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[5],
                            textCapitalization: TextCapitalization.words,
                            readOnly:
                                context.read<ReceiptCon>().membermode == "1"
                                    ? true
                                    : false,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'City',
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
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(6),
                            ],
                            controller:
                                context.read<ReceiptCon>().mycontroller[6],
                            keyboardType: TextInputType.number,
                            readOnly:
                                context.read<ReceiptCon>().membermode == "1"
                                    ? true
                                    : false,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Pincode',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor)),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "*Required";
                              }
                               if (value.length<6) {
                                return "Enter valid pincode";
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                            ],
                            controller:
                                context.read<ReceiptCon>().mycontroller[7],
                            readOnly:
                                context.read<ReceiptCon>().membermode == "1"
                                    ? true
                                    : false,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Mobile',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor)),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "*Required";
                              }
                               if (value.length<10) {
                                return "Enter valid mobile no";
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[8],
                            readOnly:
                                context.read<ReceiptCon>().membermode == "1"
                                    ? true
                                    : false,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Email',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor)),
                           // validator: (value) {
                            //   if (value!.isEmpty) {
                            //     return "*Required";
                            //   }
                            //   return null;
                            // },
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        context.read<ReceiptCon>().membermode == "2"
                            ? Column(
                                children: [
                                  Container(
                                    child: TextFormField(
                                      inputFormatters: [ LengthLimitingTextInputFormatter(10),
                                       UpperCaseTextFormatter(),
                                      ],
                                      controller: context
                                          .read<ReceiptCon>()
                                          .mycontroller[9],
                                      readOnly: context
                                                  .read<ReceiptCon>()
                                                  .membermode ==
                                              "1"
                                          ? true
                                          : false,

                                      decoration: InputDecoration(
                                          focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor)),
                                          enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor)),
                                          border: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: theme.primaryColor)),
                                          labelText: 'Pan No',
                                          labelStyle: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                  color: theme.primaryColor)),
                                      validator: (va) {
                                          if (va!.isEmpty) {
                                return "*Required";
                              }
                                        if (context
                                                .read<ReceiptCon>()
                                                .isValidPanCardNo(va.toString()) ==
                                            false) {
                                          return "*Invalid Pan number";
                                        }
                              return null;

                                      },
                                    ),
                                  ),
                                  SizedBox(
                                      height: ScreenSpace.bodyheight(context) *
                                          0.01),
                                ],
                              )
                            : Container(),
                        // SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                        //  Container(

                        //   child: TextFormField(
                        //   controller: context.read<ReceiptCon>().mycontroller[10],

                        //    keyboardType:TextInputType.number,
                        //    decoration: InputDecoration(
                        //      focusedBorder: UnderlineInputBorder(
                        //        borderSide: BorderSide(color: theme.primaryColor)
                        //      ),
                        //      enabledBorder: UnderlineInputBorder(
                        //        borderSide: BorderSide(color: theme.primaryColor)
                        //      ),
                        //      border: UnderlineInputBorder(
                        //        borderSide: BorderSide(color: theme.primaryColor)
                        //      ),
                        //      labelText:'Amount in Words',
                        //      labelStyle:theme.textTheme.bodyMedium?.
                        //      copyWith(
                        //       color: theme.primaryColor
                        //      )
                        //    ),
                        //     validator: (value) {
                        //       if(value!.isEmpty){
                        //           return "*Required";
                        //       }
                        //       return null;
                        //     },
                        //   ),
                        // ),
                        //       SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                        //        Container(

                        // child: TextFormField(
                        // controller: context.read<ReceiptCon>().mycontroller[11],

                        //  keyboardType:TextInputType.number,
                        //  decoration: InputDecoration(
                        //    focusedBorder: UnderlineInputBorder(
                        //      borderSide: BorderSide(color: theme.primaryColor)
                        //    ),
                        //    enabledBorder: UnderlineInputBorder(
                        //      borderSide: BorderSide(color: theme.primaryColor)
                        //    ),
                        //    border: UnderlineInputBorder(
                        //      borderSide: BorderSide(color: theme.primaryColor)
                        //    ),
                        //    labelText:'Towards',
                        //    labelStyle:theme.textTheme.bodyMedium?.
                        //    copyWith(
                        //     color: theme.primaryColor
                        //    )
                        //  ),
                        //   validator: (value) {
                        //     if(value!.isEmpty){
                        //         return "*Required";
                        //     }
                        //     return null;
                        //   },
                        // ),
                        //       ),

                        Container(
                          child: TextFormField(
                            onChanged: (v) {
                            //  context.read<ReceiptCon>().changeSelectedPjct(v);
                            },
                            controller:
                                context.read<ReceiptCon>().mycontroller[12],
                            // readOnly: true,
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                border: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: theme.primaryColor)),
                                labelText: 'Select Project Name',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor),
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      context
                                          .read<ReceiptCon>()
                                          .convertDataProject()
                                          .then((value) {
                                        showDialog<dynamic>(
                                            context: context,
                                            builder: (_) {
                                              return DropdownPageSlct(
                                                dropdownSelect: 2,
                                              );
                                            }).then((value) {});
                                      });
                                    },
                                    icon: Icon(
                                      Icons.arrow_downward,
                                      color: theme.primaryColor,
                                      size: ScreenSpace.width(context) * 0.05,
                                    ))),
                            // validator: (value) {
                            //   if(value!.isEmpty){
                            //       return "*Required";
                            //   }
                            //   return null;
                            // },
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          width: ScreenSpace.width(context) * 0.95,
                          padding: EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    width: 1, color: theme.primaryColor)),
                            //borderRadius: BorderRadius.circular(8)
                          ),
                          child: DropdownButtonFormField(
                            //underline: SizedBox(),
                            validator: (value) =>
                                value == null ? 'field required' : null,
                            hint: Text(
                              "Select Mode of Payment",
                              style: theme.textTheme.bodyMedium!
                                  .copyWith(color: theme.primaryColor),
                            ),

                            decoration: InputDecoration(
                                focusedBorder: InputBorder.none,
                                //            UnderlineInputBorder(
                                //    borderSide: BorderSide(color: theme.primaryColor)
                                //  ),
                                enabledBorder: InputBorder.none,
                                //  UnderlineInputBorder(
                                //    borderSide: BorderSide(color: theme.primaryColor)
                                //  ),
                                border: InputBorder.none
                                //  UnderlineInputBorder(
                                //    borderSide: BorderSide(color: theme.primaryColor)
                                //  ),
                                ),
                            value: context.read<ReceiptCon>().selectedPaymnt,
                            icon: Icon(
                              Icons.arrow_downward,
                              color: theme.primaryColor,
                            ),
                            iconSize: ScreenSpace.width(context) * 0.05,
                            style: theme.textTheme.bodySmall!.copyWith(
                                //color: theme.primaryColor
                                ),
                            isExpanded: true,
                            onChanged: (val) {
                              context
                                  .read<ReceiptCon>()
                                  .choosedPayment(val.toString());
                            },

                            items:
                                context.read<ReceiptCon>().modePayment.map((e) {
                              return DropdownMenuItem(
                                  value: "$e",
                                  child: Text(
                                    e.toString(),
                                    style: theme.textTheme.bodyMedium!
                                        .copyWith(color: theme.primaryColor),
                                  ));
                            }).toList(),
                          ),
                        ),
                        //  SizedBox(height: ScreenSpace.bodyheight(context)*0.025),
                        //      gpay(context),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.025),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: ScreenSpace.width(context) * 0.01),
                          child: Column(
                            children: [
                              CustomBtn(
                                width: ScreenSpace.width(context),
                                label: widget.recieptGetAll != null
                                    ? 'Update'
                                    : 'Save',
                                isclicked:  context.watch<ReceiptCon>().isbtnClicked,
                                onTap: () {
                                  context.read<ReceiptCon>().isUpdate == false
                                      ? context
                                          .read<ReceiptCon>()
                                          .validateCreate()
                                      : context
                                          .read<ReceiptCon>()
                                          .validateUpdate();
                                },
                              ),
                              SizedBox(
                                  height:
                                      ScreenSpace.bodyheight(context) * 0.02),
                              CustomBtn(
                                width: ScreenSpace.width(context),
                                label: 'Clear',
                                isclicked: false,
                                onTap: () {},
                              ),
                              SizedBox(
                                  height:
                                      ScreenSpace.bodyheight(context) * 0.02),
                              CustomBtn(
                                width: ScreenSpace.width(context),
                                label: 'Delete',
                                isclicked: context.watch<ReceiptCon>().delete,
                                onTap: () {
                                  showWarningDialog();
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.04),
                      ],
                    ),
                  ),
                ),
              ));
  }

  void showWarningDialog() async {
    Get.defaultDialog(
        // contentPadding:EdgeInsets.zero,
        title: 'Are you sure want to delete',
        content: Container(
          width: ScreenSpace.width(context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text('No')),
              ),
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () {
                      context
                          .read<ReceiptCon>()
                          .deleteReceipt(widget.recieptGetAll!.receipt);
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }

  // ClipRRect _postImagesPager() {
  //   return ClipRRect(
  //     borderRadius: const BorderRadius.only(
  //       bottomLeft: Radius.circular(20.0),
  //       bottomRight: Radius.circular(20.0),
  //     ),
  //     child: AspectRatio(
  //       aspectRatio: 1.0,
  //       child: PageView.builder(
  //         pageSnapping: true,
  //         itemCount: 2,
  //         itemBuilder: (context, index) {
  //           return GestureDetector(
  //             onTap: () {
  //               // cubit.photoBrowser(context, state.postImages[index]);
  //             },
  //             child: Image.asset(
  //               "assets/books.webp",
  //               fit: BoxFit.cover,
  //             ),
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }

  Widget gpay(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context) * 0.1,
      color: Colors.red,
      // child: GooglePayButton(
      //       paymentConfigurationAsset: 'gpay.json',
      //       paymentItems: const [
      //         PaymentItem(
      //           label: 'Total',
      //           amount: '10.00',
      //           status: PaymentItemStatus.final_price,
      //         )
      //       ],
      //       type: GooglePayButtonType.pay,
      //       margin: const EdgeInsets.only(top: 15.0),
      //       onPaymentResult: (result) {
      //         log(result.toString());
      //       },
      //       loadingIndicator: const Center(
      //         child: CircularProgressIndicator(),
      //       ),
      //     ),
    );
  }
}


class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}