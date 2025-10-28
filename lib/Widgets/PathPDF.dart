// ignore_for_file: prefer_const_constructors

import 'dart:developer';

import 'package:clubapp/Widgets/Appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';

// import 'Appbar.dart';

class PDFFMPath extends StatefulWidget {
   PDFFMPath({Key? key, required this.url,
   this.appbarreq
   }) : super(key: key);

  final String url;
  final bool? appbarreq;

  @override
  State<PDFFMPath> createState() => _PDFFMPathState();
}

class _PDFFMPathState extends State<PDFFMPath> {
  @override
  void initState() {
    super.initState();
     url = '';
     url = widget.url;
     log("url changed: ${url}");
    setState(() {});
  }
  
  String url = '';
  @override
  Widget build(BuildContext context) {
    final theme =  Theme.of(context);
    return Scaffold(
      appBar: 
      widget.appbarreq == null?null:
      appbar("PDF Viewer", theme, context,),
      body: Container(
       
        child: 
        url.isEmpty?
        CircularProgressIndicator()
        :
        PDF(
          enableSwipe: true,
          swipeHorizontal: true,
        ).fromPath (
          url ),
      ),
    );
  }
}