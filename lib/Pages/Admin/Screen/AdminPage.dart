// ignore_for_file: prefer_const_constructors, unnecessary_new, prefer_const_literals_to_create_immutables
import 'dart:io';

import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Pages/Projects/Widgets/chic_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/CreationController/PendingAproval.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../MobileApp Link/Screen/MobileAppScreen.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({Key? key, required this.titles}) : super(key: key);
  final String titles;
  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      print('Designation Id:' + UserDetails.designationId.toString());
      context.read<PendingAprovalCon>().init();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<bool> onbackpress() {
    // Get.offAllNamed(RoutesName.dashboard);
    print("stop back press: ");
    return Future.value(true);
  }

  Future<bool> _onWillPop() async {
    // This dialog will exit your app on saying yes
    return (await showDialog(
          context: context,
          builder: (context) => new AlertDialog(
            title: new Text('Are you sure?'),
            content: new Text('Do you want to exit an App'),
            actions: <Widget>[
              // new FlatButton(
              //   onPressed: () => Navigator.of(context).pop(false),
              //   child: new Text('No'),
              // ),
              // new FlatButton(
              //   onPressed: () => Navigator.of(context).pop(true),
              //   child: new Text('Yes'),
              // ),
            ],
          ),
        )) ??
        false;
  }

  Widget? child;
  bool? onWillPop;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return

        //  WillPopScope(
        //   onWillPop:onbackpress ,
        // child:
        Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: appbarNew(
        widget.titles,
        theme,
        context,
      ),
      body: ListViewBook(),
    );
  }
}

class ListViewBook extends StatelessWidget {
  const ListViewBook({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return UserDetails.designationId == 16
        ? ListView(
            padding: const EdgeInsets.all(24.0),
            children: [
              const SizedBox(height: 24.0),
              
              ChicButton(
                icon: Icons.folder_shared_rounded,
                caption: "New Member Application Form",
                callback: () {
                  Get.to(() => LinkshareScreenState(
                        titles: 'New Member Application Form',
                      ));
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.lock,
                caption: "Pending Approval",
                callback: () {
                  Get.toNamed(RoutesName.pendingApproval);
                },
                count: context.watch<PendingAprovalCon>().allMembers.length > 1
                    ? context.watch<PendingAprovalCon>().allMembers.length
                    : null,
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Platform.isAndroid ? Icons.android : Icons.apple,
                caption: "Mobile App Link",
                callback: () {
                  Get.to(() => LinkshareScreenState(
                        titles: 'Mobile App Link',
                      ));
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.note_alt_outlined,
                caption: "Voucher",
                callback: () {
                  Get.toNamed(RoutesName.voucher);
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.receipt_long,
                caption: "Receipt",
                callback: () {
                  Get.toNamed(RoutesName.receipt);
                },
              ),

              
            ],
          )
        : ListView(
            padding: const EdgeInsets.all(24.0),
            children: [
              const SizedBox(height: 24.0),
              ChicButton(
                icon: Icons.menu_book_outlined,
                caption: 'New Book',
                callback: () {
                  Get.toNamed(RoutesName.bookcreation);
                },
              ),

              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.assignment_add,
                caption: "New Completed Project",
                callback: () {
                  Get.toNamed(RoutesName.projectcreation);
                },
              ),

              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.format_list_bulleted_rounded,
                caption: "New Fundraising Project",
                callback: () {
                  Get.toNamed(RoutesName.fundRaisingcreation);
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                  icon: Icons.mark_email_unread_outlined,
                  caption: "New Meeting",
                  callback: () {
                    Get.toNamed(RoutesName.meetingcreation);
                  }),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.event,
                caption: 'New Upcoming Event',
                callback: () {
                  Get.toNamed(RoutesName.eventcreation);
                },
              ),

              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.folder_shared_rounded,
                caption: "New Member Application Form",
                callback: () {
                  Get.to(() => LinkshareScreenState(
                        titles: 'New Member Application Form',
                      ));
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.lock,
                caption: "Pending Approval",
                callback: () {
                  Get.toNamed(RoutesName.pendingApproval);
                },
                count: context.watch<PendingAprovalCon>().allMembers.length > 1
                    ? context.watch<PendingAprovalCon>().allMembers.length
                    : null,
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Platform.isAndroid ? Icons.android : Icons.apple,
                caption: "Mobile App Link",
                callback: () {
                  Get.to(() => LinkshareScreenState(
                        titles: 'Mobile App Link',
                      ));
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.note_alt_outlined,
                caption: "Voucher",
                callback: () {
                  Get.toNamed(RoutesName.voucher);
                },
              ),
              const SizedBox(height: 16.0),
              ChicButton(
                icon: Icons.receipt_long,
                caption: "Receipt",
                callback: () {
                  Get.toNamed(RoutesName.receipt);
                },
              ),

              // const SizedBox(height: 16.0),
              // ChicButton(
              //   icon: Icons.receipt_rounded,
              //   caption: "Reports",
              //   callback: () {
              //     // Get.toNamed(RoutesName.re);
              //   },
              // ),
              UserDetails.designationId == 6
                  ? Column(
                      children: [
                        const SizedBox(height: 16.0),
                        ChicButton(
                          icon: Icons.menu_book_outlined,
                          caption: 'New Rules',
                          callback: () {
                            Get.toNamed(RoutesName.rulescreation);
                          },
                        ),
                        const SizedBox(height: 16.0),
                        ChicButton(
                          icon: Icons.folder_shared_rounded,
                          caption: "Social Media",
                          callback: () {
                            Get.to(() => LinkshareScreenState(
                                  titles: 'Social Media',
                                ));
                          },
                        ),
                        const SizedBox(height: 16.0),
                        ChicButton(
                          icon: Icons.settings,
                          caption: "Subscription Set up",
                          callback: () {
                            Get.toNamed(RoutesName.paymentPage);
                          },
                        ),
                        const SizedBox(height: 16.0),
                        ChicButton(
                          icon: Icons.wifi_protected_setup_outlined,
                          caption: "Member Designation Mapping",
                          callback: () {
                            Get.toNamed(RoutesName.memberEditPage);
                          },
                        ),

                        const SizedBox(height: 16.0),
                        ChicButton(
                          icon: Icons.dashboard_customize_rounded,
                          caption: "New Designation",
                          callback: () {
                            Get.toNamed(RoutesName.designationSetup);
                          },
                        ),
                        // const SizedBox(height: 16.0),
                        // ChicButton(
                        //   icon: Icons.message_outlined,
                        //   caption: "Meeting setup",
                        //   callback: () {
                        //     Get.toNamed(RoutesName.meetingtypeSetup);
                        //   },
                        // ),
                        const SizedBox(height: 16.0),
                        ChicButton(
                          icon: Icons.padding_outlined,
                          caption: "Pan Set up",
                          callback: () {
                            Get.toNamed(RoutesName.panSetup);
                          },
                        ),
                      ],
                    )
                  : const SizedBox(height: 16.0),
            ],
          );
  }
}
