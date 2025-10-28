import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';

class DonationsWidget extends StatelessWidget {
   DonationsWidget(
      {super.key,
      required this.theme,
      required this.formKey,
      required this.mycontroller,
      required this.onPressed,
      this.isAlertDialog,
      this.btnLoading
      });

  final ThemeData theme;
  // final AmountDialog widget;
  final GlobalKey<FormState> formKey;
  final List<TextEditingController> mycontroller;
  VoidCallback onPressed;
  // void Function() onPressed;
  final bool? isAlertDialog;
  final bool ?btnLoading;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      //context.read<FunRsPCont>().formkeyDialog,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: mycontroller[0],
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  border: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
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
          //  Container(
          //             padding: EdgeInsets.all(10),
          //             child: TextFormField(
          //            controller: context.read<FunRsPCont>().mycontroller[1],
          //              decoration: InputDecoration(
          //                focusedBorder: UnderlineInputBorder(
          //                  borderSide: BorderSide(color: theme.primaryColor)
          //                ),
          //                enabledBorder: UnderlineInputBorder(
          //                  borderSide: BorderSide(color: theme.primaryColor)
          //                ),
          //                border: UnderlineInputBorder(
          //                  borderSide: BorderSide(color: theme.primaryColor)
          //                ),
          //                labelText:'Reference No',
          //                labelStyle:theme.textTheme.bodyMedium?.
          //                copyWith(
          //                 color: theme.primaryColor
          //                )
          //              ),
          //         //       validator: (value) {
          //         //         if(value!.isEmpty){
          //         // return "*Required";
          //         //         }
          //         //         return null;
          //         //       },
          //             ),
          //           ),
          //            SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: mycontroller[2],
              maxLines: 4,
              decoration: InputDecoration(
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: theme.primaryColor)),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: theme.primaryColor)),
                border: UnderlineInputBorder(
                    borderSide: BorderSide(color: theme.primaryColor)),
                labelText: 'Remarks',
                labelStyle: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.primaryColor),
                alignLabelWithHint: true,
              ),
              //       validator: (value) {
              //         if(value!.isEmpty){
              // return "*Required";
              //         }
              //         return null;
              //       },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
          isAlertDialog == null || isAlertDialog == true
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: ScreenSpace.width(context) * 0.35,
                      child: ElevatedButton(
                          onPressed: (){
                            onPressed;
                          },
                          //onPressed,
                          //  () {
                          //   context.read<FunRsPCont>().postAmount(widget.id);
                          // },
                          child: Text(
                            'Donate',
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: Colors.white),
                          )),
                    ),
                    Container(
                      width: ScreenSpace.width(context) * 0.35,
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Cancel',
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: Colors.white),
                          )),
                    ),
                  ],
                )
              : CustomBtn(
                  label: 'Donate',
                  onTap:(){
                    onPressed;
                  },
                 //  onPressed,
                  isclicked: btnLoading,
                )
        ],
      ),
    );
  }
}
