// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/Receipt/Screens/NewReceipt.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/ReceiptController.dart';
import '../../../Models/ServiceModels/RecieptModel/GetAllReceipt.dart';
import '../../../Widgets/NewAppBar.dart';

class ReceiptDetailsPage extends StatelessWidget {
  ReceiptDetailsPage(
      {super.key, required this.titles, required this.receiptData});

  final String titles;
  RecieptGetAll receiptData;
// @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(
        titles,
        theme,
        context,
      ), // () { }
      body: SizedBox(
        width: ScreenSpace.width(context),
        // height: ScreenSpace.bodyheight(context),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: ScreenSpace.bodyheight(context) * 0.02,
              ),
              Text(
                titles,
                style: theme.textTheme.headlineMedium,
              ),
              SizedBox(
                height: ScreenSpace.bodyheight(context) * 0.01,
              ),
              Container(
                padding: EdgeInsets.all(10),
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
                                  ?.copyWith(color: theme.primaryColor),
                            ),
                          ),
                          Radio(
                            value: "1",
                            groupValue: context.read<ReceiptCon>().membermode,
                            onChanged: (value) {
                              context.read<ReceiptCon>().paymentMode(value!);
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
                                  ?.copyWith(color: theme.primaryColor),
                            ),
                          ),
                          Radio(
                            value: "2",
                            groupValue: context.read<ReceiptCon>().membermode,
                            onChanged: (value) {
                              context.read<ReceiptCon>().paymentMode(value!);
                            },
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[0],
                  keyboardType: TextInputType.number,
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[1],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Date',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              context.read<ReceiptCon>().membermode == "2"
                  ? Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller:
                                context.read<ReceiptCon>().mycontroller[14],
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
                                labelText: 'Non member name',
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
                      ],
                    )
                  : Container(),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[2],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[3],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: context.read<ReceiptCon>().membermode == "2"
                          ? "Refered Member"
                          : 'Donor Name',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[4],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[5],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[6],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Pincode',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[7],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Mobile',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[8],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Email',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              context.read<ReceiptCon>().membermode == "2"
                  ? Container(
                      padding: EdgeInsets.all(10),
                      child: TextFormField(
                        controller: context.read<ReceiptCon>().mycontroller[9],
                        readOnly: true,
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
                            labelText: 'Pan No',
                            labelStyle: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.primaryColor)),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "*Required";
                          }
                          return null;
                        },
                      ),
                    )
                  : SizedBox(),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              //  Container(
              //   padding: EdgeInsets.all(10),
              //   child: TextFormField(
              //   controller: context.read<ReceiptCon>().mycontroller[10],
              //   readOnly: true,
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
              // SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              //  Container(
              //   padding: EdgeInsets.all(10),
              //   child: TextFormField(
              //   controller: context.read<ReceiptCon>().mycontroller[11],
              //   readOnly: true,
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
              //      labelText:'Towards',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[12],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Project Name',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<ReceiptCon>().mycontroller[13],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Mode of Payment',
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
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              // Padding(
              //   padding: EdgeInsets.symmetric(
              //    horizontal: ScreenSpace.width(context)*0.03),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //         CustomBtn(
              //           width: ScreenSpace.width(context)*0.3,
              //           label: 'Send via Whatsapp',
              //           isclicked:  false,
              //           onTap: () {  },
              //           ),
              //        CustomBtn(
              //           width: ScreenSpace.width(context)*0.3,
              //           label: 'Sent Status Needed',
              //           isclicked:  false,
              //           onTap: () {  },
              //           ),
              //            CustomBtn(
              //           width: ScreenSpace.width(context)*0.3,
              //           label: 'Print',
              //           isclicked:  false,
              //           onTap: () {  },
              //           ),
              //     ],
              //   ),
              // ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.04),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 60),
        child: FloatingActionButton(
          onPressed: () {
            context.read<ReceiptCon>().callMembersApi();
            context.read<ReceiptCon>().callProjectListApi();
            Get.to(() => RecieptNewPage(
                  titles: titles,
                  recieptGetAll: receiptData,
                ));
          },
          child: Icon(
            Icons.edit,
          ),
        ),
      ),
    );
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
}
