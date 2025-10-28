// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sized_box_for_whitespace
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/MemberEditController.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';
import '../Widgets/MembersCard.dart';


class MemberEditPage extends StatefulWidget {
  const MemberEditPage({super.key, required this.titles});
  final String titles;
  @override
  State<MemberEditPage> createState() => _MembersState();
}

class _MembersState extends State<MemberEditPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MemberEditCon>().init(); 
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
     // backgroundColor: Colors.grey[200],
      appBar: appbarNew(widget.titles, theme, context, ),//() { }
      body: 
      context.watch<MemberEditCon>().allMembers.isEmpty?
      
      Center(child: CircularProgressIndicator(),):
      Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        padding: Paddings.padding2(context),
        child: Column(
          children: [
            SearchWidgetMember(theme: theme, 
            cont: context.read<MemberEditCon>().textEditingController, filter: 
              context.read<MemberEditCon>().filterList),
     SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
        Expanded(child: ListView.builder(
          itemCount:  context.read<MemberEditCon>().filterallMembers.length,
          itemBuilder: (BuildContext context, int index) {
            final contact = context.read<MemberEditCon>().filterallMembers[index];
            return 
            
            MemberCardPage(contact,
            isActive: 0,
            callback: () { 
               context.read<MemberEditCon>().mapData(
                context.read<MemberEditCon>().filterallMembers[index]
               );
              // Get.to(BodyWidgetProfileDetails(theme: theme, titles: 'Members', 
              // urlimg: context.read<MemberEditCon>().filterallMembers[index].profilePicUrl,));
             }, indx: index,);
          },
        ),)                 
          ],
        ),
      ));
  }
}