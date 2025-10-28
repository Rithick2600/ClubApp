// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class SearchWidgetNEW extends StatelessWidget {
   SearchWidgetNEW({
    super.key,
    required this.theme,
    required this.cont,
    required this.filter,
    required this.onTap
  });

  final ThemeData theme;
  TextEditingController cont;
  void Function(String)?  filter;

  VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: cont,
      onChanged: (v){
        filter!(v);
      },
      onEditingComplete: (){
        onTap;
      },
      keyboardType: TextInputType.multiline,
      decoration: InputDecoration(
           focusedBorder: const UnderlineInputBorder(),
           enabledBorder: const UnderlineInputBorder(),
           border: const UnderlineInputBorder(),
           labelText:'Search',
           labelStyle:theme.textTheme.bodyMedium
         ),
               );
  }
}