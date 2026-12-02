// Proof harness for client issue 1 (same photo on every schedule card).
//
// Renders the real EventScheduleSessionCard with the LIVE speakers/sessions
// documents (fetched beforehand into the folder given by PROOF_DATA) and saves
// a PNG to <PROOF_OUT>/schedule_cards.png.
//
//   flutter test test/proof/issue_01_speaker_photos_test.dart \
//     --dart-define=PROOF_DATA=<dir with speakers.json, sessions.json> \
//     --dart-define=PROOF_OUT=<output dir>
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/widgets/event_schedule_session_card.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');

String _s(Map<String, dynamic> fields, List<String> keys) {
  for (final String k in keys) {
    final dynamic v = fields[k];
    if (v is Map &&
        v['stringValue'] is String &&
        (v['stringValue'] as String).trim().isNotEmpty) {
      return v['stringValue'] as String;
    }
  }
  return '';
}

List<Map<String, dynamic>> _docs(String file) {
  final Map<String, dynamic> j =
      jsonDecode(File('$_dataDir/$file').readAsStringSync())
          as Map<String, dynamic>;
  return ((j['documents'] as List<dynamic>?) ?? <dynamic>[])
      .map((dynamic d) => d as Map<String, dynamic>)
      .toList();
}

void main() {
  testWidgets('issue 1: schedule card speaker photos', (
    WidgetTester tester,
  ) async {
    expect(
      _dataDir.isNotEmpty && _outDir.isNotEmpty,
      true,
      reason: 'pass --dart-define=PROOF_DATA and PROOF_OUT',
    );

    final FontLoader loader = FontLoader('Outfit');
    for (final String f in <String>[
      'OutfitRegular',
      'OutfitMedium',
      'OutfitSemiBold',
    ]) {
      loader.addFont(
        Future<ByteData>.value(
          ByteData.view(File('assets/fonts/$f.ttf').readAsBytesSync().buffer),
        ),
      );
    }
    await loader.load();
    final FontLoader icons = FontLoader('MaterialIcons')
      ..addFont(
        Future<ByteData>.value(
          ByteData.view(
            File(
              const String.fromEnvironment('PROOF_ICONS'),
            ).readAsBytesSync().buffer,
          ),
        ),
      );
    await icons.load();

    final List<Map<String, dynamic>> speakers = _docs('speakers.json');
    final List<Map<String, dynamic>> sessions = _docs('sessions.json');

    Map<String, dynamic>? speakerFor(String id, String name) {
      for (final Map<String, dynamic> sp in speakers) {
        if (id.isNotEmpty && (sp['name'] as String).split('/').last == id) {
          return sp['fields'] as Map<String, dynamic>;
        }
      }
      for (final Map<String, dynamic> sp in speakers) {
        final Map<String, dynamic> f = sp['fields'] as Map<String, dynamic>;
        if (name.isNotEmpty && _s(f, <String>['name']) == name) {
          return f;
        }
      }
      return null;
    }

    // One card per distinct speaker-bearing session the client called out.
    const List<String> wanted = <String>[
      'Who Are You?',
      'You Are a Carrier',
      "What's in Your Arsenal?",
      'No Shame Carrying Kelli',
      'Addressing Your Little Girl',
      'What If You Didn\'t Have a Role Model?',
      'Manexplaining Christ',
    ];
    final List<Widget> cards = <Widget>[];
    final Set<String> seen = <String>{};
    for (final String title in wanted) {
      final Map<String, dynamic> d = sessions.firstWhere(
        (Map<String, dynamic> x) =>
            _s(x['fields'] as Map<String, dynamic>, <String>[
              'name',
              'title',
            ]) ==
            title,
      );
      if (!seen.add(title)) continue;
      final Map<String, dynamic> f = d['fields'] as Map<String, dynamic>;
      final String speakerName = _s(f, <String>['speaker', 'speakerName']);
      final Map<String, dynamic>? sp = speakerFor(
        _s(f, <String>['speakerId', 'speaker_id']),
        speakerName,
      );
      final String role = sp == null
          ? ''
          : (_s(sp, <String>['company']).isEmpty
                ? _s(sp, <String>['role'])
                : '${_s(sp, <String>['role'])}, ${_s(sp, <String>['company'])}');
      cards.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: EventScheduleSessionCard(
            time: _s(f, <String>['time']),
            title: title,
            speakerName: speakerName,
            speakerRole: role,
            speakerImage: sp == null ? '' : _s(sp, <String>['avatar']),
            venue: _s(f, <String>['location', 'room']),
            isFavorite: false,
            onFavoriteTap: () {},
            onTap: () {},
            onSpeakerTap: () {},
          ),
        ),
      );
    }

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 2640); // 390 x 880 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: RepaintBoundary(
          key: boundary,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(child: Column(children: cards)),
              ),
            ),
          ),
        ),
      ),
    );
    // Let asset / memory images decode.
    for (int i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pump();
    }

    await tester.runAsync(() async {
      final RenderRepaintBoundary rb =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final ui.Image img = await rb.toImage(pixelRatio: 1);
      final ByteData? bytes = await img.toByteData(
        format: ui.ImageByteFormat.png,
      );
      Directory(_outDir).createSync(recursive: true);
      File(
        '$_outDir/schedule_cards.png',
      ).writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  });
}
