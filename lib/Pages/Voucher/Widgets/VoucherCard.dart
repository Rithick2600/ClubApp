// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_interpolation_to_compose_strings

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/VoucherController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Models/ServiceModels/GetVoucherData.dart';


class PostTilevoucher extends StatelessWidget {
  final VoucherGet voucher;
  final void Function() callback;

  const PostTilevoucher (this.voucher, {required this.callback, Key? key, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.titleSmall;
    
    return GestureDetector(
      onTap: callback,
      child: Container(
        margin: const EdgeInsets.all(5.0),
         padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
          vertical: 5.0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          color: theme.cardColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    bottomLeft: Radius.circular(20.0),
                  ),
                  child: Image.asset(
                    "assets/VOUCHER.png",
                    fit: BoxFit.cover,
                    width: ScreenSpace.width(context)*0.18,
                    height: ScreenSpace.bodyheight(context)*0.08,
                  ),
                ),
              ],
            ),
           SizedBox(width: ScreenSpace.width(context)*0.02),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: ScreenSpace.width(context)*0.42,
                        child: Text(
                        "VoucherNo: "+ voucher.docNo .toString(),
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        alignment: Alignment.centerRight,
                        width: ScreenSpace.width(context)*0.22,
                      // color: Colors.red,
                        child: Text(
                         context.read<Vouchercont>().config.
                       alignDateT(voucher.docDate.toString()),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ],
                  ),
                 const SizedBox(height: 8.0),
                 Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: ScreenSpace.width(context)*0.45,
                     //   color: Colors.red,
                        child: Text(
                       "Invoide No: "+ voucher.refNo .toString(),
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // Container(
                      //   width: ScreenSpace.width(context)*0.2,
                      //  // color: Colors.red,
                      //   child: Text(
                      //    context.read<Vouchercont>().config.
                      //  alignDateT( voucher.refDate .toString()),
                      //     style: titleSmallTextStyle,
                      //     maxLines: 2,
                      //     overflow: TextOverflow.ellipsis,
                      //   ),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                          voucher.forProject .toString(),
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
