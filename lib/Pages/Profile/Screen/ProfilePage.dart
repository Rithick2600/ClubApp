// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, avoid_unnecessary_containers

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:flutter/material.dart';
import '../../../Models/ServiceModels/GetAllMembersM.dart';
import '../../../Widgets/NewAppBar.dart';
import '../Widgets/BodyProfile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.titles, required this.contact});
  final String titles;
  final GetAllMembers contact;
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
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
        body: Container(
          width: ScreenSpace.width(context),
          height: ScreenSpace.bodyheight(context),
          padding: Paddings.padding2(context),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.02,
                ),
                _centeredUserAvatarWithEditButton(context),
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.02,
                ),
                SizedBox(
                  width: ScreenSpace.width(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        //  color: Colors.amberAccent,
                        // width: ScreenSpace.width(context)*0.3,
                        child: Text(
                          widget.contact.firstName,
                          style: theme.textTheme.headlineSmall,
                        ),
                      ),
                      Container(
                        //  color: Colors.amberAccent,
                        // width: ScreenSpace.width(context)*0.3,
                        child: Text(
                          " ${widget.contact.middleName}",
                          style: theme.textTheme.headlineSmall,
                        ),
                      ),
                      Container(
                        // color: Colors.amberAccent,
                        // width: ScreenSpace.width(context)*0.3,
                        child: Text(
                          widget.contact.lastName,
                          style: theme.textTheme.headlineSmall,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.02,
                ),
                BodyWidgetProfile(
                  theme: theme,
                  contact: widget.contact,
                )
              ],
            ),
          ),
        ));
  }

  Row _centeredUserAvatarWithEditButton(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        // UserAvatarWithEditButton(
        //   image: widget.contact.profilePicUrl,
        //   callback: () {
        //     ScaffoldMessenger.of(context).showSnackBar(
        //       SnackBar(content: Text(widget.contact.firstName)),
        //     );
        //   },
        // ),
        Container(
            width: ScreenSpace.width(context) * 0.3,
            height: ScreenSpace.bodyheight(context) * 0.2,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    // offset:  Offset(
                    //   5.0,
                    //   5.0,
                    // ),
                    blurRadius: 10.0,
                    spreadRadius: 2.0,
                  )
                ]),
            child: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://i.redd.it/7j0wpq5rzt391.jpg')
                //AssetImage(contact.profilePicUrl),
                )),
        const Spacer(),
      ],
    );
  }
}
