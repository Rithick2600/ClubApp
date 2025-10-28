// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, unnecessary_string_interpolations
import 'package:clubapp/Constant/Encription.dart';
import 'package:clubapp/Controllers/SubscriptionCon.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Constant/ScreenSpace.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;
import '../../../Widgets/SubscriptionTab.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key, required this.titles});
  final String titles;
  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage>
    with TickerProviderStateMixin {
  TabController? controller;
  EncryptData encryptData = new EncryptData();
  List<Tab> myTabs = <Tab>[];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<SubscriptionCon>().resetAll(this);
      // myTabs =  context.read<SubscriptionCon>().myTabs;
    });
  }

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: context.watch<SubscriptionCon>().controll == null
            ? null
            : appbarSubs(widget.titles, theme, context,
                controller: context.read<SubscriptionCon>().controll,
                myTabs: context.read<SubscriptionCon>().myTabs),
        body: context.read<SubscriptionCon>().controll == null
            ? Center(
                child: CircularProgressIndicator(),
              )
            : TabBarView(
                controller: context.read<SubscriptionCon>().controll,
                children: context.watch<SubscriptionCon>().myTabs.isEmpty
                    ? <Widget>[]
                    : generateList(context)));
  }

  List<Widget> generateList(BuildContext context) {
    final theme = Theme.of(context);
    return List.generate(context.watch<SubscriptionCon>().myTabs.length,
        (index) {
      if (context.watch<SubscriptionCon>().myTabs[index].text == 'Club A/C') {
        return SingleChildScrollView(
          child: Column(
            children: [
              SubscriptionViewWidget(
                theme: theme,
                encryptData: encryptData,
                controller: context.read<SubscriptionCon>().controllerclub,
                txtController: context.read<SubscriptionCon>().mycontroller[0],
                txtReadOnly: context.read<SubscriptionCon>().isClubFixed,
                onTaps: null,
                tabName: 'Club A/C',
              ),
            ],
          ),
        );
      } else if (context.watch<SubscriptionCon>().myTabs[index].text ==
          'Charity A/C') {
        return SingleChildScrollView(
          child: SubscriptionViewWidget(
            theme: theme,
            encryptData: encryptData,
            controller: context.read<SubscriptionCon>().controllercharity,
            txtController: context.read<SubscriptionCon>().mycontroller[1],
            txtReadOnly: context.read<SubscriptionCon>().isCharityFixed,
            onTaps: null,
            tabName: 'Charity A/C',
          ),
        );
      } else {
        return SingleChildScrollView(
          child: SubscriptionViewWidget(
            theme: theme,
            encryptData: encryptData,
            controller: context.read<SubscriptionCon>().controllertrust,
            txtController: context.read<SubscriptionCon>().mycontroller[2],
            txtReadOnly: context.read<SubscriptionCon>().isTrustFixed,
            onTaps: () {
              context.read<SubscriptionCon>().gotoPaymentPage(2, 0);
            },
            tabName: '',
          ),
        );
      }
    });
  }
}

class SubscriptionViewWidget extends StatelessWidget {
  const SubscriptionViewWidget(
      {super.key,
      required this.theme,
      required this.encryptData,
      required this.controller,
      required this.txtController,
      required this.txtReadOnly,
      required this.onTaps,
      this.tabName});

