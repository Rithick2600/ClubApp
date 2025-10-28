
import 'package:flutter/material.dart';


class PhotofilePageNetwork extends StatefulWidget {
  final String url;
   PhotofilePageNetwork({required this.url,Key?key })
      : super(key: key);

  @override
  State<PhotofilePageNetwork> createState() => _PhotoBrowserPageState();
}

class _PhotoBrowserPageState extends State<PhotofilePageNetwork> {
  String ?image ;

  @override
  void initState() {
    super.initState();
    image = widget.url;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return 
      Container(
        color: Colors.black,
        child: Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                maxScale: 4.0,
                child: Image.network(
                  image!,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            _closeButton(context),
            _imagesList()
          ],
        ),
     // ),
    );
  }

  Widget _closeButton(BuildContext context) {
    return Positioned(
      top: 48.0,
      right: 24.0,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).pop();
        },
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withOpacity(.4),
          ),
          child: const Icon(
            Icons.close,
            size: 30.0,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _imagesList() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 140.0,
        padding: const EdgeInsets.all(16.0),
        color: Colors.black.withOpacity(0.4),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: 0,
          itemBuilder: (context, index) {
            return AspectRatio(
              aspectRatio: 1.0,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    image = widget.url[index];
                  });
                },
                child: Image.network(
                  widget.url[index],
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(width: 16.0);
          },
        ),
      ),
    );
  }
}
