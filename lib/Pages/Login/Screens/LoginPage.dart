// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, must_be_immutable, prefer_interpolation_to_compose_strings, avoid_print

import 'package:clubapp/Constant/LocalNotification.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Logincontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/CustomBtn.dart';
import '../../../Widgets/CustomFadeTransition.dart';
import '../../../Widgets/CustomImage.dart';
import '../../../Widgets/CustomShakeTranstition.dart';
import '../../../main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<LoginCon>().init();
      print("test3");
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: ScreenSpace.fullHeight(context),
              color: theme.primaryColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  SizedBox(
                    height: ScreenSpace.fullHeight(context) * 0.03,
                  ),
                  Container(
                    width: ScreenSpace.width(context),
                    height: ScreenSpace.fullHeight(context) * 0.35,
                    alignment: Alignment.center,
                    color: theme.primaryColor,
                    child: CustomImageWidget(
                      color: theme.primaryColor,
                      width: ScreenSpace.width(context) * 0.45,
                      height: ScreenSpace.fullHeight(context) * 0.21,
                      assest: 'assets/dhanamLogo.png',
                    ),
                  ),
                  BodyLogin(theme: theme)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BodyLogin extends StatelessWidget {
  const BodyLogin({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.fullHeight(context) * 0.62,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          color: Colors.white),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: ScreenSpace.fullHeight(context) * 0.02,
          horizontal: ScreenSpace.width(context) * 0.05,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: ScreenSpace.width(context),
                padding: const EdgeInsets.all(8.0),
                child: CustomFadeTransition(
                    child: Text(
                  "Welcome to",
                  style: theme.textTheme.headlineMedium?.copyWith(),
                  textAlign: TextAlign.center,
                )),
              ),
              //  Container(
              //   width: ScreenSpace.width(context),
              //    child: CustomFadeTransition(child: Text("",
              //    style: theme.textTheme.headlineMedium?.copyWith(
        
              //    ),textAlign: TextAlign.center,
              //    )),
              //  ),
              SizedBox(
                width: ScreenSpace.width(context),
                child: CustomFadeTransition(
                    child: Text(
                  "Inner Wheel Club",
                  style: theme.textTheme.headlineMedium?.copyWith(),
                  textAlign: TextAlign.center,
                )),
              ),
              SizedBox(
                width: ScreenSpace.width(context),
                child: CustomFadeTransition(
                    child: Text(
                  "Coimbatore",
                  style: theme.textTheme.headlineMedium?.copyWith(),
                  textAlign: TextAlign.center,
                )),
              ),
              context.watch<LoginCon>().gettimmervisible == false?
              SizedBox(
                height: ScreenSpace.fullHeight(context) * 0.04,
              ):
               
               Column(
                 children: [
                   SizedBox(
                   height: ScreenSpace.fullHeight(context) * 0.02,
                  ),
                   Container(
                    width: ScreenSpace.width(context),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 10
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.red)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
        
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Enter the OTP in the below box   ",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold
                          ),
                          textAlign: TextAlign.center,
                        ),
                         SelectableText(
                          "${context.watch<LoginCon>().otp}",
                          style: theme.textTheme.titleLarge?.copyWith(
                            decoration: TextDecoration.underline,
                            color: theme.primaryColor,
                            fontWeight: FontWeight.bold
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
              ),
                SizedBox(
                height: ScreenSpace.fullHeight(context) * 0.01,
              ),
                 ],
               ),
              Container(
                //  decoration: BoxDecoration(
                //    borderRadius: BorderRadius.circular(10),
                //    color: Colors.white,
                //    boxShadow: [
                //      BoxShadow(
                //        color: theme.primaryColor.withOpacity(0.5),
                //        blurRadius: 20,
                //        offset: Offset(0, 10),
                //      )
                //    ]
                //  ),
                child: CustomShakeTransition(
                  duration: Duration(seconds: 2),
                  child: Form(
                    key: context.read<LoginCon>().formkey,
                    child: Column(
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.all(10),
                          //  decoration: BoxDecoration(
                          //    border: Border(bottom: BorderSide(
                          //      color: Colors.grey.shade300
                          //    ))
                          //  ),
                          child: TextFormField(
                            readOnly:  context.watch<LoginCon>().gettimmervisible,
                            controller: context.read<LoginCon>().mycontroller[0],
                            //  decoration: InputDecoration(
                            //    border: InputBorder.none,
                            //    hintText: "Username",
                            //    hintStyle: TextStyle(color: Colors.grey)
                            //  ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                            ],
                            decoration: InputDecoration(
                                focusedBorder: UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(),
                                border: UnderlineInputBorder(),
                                labelText: 'Mobile no',
                                labelStyle: theme.textTheme.bodyMedium),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "*Required";
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              //  SizedBox(height:  ScreenSpace.fullHeight(context)*0.03,),
              //  Center(child: Text("Forgot Password?", style: TextStyle(color: Color.fromRGBO(196, 135, 198, 1)),)),
              SizedBox(
                height: ScreenSpace.fullHeight(context) * 0.01,
              ),
              CustomBtn(
                label: context.watch<LoginCon>().resendOTP == false
                    ? 'Send OTP'
                    : 'Resend OTP',
                onTap: () {
                 // localNotificationService.Shownoti(title: "hiii",body: "helloo");
                  context.read<LoginCon>().resendOTP == false
                      ? context.read<LoginCon>().sendOTP(context)
                      : context.read<LoginCon>().resendOtp(context);
                },
                isclicked: context.watch<LoginCon>().isclicked,
              ),
              SizedBox(
                height: ScreenSpace.fullHeight(context) * 0.03,
              ),
              OTPwidegt(theme: theme),
            ],
          ),
        ),
      ),
    );
  }
}

