// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations, avoid_unnecessary_containers, sized_box_for_whitespace

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Controllers/ReceiptController.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';

class DropdownPageSlct extends StatefulWidget {
  const DropdownPageSlct({Key? key, required this.dropdownSelect}) : super(key: key);
  final int dropdownSelect;
  @override
  State<DropdownPageSlct> createState() => DropdownPageSlctState();
}

class DropdownPageSlctState extends State<DropdownPageSlct> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.all(10),
      contentPadding: EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: context.watch<ReceiptCon>().dataSelect.isEmpty?
      Container(
             width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context) * 0.4,
        child: Center(child: CircularProgressIndicator(),))
      : loadingDialog(context),
    );
  }

  Container loadingDialog(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context) * 0.4,
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
             SearchWidgetMember(theme: theme, cont:  context.read<ReceiptCon>().searchTxtCont, 
            filter: 
            context.read<ReceiptCon>().filterList),
            Expanded(child: ListView.builder(
              itemCount:context.watch<ReceiptCon>().filterdataSelect.length,
              //widget.data.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: (){
                          context.read<ReceiptCon>().projectSelect(context.read<ReceiptCon>().filterdataSelect[index]);
                          Navigator.pop(context);
                          },
                  child: Card(
                    child: Container(
                      width: ScreenSpace.width(context),
                      margin: EdgeInsets.all(10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            child: Container(
                               padding: EdgeInsets.all(10),
                              child: Text(
                                context.read<ReceiptCon>().filterdataSelect[index].name
                                //widget.data[index].name,
                                )),
                          ),
                          Text(''),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),)
          ],
        ));
  }

}
 
 class DataSelect {
  String name;
  String value;

  DataSelect({
    required this.name,
    required this.value
  });
 }