// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_interpolation_to_compose_strings

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/ReceiptController.dart';
import 'package:clubapp/Models/ServiceModels/RecieptModel/NewMemberRecieptPost.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostTileRecieptNM extends StatelessWidget {
  final void Function() callback;
  final NewMemRecieptPost recieptNM;
  const PostTileRecieptNM ({required this.callback, 
  Key? key, required this.recieptNM}) : super(key: key);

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
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    bottomLeft: Radius.circular(20.0),
                  ),
                  child: Image.asset(
                    "assets/receipt.jpeg",
                    fit: BoxFit.cover,
                    width: ScreenSpace.width(context)*0.2,
                    height: ScreenSpace.bodyheight(context)*0.1,
                  ),
                ),
              ],
            ),
           SizedBox(width: ScreenSpace.width(context)*0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: ScreenSpace.width(context)*0.45,
                      //  color: Colors.red,
                      
                        child: Container(
                          width: ScreenSpace.width(context)*0.3,
                          child: Text(
                          "Reciept No: ${recieptNM.receiptNo}",
                            style: titleSmallTextStyle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Container(
                        width: ScreenSpace.width(context)*0.2,
                       alignment: Alignment.centerRight,
                        child: Text(
                           context.read<ReceiptCon>().config.alignDateT( "${recieptNM.donationDt}"),
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                 Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: ScreenSpace.width(context)*0.4,
                     //   color: Colors.red,
                        child: Text(
                       "Member Name: ${recieptNM.name}",
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        width: ScreenSpace.width(context)*0.26,
                       //color: Colors.red,
                       alignment: Alignment.centerRight,
                        child: Text(
                         '${recieptNM.amount!.toStringAsFixed(2)}',
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  Text('${recieptNM.mobileNo}',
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
