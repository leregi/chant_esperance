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
    required this.number,
    required this.bannerColor,
    this.createdAt,
  });

  int sectionId;
  String sectionTitle;
  int number;
  String bannerColor;
  String? createdAt;

  MainSection copyWith({
    int? sectionId,
    String? sectionTitle,
    int? number,
    String? bannerColor,
    String? createdAt,
  }) =>
      MainSection(
        sectionId: sectionId ?? this.sectionId,
        sectionTitle: sectionTitle ?? this.sectionTitle,
        number: number ?? this.number,
        bannerColor: bannerColor ?? this.bannerColor,
        createdAt: createdAt ?? this.createdAt,
      );

  factory MainSection.fromJson(Map<String, dynamic> json) {
    print("type: ${json["sectionId"].runtimeType}");
    return MainSection(
      sectionId: json["sectionId"].runtimeType == int
          ? json["sectionId"]
          : int.parse(json["sectionId"].toString()),
      sectionTitle: json["sectionTitle"],
      number: json["number"],
      bannerColor: json["bannerColor"],
      createdAt: json["createdAt"],
    );
  }

  Map<String, dynamic> toJson() => {
        "sectionId": sectionId,
        "sectionTitle": sectionTitle,
        "number": number,
        "bannerColor": bannerColor,
        "createdAt": createdAt,
      };
}
