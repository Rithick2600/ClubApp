import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constant/ScreenSpace.dart';
import '../../../Constant/padings.dart';
import '../../../Controllers/DesignationController.dart';
import '../../../Widgets/CustomBtn.dart';
import '../../../Widgets/NewAppBar.dart';

class NewMeetingsPage extends StatefulWidget {
  const NewMeetingsPage({super.key, required this.title});
  final String title;

  @override
  State<NewMeetingsPage> createState() => _NewMeetingsPageState();
}

class _NewMeetingsPageState extends State<NewMeetingsPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    });
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
       appBar: appbarNew(widget.title,theme, context,),
      body: Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        padding: Paddings.padding2(context),
        child: Form(
          key: context.read<DesignationController>().formkeyMeeting,
          child: Column(
            children: [
              Column(
                children: [
                   Container(
                  padding: EdgeInsets.all(10),
                  child: TextFormField(
                   controller: context.read<DesignationController>().meetingName,
                    readOnly: false,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        labelText: 'Meeting name',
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
                ],
              ),
                CustomBtn(
              label: 'Add Meeting',
              onTap: () {
             context.read<DesignationController>().validateMeeting();
              },
              isclicked:false,
            ),
            ],
          ),
        ),
    ));
  }
}