  final ThemeData theme;
  final EncryptData encryptData;
  final fq.QuillController controller;
  final TextEditingController txtController;
  final bool txtReadOnly;
  final VoidCallback? onTaps;
  final String? tabName;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      // height: ScreenSpace.bodyheight(context),
      padding: EdgeInsets.only(
          top: ScreenSpace.bodyheight(context) * 0.02,
          bottom: ScreenSpace.bodyheight(context) * 0.02,
          left: ScreenSpace.width(context) * 0.04,
          right: ScreenSpace.width(context) * 0.04),
      //color: Colors.blue,
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // fq.QuillToolbar.basic(
          //     iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black),
          //     color: Colors.white,
          //     sectionDividerColor: Colors.red,
          //     multiRowsDisplay: false,
          //     controller: controller),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: ScreenSpace.width(context) * 0.02),
            child: Text(
              "Bank Details",
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.primaryColor),
              textAlign: TextAlign.left,
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          Container(
              width: ScreenSpace.width(context),
              height: ScreenSpace.bodyheight(context) * 0.43,
              //  margin: EdgeInsets.all(10),
              // padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  border:
                      Border(bottom: BorderSide(color: theme.primaryColor))),
              child: fq.QuillProvider(
                configurations: fq.QuillConfigurations(
                  controller: controller,
                ),
                child: fq.QuillEditor.basic(
                  configurations: fq.QuillEditorConfigurations(
                    //  controller: controller,
                    readOnly: true,
                  ),
                  // true for view only mode
                ),
              )),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
          tabName == 'Club A/C'
              ? Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: ScreenSpace.width(context) * 0.46,
                        child: TextFormField(
                          controller: txtController,
                          keyboardType: TextInputType.number,
                          readOnly: txtReadOnly,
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
                      Container(
                        alignment: Alignment.center,
                        width: ScreenSpace.width(context) * 0.4,
                        height: ScreenSpace.bodyheight(context) * 0.15,
                        //color: Colors.red,
                        padding: EdgeInsets.all(8),
                        child: Image.asset(
                          'assets/ClubAc.jpeg',
                          fit: BoxFit.cover,
                        ),
                      )
                    ],
                  ),
                )
              : tabName == 'Charity A/C'
                  ? Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: ScreenSpace.width(context) * 0.46,
                            child: TextFormField(
                              controller: txtController,
                              keyboardType: TextInputType.number,
                              readOnly: txtReadOnly,
                              decoration: InputDecoration(
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: theme.primaryColor)),
                                  enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: theme.primaryColor)),
                                  border: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: theme.primaryColor)),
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
                          Container(
                            alignment: Alignment.center,
                            width: ScreenSpace.width(context) * 0.4,
                            height: ScreenSpace.bodyheight(context) * 0.15,
                            //color: Colors.red,
                            padding: EdgeInsets.all(8),
                            child: Image.asset(
                              'assets/CharityAc.jpeg',
                              fit: BoxFit.cover,
                            ),
                          )
                        ],
                      ),
                    )
                  : Container(
                      child: TextFormField(
                        controller: txtController,
                        keyboardType: TextInputType.number,
                        readOnly: txtReadOnly,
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
          SizedBox(
            height: ScreenSpace.bodyheight(context) * 0.02,
          ),
          onTaps == null
              ? SizedBox()
              : CustomBtn(isclicked: false, label: 'Pay Now', onTap: onTaps
                  // () {
                  //  if(context.watch<SubscriptionCon>().myTabs[index].text == 'Trust A/C'){

                  //  }
                  // }
                  )
        ],
      ),
    );
  }
}

//  String amt =
//                     context.read<SubscriptionCon>().mycontroller[0].text;
//                 String mail =
//                     'https://eazypayuat.icicibank.com/EazyPG?merchantid=600453&mandatory%20fields=${encryptData.encryptAES('456789|45|$amt')}&optional%20fields=&returnurl=${encryptData.encryptAES('http://www.thirdspace.in/Wordpress/receipt')}/&Reference%20No=${encryptData.encryptAES('456789')}&submerchantid=${encryptData.encryptAES('45')}&transaction%20amount=${encryptData.encryptAES('$amt')}&paymode=${encryptData.encryptAES('9')}';

//                 // log(mail);
//                 // String mail = "https://eazypayuat.icicibank.com/EazyPG?merchantid=600453&mandatory%20fields=TA4Wket1zXwfiW12psHf3Q==&optional%20fields=&returnurl=qTpwXa1kaLezUmDVSvOvsYxWAeOIQ/TKHR96Nn3c9FtAsG1HiDrGBikaDZMES3iD&Reference%20No=qKB5mxlPfQlYGQGfVqBDyw==&submerchantid=KaQgYFMI/2KddWbxRkVk/Q==&transaction%20amount=HmhZObeWCEmhTRnGvkhVIA==&paymode=rbtLcyyR96aJdg0XVa4JwQ==";
//                 context
//                     .read<SubscriptionCon>()
//                     .config
//                     .launchInWebViewadrees(Uri.parse(mail));
