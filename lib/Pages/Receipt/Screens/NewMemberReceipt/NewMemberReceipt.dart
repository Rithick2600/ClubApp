// ignore_for_file: must_be_immutable

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/ReceiptController.dart';
import 'package:clubapp/Models/ServiceModels/RecieptModel/NewMemberRecieptPost.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Widgets/NewAppBar.dart';

class NewMemberReceipt extends StatefulWidget {
  NewMemberReceipt(
      {super.key, required this.titles, this.isMap, this.recieptdata});
  String titles;
  bool? isMap;
  NewMemRecieptPost? recieptdata;
  @override
  State<NewMemberReceipt> createState() => _NewMemberReceiptState();
}

class _NewMemberReceiptState extends State<NewMemberReceipt> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ReceiptCon>().newMemReswt();
      if (widget.recieptdata != null) {
        context.read<ReceiptCon>().mapview(widget.recieptdata!);
      } else {
        context.read<ReceiptCon>().getVoucherNo(true, true);
      }
      setState(() {});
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
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        width: ScreenSpace.width(context),
        child: SingleChildScrollView(
          child: Form(
              key: context.read<ReceiptCon>().newMemformkey,
              child: Column(
                children: [
                  Container(
                    child: TextFormField(
                      controller: context.read<ReceiptCon>().newMemCon[0],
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
                  SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                  Container(
                    child: TextFormField(
                      onTap: () {
                        if (widget.isMap == true) {
                          context.read<ReceiptCon>().showDate(context, 1, true);
                        }
                      },
                      controller: context.read<ReceiptCon>().newMemCon[1],
                      readOnly: true,
                      decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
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
                  SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                  Container(
                    child: TextFormField(
                      controller: context.read<ReceiptCon>().newMemCon[2],
                      keyboardType: TextInputType.number,
                      readOnly: widget.isMap == false ? true : false,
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
                          labelText: 'Amount',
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
                    child: TextFormField(
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(10),
                      ],
                      controller: context.read<ReceiptCon>().newMemCon[3],
                      readOnly: widget.isMap == false ? true : false,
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
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                  Container(
                    width: ScreenSpace.width(context) * 0.95,
                    decoration: BoxDecoration(
                      border: Border(
                          bottom:
                              BorderSide(width: 1, color: theme.primaryColor)),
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
                          enabledBorder: InputBorder.none,
                          border: InputBorder.none),
                      value: context.read<ReceiptCon>().selectedPaymntNewMemPay,
                      icon: Icon(
                        Icons.arrow_downward,
                        color: theme.primaryColor,
                      ),
                      iconSize: ScreenSpace.width(context) * 0.05,
                      style: theme.textTheme.bodySmall!.copyWith(
                          //color: theme.primaryColor
                          ),
                      isExpanded: true,
                      onChanged: widget.isMap == false
                          ? null
                          : (val) {
                              context
                                  .read<ReceiptCon>()
                                  .choosedPaymentModeNW(val.toString());
                            },

                      items: context.read<ReceiptCon>().modePayment.map((e) {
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
                  SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
                  widget.isMap == false
                      ? SizedBox()
                      : Column(
                          children: [
                            CustomBtn(
                              width: ScreenSpace.width(context),
                              label:
                                  context.read<ReceiptCon>().editNewMem == false
                                      ? 'Save'
                                      : 'Update',
                              isclicked:
                                  context.watch<ReceiptCon>().isbtnnewclicked,
                              onTap: () {
                                context.read<ReceiptCon>().editNewMem == false
                                    ? context
                                        .read<ReceiptCon>()
                                        .postNewMemberReceipt()
                                    : context
                                        .read<ReceiptCon>()
                                        .editNewMemberReceipt(
                                            widget.recieptdata!.receiptNo!);
                              },
                            ),
                            SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.02),
                            context.read<ReceiptCon>().editNewMem == false
                                ? SizedBox()
                                : CustomBtn(
                                    width: ScreenSpace.width(context),
                                    label: 'Delete',
                                    isclicked:
                                        context.watch<ReceiptCon>().delete,
                                    onTap: () {
                                      showWarningDialog();
                                    },
                                  ),
                          ],
                        ),
                ],
              )),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.edit),
          onPressed: () {
            context.read<ReceiptCon>().enableEdit();
            setState(() {
              widget.isMap = true;
            });
          }),
    );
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
                          .deleteReceipt(widget.recieptdata!.receipt!);
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
}
