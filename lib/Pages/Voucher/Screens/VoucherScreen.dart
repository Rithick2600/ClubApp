// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/VoucherController.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:clubapp/Pages/Voucher/Screens/VoucherDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/NewAppBar.dart';
import 'NewVoucher.dart';
import '../Widgets/VoucherCard.dart';

class VoucherPage extends StatefulWidget {
  const VoucherPage({super.key, required this.titles});
  final String titles;

  @override
  State<VoucherPage> createState() => _VoucherPageState();
}

class _VoucherPageState extends State<VoucherPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Vouchercont>().resetAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: appbarNew(
        widget.titles,
        theme,
        context,
      ), //() { }
      body: context.watch<Vouchercont>().allvocher.isEmpty &&
              context.watch<Vouchercont>().vocherApicalled == false
          ? Center(
              child: CircularProgressIndicator(),
            )
          : context.watch<Vouchercont>().allvocher.isEmpty &&
                  context.watch<Vouchercont>().vocherApicalled == true
              ? Center(
                  child: Text(
                    'No voucher data found create voucher to show',
                    style: theme.textTheme.titleMedium,
                  ),
                )
              : Container(
                  width: ScreenSpace.width(context),
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SearchWidgetMember(
                        theme: theme,
                        cont: context.read<Vouchercont>().searchTxtCont,
                        filter: context.read<Vouchercont>().filterList,
                      ),
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () {
                            return context
                                .read<Vouchercont>()
                                .swipeRefreshIndiactor();
                          },
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: context
                                .watch<Vouchercont>()
                                .filtervocher
                                .length,
                            itemBuilder: (BuildContext context, int index) {
                              final voucher = context
                                  .read<Vouchercont>()
                                  .filtervocher[index];
                              return PostTilevoucher(
                                voucher, 
                                callback: () {
                                context.read<Vouchercont>().selectedvoucher =
                                    voucher;
                                context.read<Vouchercont>().mapValues(voucher);
                                Get.to(() => VoucherDetailsPage(
                                      titles: 'voucher',
                                    ));
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // context.read<Vouchercont>().resetAll();
          Get.to(() => VoucherNewPage(
                titles: 'Voucher',
              ));
        },
        child: Icon(
          Icons.add,
        ),
      ),
    );
  }
}
