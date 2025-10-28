// ignore_for_file: unused_local_variable, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import '../../../../Models/ServiceModels/GetAllMembersM.dart';

class AprovalContPage extends StatelessWidget {
  final GetAllMembers contact;
  final void Function() callback;

  const AprovalContPage(this.contact, {required this.callback, Key? key, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.headlineSmall;
    final bodyMediumTextStyle = theme.textTheme.titleMedium;
    
    return GestureDetector(
      onTap: callback,
      child: Container(
        margin: const EdgeInsets.all(5.0),
        padding: EdgeInsets.symmetric(
          vertical: ScreenSpace.bodyheight(context)*0.01,
          horizontal: ScreenSpace.width(context)*0.03
        ),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          color: theme.cardColor,
        ),
        child: Row(
         // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                        width: ScreenSpace.width(context)*0.2,
                        height: ScreenSpace.bodyheight(context)*0.1,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red
                      ),
                      child: 
                      CircleAvatar(
                      backgroundImage: NetworkImage(
                        contact.profilePicUrl.contains('http://192.168.0.162:1995')?
                        contact.profilePicUrl
                        :'https://i.redd.it/7j0wpq5rzt391.jpg'
                        )
                      //AssetImage(contact.profilePicUrl),
                      )
                    ),
                  ],
                ),
              ],
            ),
             SizedBox(width: ScreenSpace.width(context)*0.04),
            Column(
              children: [
                 Text(
                      contact.firstName,
                      style: titleSmallTextStyle?.copyWith(
                        color: Colors.black
                      ),
                    ),
                     SizedBox(height: 
                    ScreenSpace.bodyheight(context)*0.01),
                   
                    Text(
                      contact.profession.toString(),
                      style: bodyMediumTextStyle?.copyWith(
                        color: Colors.grey
                      ),
                    ),
              ],
            ),

            // Container(
            //   child: Icon(Icons.phone,
            //   color: theme.primaryColor,
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
