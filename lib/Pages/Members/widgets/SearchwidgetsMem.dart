// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class SearchWidgetMember extends StatelessWidget {
   SearchWidgetMember({
    super.key,
    required this.theme,
    required this.cont,
    required this.filter,
    this.widget
  });

  final ThemeData theme;
  TextEditingController cont;
  void Function(String)?  filter;

  
Widget? widget;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: cont,
      onChanged: (v){
        filter!(v);
      },
                 keyboardType: TextInputType.multiline,
                 decoration: InputDecoration(
           focusedBorder: const UnderlineInputBorder(),
           enabledBorder: const UnderlineInputBorder(),
           border: const UnderlineInputBorder(),
           labelText:'Search',
           labelStyle:theme.textTheme.bodyMedium,
           suffixIcon: widget
         ),
               );
  }
}