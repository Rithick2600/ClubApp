
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';

//A button with two icons and a caption.
class ChicButton extends StatelessWidget {
  final IconData icon;
  final String caption;
  final void Function() callback;
  final int? count;
  const ChicButton(
      {required this.icon,
      required this.caption,
      required this.callback,
      this.count,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final secondaryTitleMedium = themeData.textTheme.titleMedium
        ?.copyWith(color: themeData.primaryColor);

    return GestureDetector(
      onTap: callback,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: themeData.cardColor,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Row(
          children: [
            Icon(icon, color: secondaryTitleMedium?.color, size: 26),
            const SizedBox(width: 20),
            Expanded(child: Text(caption, style: secondaryTitleMedium)),
       //     const SizedBox(width: 20),
        count == null?SizedBox():
                Container(
              width: ScreenSpace.width(context)*0.07,
              height: ScreenSpace.bodyheight(context)*0.05,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red
              ),
              child: Center(child: Text(count.toString(),
              style: themeData.textTheme.bodySmall?.copyWith(color: Colors.white),
              )),
            ) ,
            Icon(Icons.chevron_right,
                color: secondaryTitleMedium?.color, size: 30),
            
          ],
        ),
      ),
    );
  }
}
