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
  static List<String> stringList(
    Map<String, dynamic> data,
    List<String> keys,
  ) {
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
      return v.map((dynamic k, dynamic val) => MapEntry<String, dynamic>(
            k.toString(),
            val,
          ));
    }
    return <String, dynamic>{};
  }

  /// True when [url] is a usable network image url. The seeded data contains
  /// stale `blob:` urls that must not be passed to the image loader.
  static bool isUsableImageUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
