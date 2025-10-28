import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/SubscriptionCon.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginSubscription extends StatelessWidget {
  const LoginSubscription({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context),
      padding:
          EdgeInsets.symmetric(horizontal: ScreenSpace.width(context) * 0.02),
      child: Form(
        key: context.read<SubscriptionCon>().loginSubsFormKey,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                controller: context.read<SubscriptionCon>().amtLoginSubs,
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
            SizedBox(height: 10),
            CustomBtn(
              isclicked:context.watch<SubscriptionCon>().isclicked,
              label: 'Save', onTap: (){
                 context.read<SubscriptionCon>().validateLoginSubs();
            })
            // Container(
            //   width: ScreenSpace.width(context),
            //   height: ScreenSpace.bodyheight(context) * 0.06,
            //   child: ElevatedButton(
            //     onPressed: () {
            //       context.read<SubscriptionCon>().validateLoginSubs();
            //     },
            //     child: Text(
            //       'Save',
            //       style: theme.textTheme.bodySmall?.copyWith(
            //           color: Colors.white, fontWeight: FontWeight.bold),
            //     ),
            //     style: ElevatedButton.styleFrom(
            //         shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(10),
            //     )),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
