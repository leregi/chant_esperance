import 'dart:convert';

List<FavoriteSong> favoriteSongFromJson(String str) => List<FavoriteSong>.from(
    json.decode(str).map((x) => FavoriteSong.fromJson(x)));

String favoriteSongToJson(List<FavoriteSong> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FavoriteSong {
  FavoriteSong({
    required this.subSectionId,
    required this.number,
    required this.title,
    required this.text,
    required this.isFavorite,
    required this.sectionTitle,
    this.bannerColor = '0xFFFFFFFF',
  });

  int subSectionId;
  int number;
  String title;
  String text;
  int isFavorite;
  String sectionTitle;
  String bannerColor;

  /// Extracts the first real sentence from the hymn text.
  String get displayTitle {
    final lines = text.split('\n');
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      if (RegExp(r'^\d+\.?\s*$').hasMatch(trimmed)) continue;
      final cleaned = trimmed.replaceFirst(RegExp(r'^\d+\.\s*'), '');
      if (cleaned.isEmpty) continue;
      return cleaned.replaceFirst(RegExp(r'[,;]\s*$'), '');
    }
    final cleaned = title.replaceFirst(RegExp(r'^\d+\.\s*'), '');
    return cleaned.isNotEmpty ? cleaned : title;
  }

  int get colorValue {
    try {
      return int.parse(bannerColor.replaceFirst('0x', ''), radix: 16);
    } catch (_) {
      return 0xFFFFFFFF;
    }
  }

  FavoriteSong copyWith({
    int? subSectionId,
    int? number,
    String? title,
    String? text,
    int? isFavorite,
    String? sectionTitle,
    String? bannerColor,
  }) =>
      FavoriteSong(
        subSectionId: subSectionId ?? this.subSectionId,
        number: number ?? this.number,
        title: title ?? this.title,
        text: text ?? this.text,
        isFavorite: isFavorite ?? this.isFavorite,
        sectionTitle: sectionTitle ?? this.sectionTitle,
        bannerColor: bannerColor ?? this.bannerColor,
      );

  factory FavoriteSong.fromJson(Map<String, dynamic> json) => FavoriteSong(
        subSectionId: _toInt(json["subSectionId"]),
        number: _toInt(json["number"]),
        title: json["title"]?.toString() ?? '',
        text: json["text"]?.toString() ?? '',
        isFavorite: _toInt(json["is_favorite"]),
        sectionTitle: json["sectionTitle"]?.toString() ?? '',
        bannerColor: json["bannerColor"]?.toString() ?? '0xFFFFFFFF',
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
        "is_favorite": isFavorite,
        "sectionTitle": sectionTitle,
        "bannerColor": bannerColor,
      };
}
