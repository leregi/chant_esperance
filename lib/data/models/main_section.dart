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

  int get colorValue {
    try {
      return int.parse(bannerColor.replaceFirst('0x', ''), radix: 16);
    } catch (_) {
      return 0xFFFFFFFF;
    }
  }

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
    return MainSection(
      sectionId: json["sectionId"],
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
