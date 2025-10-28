// To parse this JSON data, do
//
//     final meetingsPostComment = meetingsPostCommentFromJson(jsonString);

import 'dart:convert';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class MeetingsPostComment {
  int? id;
  int? meetingId;
  int? memberId;
  String? comments;
  String? sentTs;
  int? replyToCommentId;
  int? stcode;
  String? msg;
  MeetingsPostComment(
      {required this.id,
      required this.meetingId,
      required this.memberId,
      required this.comments,
      required this.sentTs,
      required this.replyToCommentId,
      this.msg,
      this.stcode});

  static Future<MeetingsPostComment> getValues(
      String meth, String token, MeetingsPostComment postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return MeetingsPostComment.fromJson(jsons, res);
  }

  factory MeetingsPostComment.fromJson(
      Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return MeetingsPostComment(
          id: json["id"],
          meetingId: json["meetingId"],
          memberId: json["memberId"],
          comments: json["comments"],
          sentTs: json["sentTs"],
          replyToCommentId: json["replyToCommentId"],
          stcode: res.resCode,
          msg: null);
    } else {
      return MeetingsPostComment(
          id: null,
          meetingId: null,
          memberId: null,
          comments: null,
          sentTs: null,
          replyToCommentId: null,
          stcode: res.resCode,
          msg: res.responceBody);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "memberId": memberId,
        "comments": comments,
        "sentTs": sentTs.toString(),
        "replyToCommentId": replyToCommentId,
      };
}
