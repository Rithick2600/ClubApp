// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:flutter/material.dart';

class PostSummary extends StatelessWidget {
  final BuildContext context;
  final String image;
  final String title;
  final String authorName;
  final String dateGmt;

  const PostSummary(
      this.context, this.image, this.title, this.authorName, this.dateGmt,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final titleSmall = themeData.textTheme.titleSmall;
    final bodyMedium = themeData.textTheme.bodyMedium;

    return Row(
      children: [
        // ClipRRect(
        //   borderRadius: const BorderRadius.all(Radius.circular(8.0)),
        //   child: Image.asset(
        //     image,
        //     fit: BoxFit.cover,
        //     width: 90,
        //     height: 90,
        //   ),
        // ),
        // const SizedBox(width: 8.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: titleSmall, maxLines: 2),
              const SizedBox(height: 8.0),
              Text(
                "$authorName | ${dateGmt}",
                style: bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
