// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/ReceiptController.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:clubapp/Pages/Receipt/Screens/NewMemberReceipt/NewMemberReceipt.dart';
import 'package:clubapp/Pages/Receipt/Widgets/NewMemberRecieptCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class NewMemRecieptview extends StatefulWidget {
  const NewMemRecieptview({super.key, required this.titles});
  final String titles;

  @override
  State<NewMemRecieptview> createState() => _NewMemRecieptviewState();
}

class _NewMemRecieptviewState extends State<NewMemRecieptview> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return context.watch<ReceiptCon>().getAllNewMemReceipt.isEmpty &&
            context.watch<ReceiptCon>().apicalledRecipt2.isEmpty
        ? Center(child: CircularProgressIndicator())
        : context.watch<ReceiptCon>().getAllNewMemReceipt.isEmpty &&
                context.watch<ReceiptCon>().apicalledRecipt2.isNotEmpty
            ? Center(child: Text(context.watch<ReceiptCon>().apicalledRecipt1))
            : Container(
                width: ScreenSpace.width(context),
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    SearchWidgetMember(
                      theme: theme,
                      cont: context.read<ReceiptCon>().searchTxtNewMem,
                      filter:  context.read<ReceiptCon>().filterreceiptNM,
                    ),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),
                    Expanded(
                      child:  RefreshIndicator(
                          onRefresh: () {
                            return context
                                .read<ReceiptCon>()
                                .swipeRefreshIndiactorReceiptNM();
                          },
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: context
                              .watch<ReceiptCon>()
                              .filtergetAllNewMemReceipt
                              .length,
                          itemBuilder: (BuildContext context, int index) {
                            final voucher = context
                                .watch<ReceiptCon>()
                                .filtergetAllNewMemReceipt[index];
                            return PostTileRecieptNM(
                              callback: () {
                               Get.to(()=> NewMemberReceipt(titles: 'Receipt Details',isMap: false,
                               recieptdata: voucher,
                               ));
                              },
                              recieptNM: voucher,
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              );
  }
}
