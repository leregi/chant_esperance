// To parse this JSON data, do
//
//     final subSection = subSectionFromJson(jsonString);

// ignore_for_file: non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'package:meta/meta.dart';
import 'dart:convert';

List<FavoriteSong> subSectionFromJson(String str) => List<FavoriteSong>.from(
    json.decode(str).map((x) => FavoriteSong.fromJson(x)));

String subSectionToJson(List<FavoriteSong> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FavoriteSong {
  FavoriteSong(
      {required this.subSectionId,
      required this.title,
      required this.text,
      required this.sectionId,
      required this.isFavorite,
      required this.sectionTitle});

  var subSectionId;
  var number;
  String title;
  var text;
  var sectionId;
  var isFavorite;
  String sectionTitle;

  FavoriteSong copyWith(
          {var subSectionId,
          int? sectionId,
          String? title,
          String? text,
          var isFavorite,
          String? sectionTitle}) =>
      FavoriteSong(
          subSectionId: subSectionId ?? this.subSectionId,
          title: title ?? this.title,
          text: text ?? this.text,
          sectionId: sectionId ?? this.sectionId,
          isFavorite: isFavorite ?? this.isFavorite,
          sectionTitle: sectionTitle ?? this.sectionTitle);

  factory FavoriteSong.fromJson(Map<String, dynamic> json) => FavoriteSong(
        subSectionId: json["subSectionId"],
        title: json["title"].toString(),
        text: json["text"],
        sectionId: json["sectionId"],
        isFavorite: json["is_favorite"],
        sectionTitle: json["sectionTitle"],
      );

  Map<String, dynamic> toJson() => {
        "sub_section_id": subSectionId,
        "title": title,
        "text": text,
        "section_id": sectionId,
        "is_favorite": isFavorite,
        "sectionTitle": sectionTitle,
      };
}
