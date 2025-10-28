// import 'package:flutter/material.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';


// class HrmlViewer extends StatefulWidget {
//    HrmlViewer({super.key, required this.url});
//   String url;
//   @override
//   State<HrmlViewer> createState() => _HrmlViewerState();
// }

// class _HrmlViewerState extends State<HrmlViewer> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     uri = '''<!DOCTYPE html>
// <html>
//   <head>
//     <title>Title of the document</title>
//   </head>
//   <body>
//     <h1>PDF Example</h1>
//     <p>Open a PDF file <a href="${widget.url}">example</a>.</p>
//   </body>
// </html>''';
//   }
//   String uri ='';
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Widget from HTML',
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Flutter Widget from HTML'),
//         ),
//         body: Center(
//           child: HtmlWidget(uri),
//         ),
//       ),
//     );
//   }
// }