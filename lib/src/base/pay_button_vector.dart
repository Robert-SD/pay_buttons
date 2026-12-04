import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

/// A [BytesLoader] that synchronously decodes a pre-compiled `.vec` payload
/// stored as a base64 string literal in Dart source code.
///
/// Keeping each vector payload as a `static const VecBytesLoader` inside its
/// provider asset class preserves full Dart tree-shaking (unused payment
/// providers are excluded from compiled app bundles) while eliminating
/// runtime SVG XML parsing.
@immutable
class VecBytesLoader extends BytesLoader {
  /// Creates a loader for a base64-encoded `.vec` vector graphic payload.
  const VecBytesLoader(this._base64Data);

  final String _base64Data;

  static final Map<String, ByteData> _decodedCache = <String, ByteData>{};

  @override
  Future<ByteData> loadBytes(BuildContext? context) {
    final ByteData bytes = _decodedCache.putIfAbsent(_base64Data, () {
      final Uint8List raw = base64Decode(_base64Data);
      return ByteData.sublistView(raw);
    });
    return SynchronousFuture<ByteData>(bytes);
  }

  @override
  int get hashCode => _base64Data.hashCode;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is VecBytesLoader && other._base64Data == _base64Data;
  }

  @override
  String toString() => 'VecBytesLoader(${_base64Data.length} chars)';
}
