// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:clubapp/Pages/Receipt/Screens/Receiptdetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/ReceiptController.dart';
import '../Widgets/ReceiptCard.dart';

class ReceiptPage extends StatefulWidget {
  const ReceiptPage({super.key, required this.titles});
  final String titles;

  @override
  State<ReceiptPage> createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  //     context.read<ReceiptCon>().resetAll();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return
        // Scaffold(
        //   backgroundColor: Colors.grey[200],
        //   appBar: appbarNew(widget.titles, theme, context, ),//() { }
        //   body:
        context.watch<ReceiptCon>().getAllReceipt.isEmpty &&
                context.watch<ReceiptCon>().apicalledRecipt1.isEmpty
            ? Center(child: CircularProgressIndicator())
            : context.watch<ReceiptCon>().getAllReceipt.isEmpty &&
                    context.watch<ReceiptCon>().apicalledRecipt1.isNotEmpty
                ? Center(
                    child: Text(context.watch<ReceiptCon>().apicalledRecipt1))
                : Container(
                    width: ScreenSpace.width(context),
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        SearchWidgetMember(
                          theme: theme,
                          cont: context.read<ReceiptCon>().searchTxtCont,
                          filter: context.read<ReceiptCon>().filterreceipt,
                        ),
                        SizedBox(
                          height: ScreenSpace.bodyheight(context) * 0.01,
                        ),
                        Expanded(
                          child:  RefreshIndicator(
                          onRefresh: () {
                            return context
                                .read<ReceiptCon>()
                                .swipeRefreshIndiactorReceipt();
                          },
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: context
                                  .read<ReceiptCon>()
                                  .filterAllReceipt
                                  .length,
                              itemBuilder: (
                                BuildContext context, int index) {
                                final voucher = context
                                    .read<ReceiptCon>()
                                    .filterAllReceipt[index];
                                return PostTileReciept(voucher, callback: () {
                                  context.read<ReceiptCon>().mapValues(voucher);
                                  Get.to(() => ReceiptDetailsPage(
                                        titles: 'Receipt',
                                        receiptData: voucher,
                                      ));
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    // ),
//     floatingActionButton:
//     FloatingActionButton(onPressed: (){
//       context.read<ReceiptCon>(). callMembersApi();
//  context.read<ReceiptCon>().callProjectListApi();
//       context.read<ReceiptCon>().resetAll();
//       Get.to(()=> RecieptNewPage(titles: 'Receipt',));
//     },
//     child: Icon(Icons.add,

//     ),
//     ),
                  );
  }
}
