// Test-only: draws the pages of a simple text PDF (ReportLab output: text,
// filled rectangles and lines) to PNG, from the PDF's own drawing
// instructions. Tests have no native PDF renderer, so this stands in for the
// phone's. It supports just the operators those documents use.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

Uint8List _ascii85(String input) {
  String s = input.replaceAll(RegExp(r'\s+'), '');
  if (s.startsWith('<~')) s = s.substring(2);
  final int end = s.indexOf('~>');
  if (end >= 0) s = s.substring(0, end);
  final List<int> out = <int>[];
  final List<int> tuple = <int>[];
  for (final int ch in s.codeUnits) {
    if (ch == 0x7a && tuple.isEmpty) {
      out.addAll(<int>[0, 0, 0, 0]);
      continue;
    }
    tuple.add(ch - 33);
    if (tuple.length == 5) {
      int v = 0;
      for (final int t in tuple) {
        v = v * 85 + t;
      }
      out.addAll(<int>[
        (v >> 24) & 255,
        (v >> 16) & 255,
        (v >> 8) & 255,
        v & 255,
      ]);
      tuple.clear();
    }
  }
  if (tuple.isNotEmpty) {
    final int n = tuple.length;
    while (tuple.length < 5) {
      tuple.add(84);
    }
    int v = 0;
    for (final int t in tuple) {
      v = v * 85 + t;
    }
    out.addAll(
      <int>[
        (v >> 24) & 255,
        (v >> 16) & 255,
        (v >> 8) & 255,
        v & 255,
      ].sublist(0, n - 1),
    );
  }
  return Uint8List.fromList(out);
}

/// The drawing instructions of every page, in order.
List<String> pdfPageContents(Uint8List pdf) {
  final String text = latin1.decode(pdf);
  final List<String> pages = <String>[];
  for (final RegExpMatch m in RegExp(
    r'stream\r?\n([\s\S]*?)endstream',
  ).allMatches(text)) {
    try {
      final String c = latin1.decode(ZLibCodec().decode(_ascii85(m.group(1)!)));
      if (c.contains('BT')) pages.add(c);
    } catch (_) {
      // Not a content stream.
    }
  }
  return pages;
}

class _Name {
  _Name(this.v);
  final String v;
}

class _Str {
  _Str(this.v);
  final String v;
}

class _GS {
  _GS(this.tx, this.ty, this.fill, this.stroke, this.lineWidth, this.cap);
  double tx, ty, lineWidth;
  int cap;
  Color fill, stroke;
  _GS copy() => _GS(tx, ty, fill, stroke, lineWidth, cap);
}

