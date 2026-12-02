import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

/// Draws an image that is stored inline as a `data:image/...;base64,` URI.
///
/// The admin panel saves speaker photos this way (instead of an http link), so
/// the network image loader cannot show them. Decoded bytes are cached so that
/// a rebuild re-uses the same [Uint8List] and Flutter's image cache can hit.
class DataUriImage extends StatelessWidget {
  final String uri;
  final double? width;
  final double? height;
  final BoxFit fit;

  /// Shown when [uri] cannot be decoded as an image.
  final Widget fallback;

  const DataUriImage({
    super.key,
    required this.uri,
    required this.fallback,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  /// True when [url] is an inline image data URI.
  static bool isDataImage(String url) => url.startsWith('data:image/');

  static const int _cacheLimit = 24;
  static final LinkedHashMap<String, Uint8List?> _cache =
      LinkedHashMap<String, Uint8List?>();

  /// Decodes the base64 payload of [uri]; null when it is malformed.
  static Uint8List? decode(String uri) {
    if (_cache.containsKey(uri)) {
      final Uint8List? hit = _cache.remove(uri);
      _cache[uri] = hit; // keep most recently used last
      return hit;
    }
    Uint8List? bytes;
    final int comma = uri.indexOf(',');
    if (comma > 0 && uri.substring(0, comma).contains(';base64')) {
      final String payload = uri.substring(comma + 1).trim();
      try {
        bytes = base64Decode(payload);
      } on FormatException {
        try {
          bytes = base64Decode(base64.normalize(payload));
        } on FormatException {
          bytes = null;
        }
      }
    }
    _cache[uri] = bytes;
    if (_cache.length > _cacheLimit) {
      _cache.remove(_cache.keys.first);
    }
    return bytes;
  }

  @override
  Widget build(BuildContext context) {
    final Uint8List? bytes = decode(uri);
    if (bytes == null) {
      return fallback;
    }
    final double ratio = MediaQuery.devicePixelRatioOf(context);
    final double? target = (width == null && height == null)
        ? null
        : (width ?? 0) > (height ?? 0)
        ? width
        : height;
    return Image.memory(
      bytes,
      width: width,
      height: height,
      fit: fit,
      // Photos are stored at full camera resolution; decode them at display
      // size so a list of avatars does not hold several megapixels each.
      cacheWidth: target == null ? null : (target * ratio).ceil(),
      gaplessPlayback: true,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}
