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
    this.sectionTitle = '',
    this.bannerColor = '0xFFFFFFFF',
  });

  int subSectionId;
  int number;
  String title;
  String text;
  int sectionId;
  int isFavorite;
  String sectionTitle;
  String bannerColor;

  /// Extracts the first real sentence from the hymn text.
  /// Skips empty lines, standalone numbers, and verse markers like "1.", "1. "
  String get displayTitle {
    return _extractFirstSentence(text, title);
  }

  static String _extractFirstSentence(String text, String fallbackTitle) {
    final lines = text.split('\n');
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      // Skip lines that are just a number (verse number on its own line)
      if (RegExp(r'^\d+\.?\s*$').hasMatch(trimmed)) continue;
      // Strip leading verse number like "1. " or "1 "
      final cleaned = trimmed.replaceFirst(RegExp(r'^\d+\.\s*'), '');
      if (cleaned.isEmpty) continue;
      // Remove trailing comma or period for cleaner display
      return cleaned.replaceFirst(RegExp(r'[,;]\s*$'), '');
    }
    // Fallback: clean the title field the same way
    final cleaned = fallbackTitle.replaceFirst(RegExp(r'^\d+\.\s*'), '');
    return cleaned.isNotEmpty ? cleaned : fallbackTitle;
  }

  int get colorValue {
    try {
      return int.parse(bannerColor.replaceFirst('0x', ''), radix: 16);
    } catch (_) {
      return 0xFFFFFFFF;
    }
  }

  SubSection copyWith({
    int? subSectionId,
    int? sectionId,
    int? number,
    String? title,
    String? text,
    int? isFavorite,
    String? sectionTitle,
    String? bannerColor,
  }) =>
      SubSection(
        subSectionId: subSectionId ?? this.subSectionId,
        number: number ?? this.number,
        title: title ?? this.title,
        text: text ?? this.text,
        sectionId: sectionId ?? this.sectionId,
        isFavorite: isFavorite ?? this.isFavorite,
        sectionTitle: sectionTitle ?? this.sectionTitle,
        bannerColor: bannerColor ?? this.bannerColor,
      );

  factory SubSection.fromJson(Map<String, dynamic> json) => SubSection(
        subSectionId: _toInt(json["subSectionId"]),
        number: _toInt(json["number"]),
        title: json["title"].toString(),
        text: json["text"]?.toString() ?? '',
        sectionId: _toInt(json["sectionId"]),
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
        "sectionId": sectionId,
        "is_favorite": isFavorite,
        "sectionTitle": sectionTitle,
        "bannerColor": bannerColor,
      };
}
