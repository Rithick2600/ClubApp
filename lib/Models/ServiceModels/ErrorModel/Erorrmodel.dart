// To parse this JSON data, do
//
//     final errors = errorsFromJson(jsonString);

import 'dart:convert';

Errors errorsFromJson(String str) => Errors.fromJson(json.decode(str));

String errorsToJson(Errors data) => json.encode(data.toJson());

class Errors {
    String type;
    String title;
    int status;
    String traceId;
    ErrorsClass errors;

    Errors({
        required this.type,
        required this.title,
        required this.status,
        required this.traceId,
        required this.errors,
    });

    factory Errors.fromJson(Map<String, dynamic> json) => Errors(
        type: json["type"],
        title: json["title"],
        status: json["status"],
        traceId: json["traceId"],
        errors: ErrorsClass.fromJson(json["errors"]),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "title": title,
        "status": status,
        "traceId": traceId,
        "errors": errors.toJson(),
    };
}

class ErrorsClass {
    List<String> model;
    List<String> membersMasterDob;

    ErrorsClass({
        required this.model,
        required this.membersMasterDob,
    });

    factory ErrorsClass.fromJson(Map<String, dynamic> json) => ErrorsClass(
        model: List<String>.from(json["model"].map((x) => x)),
        membersMasterDob: List<String>.from(json["\u0024.membersMaster.dob"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "model": List<dynamic>.from(model.map((x) => x)),
        "\u0024.membersMaster.dob": List<dynamic>.from(membersMasterDob.map((x) => x)),
    };
}