class OTPwidegt extends StatelessWidget {
  const OTPwidegt({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: context.watch<LoginCon>().gettimmervisible,
      child: Column(
        children: [
          TweenAnimationBuilder<Duration>(
              duration: Duration(seconds: 180),
              tween: Tween(begin: Duration(seconds: 180), end: Duration.zero),
              onEnd: () {
                context.read<LoginCon>().onTime();
              },
              builder: (BuildContext context, Duration value, Widget? child) {
                final minutes = value.inMinutes;

                final seconds = value.inSeconds % 60;

                return Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: ScreenSpace.width(context) * 0.005),
                    child: Text('$minutes:$seconds',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: ScreenSpace.width(context) * 0.055)));
              }),
          PinCodeTextField(
            focusNode: context.read<LoginCon>().focusNode,
            enablePinAutofill: true,
            enabled: context.read<LoginCon>().getboxenable,
            appContext: context,
            pastedTextStyle: TextStyle(
              color: Colors.blue.shade600, //
              fontWeight: FontWeight.bold,
            ),
            autoDisposeControllers: false,
            length: 4,
            obscureText: true,
            obscuringCharacter: '*',
            blinkWhenObscuring: true,
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(5),
              fieldHeight: ScreenSpace.padingHeight(context) * 0.07,
              fieldWidth: ScreenSpace.width(context) * 0.12,
              inactiveFillColor: Colors.white,
              inactiveColor: context.read<LoginCon>().getotpcompleted == true
                  ? theme.primaryColor
                  : Colors.grey,
              activeFillColor: Colors.white,
              activeColor: context.read<LoginCon>().getotpcompleted == true
                  ? theme.primaryColor
                  : Colors.grey,
              selectedColor: theme.primaryColor,
              selectedFillColor: theme.disabledColor,
            ),
            cursorColor: theme.primaryColor,
            animationDuration: Duration(milliseconds: 300),
            enableActiveFill: true,
            controller: context.read<LoginCon>().mycontroller[1],
            keyboardType: TextInputType.number,
            boxShadows: const [
              BoxShadow(
                offset: Offset(0, 1),
                color: Colors.black12,
                blurRadius: 10,
              )
            ],
            onCompleted: (manval) {
              context.read<LoginCon>().managerpincodecompleted(context);
            },
            // onChanged: (manvalue) {
            //   print("manvalue:" + manvalue);
            // },
            // beforeTextPaste: (text) {
            //   print(
            //       "Allowing to paste $text");
            //   return true;
            // },
          ),
          SizedBox(),
          Text(
            context.read<LoginCon>().otopErrorText,
            style: theme.textTheme.bodyMedium!.copyWith(color: Colors.red),
          )
        ],
      ),
    );
  }
}
