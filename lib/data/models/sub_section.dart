// To parse this JSON data, do
//
//     final subSection = subSectionFromJson(jsonString);

// ignore_for_file: non_constant_identifier_names

import 'package:meta/meta.dart';
import 'dart:convert';

List<SubSection> subSectionFromJson(String str) =>
    List<SubSection>.from(json.decode(str).map((x) => SubSection.fromJson(x)));

String subSectionToJson(List<SubSection> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SubSection {
  SubSection(
      {required this.subSectionId,
      required this.number,
      required this.title,
      required this.text,
      required this.sectionId,
      required this.isFavorite});

  int subSectionId;
  String number;
  String title;
  String text;
  int sectionId;
  int isFavorite;

  SubSection copyWith(
          {int? subSectionId,
          String? number,
          String? title,
          String? text,
          int? sectionId,
          int? isFavorite}) =>
      SubSection(
        subSectionId: subSectionId ?? this.subSectionId,
        number: number ?? this.number,
        title: title ?? this.title,
        text: text ?? this.text,
        sectionId: sectionId ?? this.sectionId,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  factory SubSection.fromJson(Map<String, dynamic> json) => SubSection(
        subSectionId: json["subSectionId"],
        number: json["number"],
        title: json["title"],
        text: json["text"],
        sectionId: json["sectionId"],
        isFavorite: json["isFavorite"],
      );

  Map<String, dynamic> toJson() => {
        "sub_section_id": subSectionId,
        "number": number,
        "title": title,
        "text": text,
        "section_id": sectionId,
        "is_favorite": isFavorite,
      };
}
