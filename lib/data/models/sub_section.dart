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
      required this.sectionId,
      required this.sectionTitle,
      required this.number,
      required this.title,
      required this.text,
      required this.isFavorite});

  int subSectionId;
  int sectionId;
  String sectionTitle;
  String number;
  String title;
  String text;
  int isFavorite;

  SubSection copyWith(
          {int? subSectionId,
          int? sectionId,
          String? sectionTitle,
          String? number,
          String? title,
          String? text,
          int? isFavorite}) =>
      SubSection(
        subSectionId: subSectionId ?? this.subSectionId,
        sectionId: sectionId ?? this.sectionId,
        sectionTitle: sectionTitle ?? this.sectionTitle,
        number: number ?? this.number,
        title: title ?? this.title,
        text: text ?? this.text,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  factory SubSection.fromJson(Map<String, dynamic> json) => SubSection(
        subSectionId: json["subSectionId"],
        sectionId: json["sectionId"],
        sectionTitle: json["sectionTitle"],
        number: json["number"],
        title: json["title"],
        text: json["text"],
        isFavorite: json["isFavorite"],
      );

  Map<String, dynamic> toJson() => {
        "sub_section_id": subSectionId,
        "section_id": sectionId,
        "sectionTitle": sectionTitle,
        "number": number,
        "title": title,
        "text": text,
        "is_favorite": isFavorite,
      };
}
