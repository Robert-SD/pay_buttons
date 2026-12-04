import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:vector_graphics_compiler/vector_graphics_compiler.dart';

void main(List<String> args) {
  if (args.isEmpty ||
      args.length > 2 ||
      args.contains('-h') ||
      args.contains('--help')) {
    stderr.writeln(
      'Usage: dart run tool/compile_vec_assets.dart <path/to/logo.svg> [_constNameVec]',
    );
    exitCode = 64;
    return;
  }

  final svgPath = args[0];
  final svgFile = File(svgPath);
  if (!svgFile.existsSync()) {
    stderr.writeln('SVG file not found: $svgPath');
    exitCode = 66;
    return;
  }

  final String constName = args.length == 2
      ? args[1]
      : _defaultConstName(svgFile.uri.pathSegments.last);

  final String svgXml = svgFile.readAsStringSync();
  final int xmlBytes = utf8.encode(svgXml).length;
  final Uint8List vecBytes = encodeSvg(
    xml: svgXml,
    debugName: svgPath,
    enableClippingOptimizer: false,
    enableMaskingOptimizer: false,
    enableOverdrawOptimizer: false,
  );

  final String encoded = base64Encode(vecBytes);
  final out = StringBuffer()
    ..writeln('static const VecBytesLoader $constName = VecBytesLoader(');
  for (var offset = 0; offset < encoded.length; offset += 72) {
    final int end =
        (offset + 72 < encoded.length) ? offset + 72 : encoded.length;
    out.writeln("  '${encoded.substring(offset, end)}'");
  }
  out.writeln(');');

  stdout.write(out.toString());
  stderr.writeln(
    'Compiled $svgPath ($xmlBytes B XML -> ${vecBytes.length} B .vec binary).',
  );
}

String _defaultConstName(String fileName) {
  final String stem =
      fileName.replaceFirst(RegExp(r'\.svg$', caseSensitive: false), '');
  final parts =
      stem.split(RegExp(r'[^a-zA-Z0-9]+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) {
    return '_assetVec';
  }
  final buffer = StringBuffer('_');
  for (var i = 0; i < parts.length; i++) {
    final part = parts[i];
    if (i == 0) {
      buffer.write(part[0].toLowerCase() + part.substring(1));
    } else {
      buffer.write(part[0].toUpperCase() + part.substring(1));
    }
  }
  if (!buffer.toString().endsWith('Vec')) {
    buffer.write('Vec');
  }
  return buffer.toString();
}
