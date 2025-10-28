// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings, prefer_const_constructors_in_immutables

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Models/ServiceModels/GetVoucherData.dart';
import 'package:clubapp/Pages/Receipt/Widgets/SearchDropdown.dart';
import 'package:clubapp/Pages/Voucher/Widgets/ProjectDialog.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/ImageSwiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/VoucherController.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../../Widgets/PathPDF.dart';
import '../../../Widgets/Photo_FilePage.dart';

class VoucherNewPage extends StatefulWidget {
  VoucherNewPage({super.key, required this.titles, this.voucher});

  final String titles;
  final VoucherGet? voucher;

  @override
  State<VoucherNewPage> createState() => _VoucherNewPageState();
}

class _VoucherNewPageState extends State<VoucherNewPage> {
// @override
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.voucher != null) {
        context.read<Vouchercont>().mapValueEdit(widget.voucher!);
      } else {
        context.read<Vouchercont>().newVoucherInit();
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
        body: widget.voucher == null &&
                context.watch<Vouchercont>().voucherapiCalled == false
            ? Center(child: CircularProgressIndicator())
            : SizedBox(
                width: ScreenSpace.width(context),
                // height: ScreenSpace.bodyheight(context),
                child: SingleChildScrollView(
                  child: Form(
                    key: context.read<Vouchercont>().formkey,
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
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller:
                                context.read<Vouchercont>().mycontroller[0],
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
                                labelText: 'Voucher No',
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
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            onTap: () {
                              context.read<Vouchercont>().showDate(context, 1);
                            },
                            controller:
                                context.read<Vouchercont>().mycontroller[1],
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
                                suffixIcon: Icon(
                                  Icons.calendar_month_outlined,
                                  color: theme.primaryColor,
                                ),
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
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller:
                                context.read<Vouchercont>().mycontroller[2],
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
                                labelText: 'Amount Paid',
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
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller:
                                context.read<Vouchercont>().mycontroller[3],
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
                                labelText: 'Invoice No',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor)),
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller:
                                context.read<Vouchercont>().mycontroller[5],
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
                                labelText: 'Invoice Name',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor)),
                          ),
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            onTap: () {
                              context.read<Vouchercont>().showDate(context, 4);
                            },
                            controller:
                                context.read<Vouchercont>().mycontroller[4],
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
                        // SizedBox(
                        //     height: ScreenSpace.bodyheight(context) * 0.01),
                        // Container(
                        //   padding: EdgeInsets.all(10),
                        //   childupdate: TextFormField(
                        //     controller:
                        //         context.read<Vouchercont>().mycontroller[5],
                        //     keyboardType: TextInputType.number,
                        //     decoration: InputDecoration(
                        //         focusedBorder: UnderlineInputBorder(
                        //             borderSide:
                        //                 BorderSide(color: theme.primaryColor)),
                        //         enabledBorder: UnderlineInputBorder(
                        //             borderSide:
                        //                 BorderSide(color: theme.primaryColor)),
                        //         border: UnderlineInputBorder(
                        //             borderSide:
                        //                 BorderSide(color: theme.primaryColor)),
                        //         labelText: 'Amount in Words',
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
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        //  Container(
                        // padding: EdgeInsets.all(10),
                        // child: TextFormField(
                        // controller: context.read<Vouchercont>().mycontroller[6],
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
                        //        SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller:
                                context.read<Vouchercont>().mycontroller[7],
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
                                labelText: 'Project Name',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor),

                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      context
                                          .read<Vouchercont>()
                                          .convertDataProject()
                                          .then((value) {
                                        showDialog<dynamic>(
                                            context: context,
                                            builder: (_) {
                                              return DropdownPageSlctV(
                                                dropdownSelect: 2,
                                              );
                                            }).then((value) {});
                                      });
                                    },
                                    icon: Icon(
                                      Icons.arrow_downward,
                                      color: theme.primaryColor,
                                      size: ScreenSpace.width(context) * 0.05,
                                    ))    
                                    
                                    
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
                          width: ScreenSpace.width(context),
                          padding: EdgeInsets.only(top: 1, left: 10, right: 10),
                          
                          child: Container(
                            decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    width: 1, color: theme.primaryColor)),
                            //borderRadius: BorderRadius.circular(8)
                          ),
                            child: DropdownButtonFormField(
                              validator: (value) =>
                                                  value == null ? '*Required' : null,
                              hint: Text(
                                "Select Mode of Payment",
                                style: theme.textTheme.bodyMedium!
                                    .copyWith(color: theme.primaryColor),
                              ),
                              value: context.read<Vouchercont>().selectedPaymnt,
                              icon: Icon(
                                Icons.arrow_drop_down,
                                color: theme.primaryColor,
                              ),
                              decoration: InputDecoration(
                                                  focusedBorder: InputBorder.none,
                                                  enabledBorder: InputBorder.none,
                                                  border: InputBorder.none),
                              iconSize: 30,
                              style: theme.textTheme.bodySmall!
                                  .copyWith(color: theme.primaryColor),
                              isExpanded: true,
                              onChanged: (val) {
                                context
                                    .read<Vouchercont>()
                                    .choosedPayment(val.toString());
                              },
                              items: context
                                  .read<Vouchercont>()
                                  .modePayment
                                  .map((e) {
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
                        ),
                        //  Container(//cash, imps, neft, upi, bank transfer
                        // padding: EdgeInsets.all(10),
                        // child: TextFormField(
                        // controller: context.read<Vouchercont>().mycontroller[8],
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
                        //    labelText:'Mode of Payment',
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
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            onTap: () async {
                              context
                                  .read<Vouchercont>()
                                  .openMediafiles(context);
                            },
                            controller:
                                context.read<Vouchercont>().mycontroller[9],
                            readOnly: true,
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: Colors.white),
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
                                labelText: 'Attachments',
                                labelStyle: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor),
                                suffixIcon: Icon(
                                  Icons.photo_camera_back,
                                  color: theme.primaryColor,
                                )),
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
                        context.watch<Vouchercont>().files.isEmpty
                            ? Container()
                            : Container(
                                // color: Colors.red,
                                width: ScreenSpace.width(context),
                                height: ScreenSpace.bodyheight(context) * 0.15,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      context.watch<Vouchercont>().files.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal:
                                              ScreenSpace.width(context) *
                                                  0.02),
                                      width: ScreenSpace.width(context) * 0.3,
                                      decoration: BoxDecoration(
                                          border:
                                              Border.all(color: Colors.white),
                                          color: Colors.white),
                                      child: context
                                              .watch<Vouchercont>()
                                              .files[index]
                                              .path
                                              .split('/')
                                              .last
                                              .toString()
                                              .toLowerCase()
                                              .contains("pdf")
                                          ? Stack(
                                              children: [
                                                PDFFMPath(
                                                  url: context
                                                      .read<Vouchercont>()
                                                      .files[index]
                                                      .path,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    print("object");
                                                    Get.to(() => PDFFMPath(
                                                        url: context
                                                            .read<Vouchercont>()
                                                            .files[index]
                                                            .path));
                                                  },
                                                  onLongPress: () {
                                                    context
                                                        .read<Vouchercont>()
                                                        .deleteFile(index);
                                                  },
                                                  child: Container(
                                                    width: ScreenSpace.width(
                                                            context) *
                                                        0.3,
                                                    height:
                                                        ScreenSpace.bodyheight(
                                                                context) *
                                                            0.15,
                                                    // color: Colors.red,
                                                  ),
                                                ),
                                                Positioned(
                                                    left: ScreenSpace.width(
                                                            context) *
                                                        0.18,
                                                    top: -5,
                                                    child: Container(
                                                      child: IconButton(
                                                          onPressed: () {
                                                            context
                                                                .read<
                                                                    Vouchercont>()
                                                                .deleteFile(
                                                                    index);
                                                          },
                                                          icon: Icon(
                                                            Icons.remove_circle,
                                                            color:
                                                                Colors.red[600],
                                                            size: ScreenSpace
                                                                    .bodyheight(
                                                                        context) *
                                                                0.05,
                                                          )),
                                                    ))
                                              ],
                                            )
                                          //
                                          : (context
                                                      .watch<Vouchercont>()
                                                      .files[index]
                                                      .path
                                                      .split('/')
                                                      .last
                                                      .toString()
                                                      .toLowerCase()
                                                      .contains("png") ||
                                                  context
                                                      .watch<Vouchercont>()
                                                      .files[index]
                                                      .path
                                                      .split('/')
                                                      .last
                                                      .toString()
                                                      .toLowerCase()
                                                      .contains("jpg") ||
                                                  context
                                                      .watch<Vouchercont>()
                                                      .files[index]
                                                      .path
                                                      .split('/')
                                                      .last
                                                      .toString()
                                                      .toLowerCase()
                                                      .contains("jpeg") ||
                                                  context
                                                      .watch<Vouchercont>()
                                                      .files[index]
                                                      .path
                                                      .split('/')
                                                      .last
                                                      .toString()
                                                      .toLowerCase()
                                                      .contains("webp"))
                                              ? Stack(
                                                  children: [
                                                    InkWell(
                                                       onTap: () {
                                                        Get.to(() =>ImageSwiper
                                                       //  PhotofilePage
                                                       (index,  context
                                                      .watch<Vouchercont>()
                                                      .files));   
                                                  },
                                                        child: Container(
                                                      child: Image.file(
                                                        context
                                                            .read<Vouchercont>()
                                                            .files[index],
                                                        fit: BoxFit.cover,
                                                        width:
                                                            ScreenSpace.width(
                                                                    context) *
                                                                0.3,
                                                        height: ScreenSpace
                                                                .bodyheight(
                                                                    context) *
                                                            0.15,
                                                      ),
                                                    )),
                                                    Positioned(
                                                        left: ScreenSpace.width(
                                                                context) *
                                                            0.18,
                                                        top: -5,
                                                        child: Container(
                                                          child: IconButton(
                                                              onPressed: () {
                                                                context
                                                                    .read<
                                                                        Vouchercont>()
                                                                    .deleteFile(
                                                                        index);
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .remove_circle,
                                                                color: Colors
                                                                    .red[600],
                                                                size: ScreenSpace
                                                                        .bodyheight(
                                                                            context) *
                                                                    0.05,
                                                              )),
                                                        ))
                                                  ],
                                                )
                                              : InkWell(
                                                  onTap: () {
                                                    print(context
                                                        .read<Vouchercont>()
                                                        .files[index]
                                                        .path);
                                                  },
                                                  child: Container(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                    );
                                  },
                                ),
                              ),
                        SizedBox(
                          height: 10,
                        ),
                          Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: ScreenSpace.width(context) * 0.03),
                            child: CustomBtn(
                                  width: ScreenSpace.width(context) ,
                                  label:
                                      widget.voucher != null ? 'Update' : 'Save',
                                  isclicked:
                                      context.read<Vouchercont>().isclicked,
                                  onTap: context.read<Vouchercont>().isclicked ==
                                          true
                                      ? null
                                      : () {
                                          widget.voucher != null
                                              ? context
                                                  .read<Vouchercont>()
                                                  .validateUpdate(
                                                      2, widget.voucher!)
                                              : context
                                                  .read<Vouchercont>()
                                                  .validateLogin();
                                        },
                                ),
                          ),
                           SizedBox(
                          height: 10,
                        ),
                      Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: ScreenSpace.width(context) * 0.03),
                          child: CustomBtn(
                            width: ScreenSpace.width(context),
                            label: 'Clear',
                            isclicked: false,
                            onTap: () {
                              context.read<Vouchercont>().clearALL();
                            },
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                          widget.voucher != null ?
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: ScreenSpace.width(context) * 0.03),
                          child:
                          CustomBtn(
                            width: ScreenSpace.width(context),
                            label: 'Delete',
                            isclicked:  context.watch<Vouchercont>().delete,
                            onTap: () {
                             showWarningDialog();
                            },
                          ),
                        ):Container(),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.04),
                      ],
                    ),
                  ),
                ),
              ));
  }

  
   void showWarningDialog() async{
    Get.defaultDialog(
      // contentPadding:EdgeInsets.zero,
      title: 'Are you sure want to delete',
      content: Container(
        width: ScreenSpace.width(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: ScreenSpace.width(context)*0.3,
              child: ElevatedButton(onPressed: (){
                    Get.back();
              }, child: Text('No')),
            ),
            Container(
              width: ScreenSpace.width(context)*0.3,
              child: ElevatedButton(onPressed: (){
                Get.back();
                context.read<Vouchercont>().deleteVoucher(widget.voucher!.id);
              }, child: Text('Yes')),
            )
          ],
        ),
      )
    );
  }
}
