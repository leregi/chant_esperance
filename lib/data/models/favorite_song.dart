import 'dart:convert';

List<FavoriteSong> favoriteSongFromJson(String str) => List<FavoriteSong>.from(
    json.decode(str).map((x) => FavoriteSong.fromJson(x)));

String favoriteSongToJson(List<FavoriteSong> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FavoriteSong {
  FavoriteSong({
    required this.subSectionId,
    required this.title,
    required this.text,
    required this.isFavorite,
    required this.sectionTitle,
  });

  int subSectionId;
  String title;
  String text;
  int isFavorite;
  String sectionTitle;

  FavoriteSong copyWith({
    int? subSectionId,
    String? title,
    String? text,
    int? isFavorite,
    String? sectionTitle,
  }) =>
      FavoriteSong(
        subSectionId: subSectionId ?? this.subSectionId,
        title: title ?? this.title,
        text: text ?? this.text,
        isFavorite: isFavorite ?? this.isFavorite,
        sectionTitle: sectionTitle ?? this.sectionTitle,
      );

  factory FavoriteSong.fromJson(Map<String, dynamic> json) => FavoriteSong(
        subSectionId: _toInt(json["subSectionId"]),
        title: json["title"]?.toString() ?? '',
        text: json["text"]?.toString() ?? '',
        isFavorite: _toInt(json["is_favorite"]),
        sectionTitle: json["sectionTitle"]?.toString() ?? '',
      );

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  Map<String, dynamic> toJson() => {
        "subSectionId": subSectionId,
        "title": title,
        "text": text,
        "is_favorite": isFavorite,
        "sectionTitle": sectionTitle,
      };
}
