import 'dart:io';


class BoookModel {
  String titiles;
  String content;
  String createdBy;
  String date;
  List<File> files;

  BoookModel({
    required this.content,
    required this.createdBy,
    required this.date,
    required this.files,
    required this.titiles
  });
}