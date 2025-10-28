// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
   SearchWidget({
    super.key,
    required this.theme,
    required this.cont,
    required this.filter
  });

  final ThemeData theme;
  TextEditingController cont;
  VoidCallback filter;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: cont,
      onTap: filter,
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