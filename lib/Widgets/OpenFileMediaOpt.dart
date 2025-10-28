  import 'dart:io';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';

sheetbottom(BuildContext context,void Function()? photos,void Function()? files) {
    final theme = Theme.of(context);
    {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Wrap(
            children: [
              SizedBox(
                  height: ScreenSpace .padingHeight(context) * 0.13,
                  width: ScreenSpace.width(context) * 0.35,
                  child: IconButton(
                    color: Colors.red,
                    onPressed:photos,
                    icon: Icon(
                      Icons.image,
                      size: 60,
                    ),
                  )),
                  Platform.isAndroid?
                  SizedBox()
                  :
              SizedBox(
                  height: ScreenSpace.padingHeight(context) * 0.13,
                  width: ScreenSpace.width(context) * 0.4,
                  child: IconButton(
                    color: theme.primaryColor,
                    onPressed:files,
                    icon: Icon(
                      Icons.file_present,
                      size: 60,
                    ),
                  ))
            ],
          );
        },
      );
    }
  }