/// Draws one page (612 x 792 pt) at [scale] pixels per point.
Future<Uint8List> renderPdfPage(String content, {double scale = 1.6}) async {
  const double pageW = 612, pageH = 792;
  final ui.PictureRecorder recorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(recorder);
  canvas.drawRect(
    Rect.fromLTWH(0, 0, pageW * scale, pageH * scale),
    Paint()..color = const Color(0xFFFFFFFF),
  );

  _GS gs = _GS(0, 0, const Color(0xFF000000), const Color(0xFF000000), 1, 0);
  final List<_GS> stack = <_GS>[];
  final List<Rect> rects = <Rect>[];
  final List<List<Offset>> lines = <List<Offset>>[];
  Offset? pen;
  // Text state.
  String font = 'F1';
  double size = 12, leading = 12, wordSpacing = 0;
  double lineX = 0, lineY = 0, curX = 0, curY = 0;

  Offset pt(double x, double y) =>
      Offset((x + gs.tx) * scale, (pageH - (y + gs.ty)) * scale);

  void exec(String op, List<Object> a) {
    double n(int i) => (a[i] as double);
    Color rgb() => Color.fromRGBO(
      (n(0) * 255).round(),
      (n(1) * 255).round(),
      (n(2) * 255).round(),
      1,
    );
    switch (op) {
      case 'q':
        stack.add(gs.copy());
      case 'Q':
        if (stack.isNotEmpty) gs = stack.removeLast();
      case 'cm':
        gs.tx += n(4);
        gs.ty += n(5);
      case 'rg':
        gs.fill = rgb();
      case 'RG':
        gs.stroke = rgb();
      case 'w':
        gs.lineWidth = n(0);
      case 'J':
        gs.cap = n(0).toInt();
      case 'n':
        rects.clear();
        lines.clear();
        pen = null;
      case 're':
        rects.add(Rect.fromLTWH(n(0) + gs.tx, n(1) + gs.ty, n(2), n(3)));
      case 'f*' || 'f':
        for (final Rect r in rects) {
          final double y0 = r.height < 0 ? r.top + r.height : r.top;
          canvas.drawRect(
            Rect.fromLTWH(
              r.left * scale,
              (pageH - (y0 + r.height.abs())) * scale,
              r.width.abs() * scale,
              r.height.abs() * scale,
            ),
            Paint()..color = gs.fill,
          );
        }
        rects.clear();
      case 'm':
        pen = Offset(n(0), n(1));
      case 'l':
        if (pen != null) {
          lines.add(<Offset>[pt(pen!.dx, pen!.dy), pt(n(0), n(1))]);
          pen = Offset(n(0), n(1));
        }
      case 'S':
        for (final List<Offset> l in lines) {
          canvas.drawLine(
            l[0],
            l[1],
            Paint()
              ..color = gs.stroke
              ..strokeWidth = gs.lineWidth * scale
              ..strokeCap = gs.cap == 1 ? StrokeCap.round : StrokeCap.butt,
          );
        }
        lines.clear();
      case 'BT':
        lineX = lineY = curX = curY = 0;
      case 'Tf':
        font = (a[0] as _Name).v;
        size = n(1);
      case 'TL':
        leading = n(0);
      case 'Tw':
        wordSpacing = n(0);
      case 'Tm':
        lineX = curX = n(4);
        lineY = curY = n(5);
      case 'Td':
        lineX += n(0);
        lineY += n(1);
        curX = lineX;
        curY = lineY;
      case 'T*':
        lineY -= leading;
        curX = lineX;
        curY = lineY;
      case 'Tj':
        final TextPainter tp = TextPainter(
          text: TextSpan(
            text: (a[0] as _Str).v,
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: size * scale,
              fontWeight: font == 'F2' ? FontWeight.w700 : FontWeight.w400,
              color: gs.fill,
              wordSpacing: wordSpacing * scale,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        final Offset at = pt(curX, curY);
        tp.paint(
          canvas,
          Offset(
            at.dx,
            at.dy - tp.computeDistanceToActualBaseline(TextBaseline.alphabetic),
          ),
        );
        curX += tp.width / scale;
    }
  }

  // Tokenize and run.
  final List<Object> operands = <Object>[];
  int i = 0;
  bool isDelim(String c) => '()[]<>/%'.contains(c);
  while (i < content.length) {
    final String c = content[i];
    if (c.trim().isEmpty) {
      i++;
    } else if (c == '(') {
      final StringBuffer b = StringBuffer();
      int depth = 1;
      i++;
      while (i < content.length && depth > 0) {
        final String ch = content[i];
        if (ch == '\\') {
          i++;
          final String e = content[i];
          if (RegExp(r'[0-7]').hasMatch(e)) {
            String oct = e;
            while (oct.length < 3 &&
                i + 1 < content.length &&
                RegExp(r'[0-7]').hasMatch(content[i + 1])) {
              oct += content[++i];
            }
            b.writeCharCode(int.parse(oct, radix: 8));
          } else {
            b.write(
              const <String, String>{'n': '\n', 'r': '\r', 't': '\t'}[e] ?? e,
            );
          }
        } else if (ch == '(') {
          depth++;
          b.write(ch);
        } else if (ch == ')') {
          depth--;
          if (depth > 0) b.write(ch);
        } else {
          b.write(ch);
        }
        i++;
      }
      operands.add(_Str(b.toString()));
    } else if (c == '/') {
      int j = i + 1;
      while (j < content.length &&
          content[j].trim().isNotEmpty &&
          !isDelim(content[j])) {
        j++;
      }
      operands.add(_Name(content.substring(i + 1, j)));
      i = j;
    } else if (c == '[' || c == ']') {
      i++;
    } else {
      int j = i;
      while (j < content.length &&
          content[j].trim().isNotEmpty &&
          !isDelim(content[j])) {
        j++;
      }
      final String tok = content.substring(i, j);
      i = j;
      final double? num = double.tryParse(tok);
      if (num != null) {
        operands.add(num);
      } else {
        try {
          exec(tok, operands);
        } catch (_) {
          // Unsupported operator or operands: skip.
        }
        operands.clear();
      }
    }
  }

  final ui.Image image = await recorder.endRecording().toImage(
    (pageW * scale).round(),
    (pageH * scale).round(),
  );
  final ByteData? data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

/// Reads [file] and renders each of its pages.
Future<List<Uint8List>> renderPdfFile(String file, {double scale = 1.6}) async {
  final List<String> contents = pdfPageContents(File(file).readAsBytesSync());
  return <Uint8List>[
    for (final String c in contents) await renderPdfPage(c, scale: scale),
  ];
}
