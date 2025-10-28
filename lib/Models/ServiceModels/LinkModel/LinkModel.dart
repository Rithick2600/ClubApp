// To parse this JSON data, do
//
//     final linkModel = linkModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

List<LinkModel> linkModelFromJson(String str) => List<LinkModel>.from(json.decode(str).map((x) => LinkModel.fromJson(x)));

String linkModelToJsonList(List<LinkModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

Map<String,dynamic> linkModelToJson(LinkModel data) => data.toJson();
class LinkModel {
    int id;
    String inviteContent;
    String formLink;
    String socialMediaContent;


    LinkModel({
        required this.id,
        required this.inviteContent,
        required this.formLink,
        required this.socialMediaContent
    });

    factory LinkModel.fromJson(Map<String, dynamic> json) => LinkModel(
        id: json["id"],
        inviteContent: json["inviteContent"],
        formLink: json["formLink"],
        socialMediaContent:json['socialMediaContent']
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "inviteContent": inviteContent.isEmpty?null: inviteContent,
        "formLink": formLink.isEmpty?null: formLink,
        "socialMediaContent":socialMediaContent.isEmpty?null:socialMediaContent
    };
}
