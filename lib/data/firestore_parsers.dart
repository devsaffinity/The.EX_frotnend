import 'package:cloud_firestore/cloud_firestore.dart';

/// Helpers for tolerantly reading Firestore documents whose fields were
/// seeded by the admin panel. The live data mixes types (e.g. timestamps stored
/// as Firestore [Timestamp], JS ISO strings, or [DateTime]) and uses legacy
/// aliases for some fields, so every reader here is defensive.
class Parse {
  Parse._();

  /// Reads a string from [data] trying [keys] in order. Returns [fallback]
  /// (default empty string) if none are present or non-empty.
  static String str(
    Map<String, dynamic> data,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final String key in keys) {
      final dynamic v = data[key];
      if (v is String && v.trim().isNotEmpty) {
        return v;
      }
      if (v != null && v is! Map && v is! List) {
        final String s = v.toString();
        if (s.isNotEmpty) {
          return s;
        }
      }
    }
    return fallback;
  }

  static num? number(Map<String, dynamic> data, List<String> keys) {
    for (final String key in keys) {
      final dynamic v = data[key];
      if (v is num) {
        return v;
      }
      if (v is String) {
        final num? parsed = num.tryParse(v);
        if (parsed != null) {
          return parsed;
        }
      }
    }
    return null;
  }

  static int intOr(Map<String, dynamic> data, List<String> keys, int fallback) {
    return number(data, keys)?.toInt() ?? fallback;
  }

  static bool boolOr(
    Map<String, dynamic> data,
    List<String> keys, {
    bool fallback = false,
  }) {
    for (final String key in keys) {
      final dynamic v = data[key];
      if (v is bool) {
        return v;
      }
      if (v is String) {
        if (v.toLowerCase() == 'true') {
          return true;
        }
        if (v.toLowerCase() == 'false') {
          return false;
        }
      }
    }
    return fallback;
  }

  /// Accepts Firestore [Timestamp], [DateTime], or ISO-8601 / millis strings.
  static DateTime? dateTime(Map<String, dynamic> data, List<String> keys) {
    for (final String key in keys) {
      final dynamic v = data[key];
      if (v is Timestamp) {
        return v.toDate();
      }
      if (v is DateTime) {
        return v;
      }
      if (v is int) {
        return DateTime.fromMillisecondsSinceEpoch(v);
      }
      if (v is String && v.trim().isNotEmpty) {
        final DateTime? parsed = DateTime.tryParse(v);
        if (parsed != null) {
          return parsed;
        }
      }
    }
    return null;
  }

  /// Reads a list of strings, trying [keys] in order. Returns the first key
  /// that holds a non-empty list.
  static List<String> stringList(Map<String, dynamic> data, List<String> keys) {
    for (final String key in keys) {
      final dynamic v = data[key];
      if (v is List && v.isNotEmpty) {
        return v
            .map((dynamic e) => e?.toString() ?? '')
            .where((String e) => e.isNotEmpty)
            .toList();
      }
    }
    return <String>[];
  }

  static Map<String, dynamic> map(Map<String, dynamic> data, String key) {
    final dynamic v = data[key];
    if (v is Map) {
      return v.map(
        (dynamic k, dynamic val) =>
            MapEntry<String, dynamic>(k.toString(), val),
      );
    }
    return <String, dynamic>{};
  }

  static final RegExp _titleWord = RegExp(
    r'^(dr|pastor|bishop|rev|reverend|apostle|prophet|minister|elder|mr|mrs|ms|miss|prof|professor)\.?$',
    caseSensitive: false,
  );

  /// Up to two initials from a person's [name], skipping honorifics:
  /// "Dr. Jennifer Kennedy" -> "JK", "Kelli-Ann Francis" -> "KF".
  static String initials(String name) {
    final List<String> words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String w) => w.isNotEmpty)
        .toList();
    final List<String> real = words
        .where((String w) => !_titleWord.hasMatch(w))
        .toList();
    return (real.isEmpty ? words : real)
        .take(2)
        .map((String w) => w[0].toUpperCase())
        .join();
  }

  /// A clock time such as `18:00`, `9:30`, `5:00 pm` or `6:00PM`.
  static final RegExp _clockToken = RegExp(
    r'(?<![\d:])(\d{1,2}):(\d{2})(?!\d)(?:\s*([AaPp])\.?[Mm]\b\.?)?',
  );

  /// Rewrites every clock time in [raw] as 12-hour AM / PM: `18:00` ->
  /// `6:00 PM`, `09:00 - 10:30` -> `9:00 AM - 10:30 AM`, `5:00pm` -> `5:00 PM`.
  /// Anything that is not a valid clock time (`TBA`, `25:99`) is left as is.
  static String time12(String raw) {
    return raw.replaceAllMapped(_clockToken, (Match m) {
      final int hour = int.parse(m.group(1)!);
      final int minute = int.parse(m.group(2)!);
      final String? marker = m.group(3);
      if (minute > 59) {
        return m.group(0)!;
      }
      final String mm = minute.toString().padLeft(2, '0');
      if (marker != null) {
        if (hour < 1 || hour > 12) {
          return m.group(0)!;
        }
        return '$hour:$mm ${marker.toUpperCase()}M';
      }
      if (hour > 23) {
        return m.group(0)!;
      }
      final int h12 = hour % 12 == 0 ? 12 : hour % 12;
      return '$h12:$mm ${hour < 12 ? 'AM' : 'PM'}';
    });
  }

  /// A file size for display: `119411614` -> `113.9 MB`, `10415` -> `10.2 KB`.
  static String bytes(int size) {
    if (size <= 0) {
      return '';
    }
    const List<String> units = <String>['B', 'KB', 'MB', 'GB'];
    double value = size.toDouble();
    int unit = 0;
    while (value >= 1024 && unit < units.length - 1) {
      value /= 1024;
      unit++;
    }
    return unit == 0 ? '$size B' : '${value.toStringAsFixed(1)} ${units[unit]}';
  }

  /// True when [url] is a usable network image url. The seeded data contains
  /// stale `blob:` urls that must not be passed to the image loader.
  static bool isUsableImageUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
