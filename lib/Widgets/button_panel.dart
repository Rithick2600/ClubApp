import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';

//Creates a button inside a card with rounded top corners.
class ButtonPanel extends StatelessWidget {
  final String caption;
  final void Function() callback;
  final double width;
  const ButtonPanel({
    required this.caption,
    required this.callback,
    required this.width,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: ScreenSpace.width(context),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(.4),
          ),
        ],
        color: theme.cardColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: ElevatedButton(
        onPressed: callback,
        style: theme.elevatedButtonTheme.style,
        child: Text(caption),
      ),
    );
  }
}
