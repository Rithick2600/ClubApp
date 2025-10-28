// ignore_for_file: unused_local_variable, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Members.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Constant/UserDetails.dart';
import '../../../Models/ServiceModels/GetAllMembersM.dart';

class ContactPage extends StatefulWidget {
  final GetAllMembers contact;
  final void Function() callback;
  bool? deleteOption = false;
  ContactPage(
    this.contact, {
    required this.callback,
    Key? key,
    this.deleteOption,
  }) : super(key: key);

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.headlineSmall;
    final bodyMediumTextStyle = theme.textTheme.titleMedium;

    return GestureDetector(
      onTap: widget.callback,
      child: Container(
        // margin: const EdgeInsets.only(bottom:10.0),
        padding: EdgeInsets.symmetric(
            vertical: ScreenSpace.bodyheight(context) * 0.01,
            horizontal: ScreenSpace.width(context) * 0.01),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          //color: theme.cardColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        widget.contact.profilePicUrl.contains("https")
                            ? Container(
                                alignment: Alignment.center,
                                width: ScreenSpace.bodyheight(context) * 0.06,
                                height: ScreenSpace.bodyheight(context) * 0.06,
                                child: CircleAvatar(
                                    backgroundImage: NetworkImage(
                                        widget.contact.profilePicUrl)
                                    //AssetImage(contact.profilePicUrl),
                                    ),
                              )
                            : Container(
                                alignment: Alignment.center,
                                width: ScreenSpace.bodyheight(context) * 0.06,
                                height: ScreenSpace.bodyheight(context) * 0.06,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey[200]),
                                padding: EdgeInsets.all(10),
                                child: Center(
                                  child: Icon(
                                    Icons.account_box_rounded,
                                    color: theme.primaryColor,
                                    size:
                                        ScreenSpace.bodyheight(context) * 0.04,
                                  ),
                                )),
                      ],
                    ),
                  ],
                ),
                SizedBox(width: ScreenSpace.width(context) * 0.06),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.contact.firstName+' '+widget.contact.lastName,
                      style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                    Text(
                      widget.contact.designation.toString(),
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            UserDetails.designationId == 6
                ? Visibility(
                    visible: widget.deleteOption ?? false,
                    child: Container(
                        alignment: Alignment.centerRight,
                        width: ScreenSpace.width(context) * 0.08,
                        child: IconButton(
                            onPressed: () {
                              showWarningDialog(widget.contact.id);
                            },
                            icon: Icon(
                              Icons.delete_forever_outlined,
                              color: Colors.red,
                            ))),
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }

  void showWarningDialog(int id) async {
    Get.defaultDialog(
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
                      Get.back();
                      context
                          .read<MembersCon>()
                          .deleteDesign('DeleteMembermaster/$id');
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
}
