import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/DonationsController.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/NewAppBar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class DonationsPage extends StatefulWidget {
  const DonationsPage({super.key});

  @override
  State<DonationsPage> createState() => _DonationsPageState();
}

class _DonationsPageState extends State<DonationsPage>
    with WidgetsBindingObserver {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DonationController>().init();
    });
  }

  //   @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   log("data: comes");
  // }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if(state == AppLifecycleState.resumed)
//  /// when user opens app again you can launch url if not already launched.
//        log("data: comes: didChangeAppLifecycleState");
//   }

//   @override
//   void didUpdateWidget(covariant DonationsPage oldWidget) {
//     // TODO: implement didUpdateWidget
//     super.didUpdateWidget(oldWidget);
//     log("data: comes");
//   }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          "Dashboard",
          theme,
          context,
        ),
        body: SafeArea(
            child: Container(
                width: ScreenSpace.width(context),
                height: ScreenSpace.bodyheight(context),
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  key: context.read<DonationController>().formkeyDialog,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller: context
                                .read<DonationController>()
                                .mycontroller[0],

                            keyboardType:
                                defaultTargetPlatform == TargetPlatform.iOS
                                    ? TextInputType.numberWithOptions(
                                        decimal: true, signed: true)
                                    : TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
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
                        SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextFormField(
                            controller: context
                                .read<DonationController>()
                                .mycontroller[2],
                            maxLines: 4,  
                            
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
                              labelText: 'Remarks',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              alignLabelWithHint: true,
                            ),
                          ),
                        ),
                        SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
                        CustomBtn(
                          label: 'Donate',
                          onTap: () {
                            context.read<DonationController>().postDonations();
                          },
                          //  onPressed,
                          isclicked:
                              context.watch<DonationController>().isclicked,
                        )
                      ],
                    ),
                  ),
                ))));
  }
}

// DonationsWidget(
//         theme: theme, 
//         formKey: context.read<DonationController>().formkeyDialog, 
//         mycontroller:context.read<DonationController>().mycontroller,
//         onPressed: context.read<DonationController>().postDonations,
//         btnLoading:context.watch<DonationController>().isclicked,
//         isAlertDialog: false,
//         ),
//         ),