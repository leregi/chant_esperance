// To parse this JSON data, do
//
//     final mainSection = mainSectionFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

MainSection mainSectionFromJson(String str) =>
    MainSection.fromJson(json.decode(str));

String mainSectionToJson(MainSection data) => json.encode(data.toJson());

class MainSection {
  MainSection({
    required this.sectionId,
    required this.sectionTitle,
    required this.bannerColor,
    required this.createdAt,
  });

  int sectionId;
  String sectionTitle;
  String bannerColor;
  String createdAt;

  MainSection copyWith({
    int? sectionId,
    String? sectionTitle,
    String? bannerColor,
    String? createdAt,
  }) =>
      MainSection(
        sectionId: sectionId ?? this.sectionId,
        sectionTitle: sectionTitle ?? this.sectionTitle,
        bannerColor: bannerColor ?? this.bannerColor,
        createdAt: createdAt ?? this.createdAt,
      );

  factory MainSection.fromJson(Map<String, dynamic> json) => MainSection(
        sectionId: json["sectionId"],
        sectionTitle: json["sectionTitle"],
        bannerColor: json["bannerColor"],
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "sectionId": sectionId,
        "sectionTitle": sectionTitle,
        "bannerColor": bannerColor,
        "createdAt": createdAt,
      };
}
