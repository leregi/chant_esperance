import 'dart:convert';

List<SubSection> subSectionFromJson(String str) =>
    List<SubSection>.from(json.decode(str).map((x) => SubSection.fromJson(x)));

String subSectionToJson(List<SubSection> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SubSection {
  SubSection({
    required this.subSectionId,
    required this.number,
    required this.title,
    required this.text,
    required this.sectionId,
    required this.isFavorite,
  });

  int subSectionId;
  int number;
  String title;
  String text;
  int sectionId;
  int isFavorite;

  SubSection copyWith({
    int? subSectionId,
    int? sectionId,
    int? number,
    String? title,
    String? text,
    int? isFavorite,
  }) =>
      SubSection(
        subSectionId: subSectionId ?? this.subSectionId,
        number: number ?? this.number,
        title: title ?? this.title,
        text: text ?? this.text,
        sectionId: sectionId ?? this.sectionId,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  factory SubSection.fromJson(Map<String, dynamic> json) => SubSection(
        subSectionId: _toInt(json["subSectionId"]),
        number: _toInt(json["number"]),
        title: json["title"].toString(),
        text: json["text"]?.toString() ?? '',
        sectionId: _toInt(json["sectionId"]),
        isFavorite: _toInt(json["is_favorite"]),
      );

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  Map<String, dynamic> toJson() => {
        "subSectionId": subSectionId,
        "number": number,
        "title": title,
        "text": text,
        "sectionId": sectionId,
        "is_favorite": isFavorite,
      };
}
