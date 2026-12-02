// Proof harness for client issue 12: renders the REAL SavedSessionsScreen with
// the LIVE sessions/speakers documents (fetched beforehand into PROOF_DATA) and
// a set of hearted sessions (PROOF_HEARTS: comma-separated "name@HH:MM@TRACK").
// Stale ids that are not real sessions are included on purpose: they must not
// appear. PROOF_EMPTY=true renders the screen for an attendee with no hearts.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_controller.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_screen.dart';
import 'package:get/get.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _name = String.fromEnvironment('PROOF_NAME');
const String _hearts = String.fromEnvironment('PROOF_HEARTS');
const bool _empty = bool.fromEnvironment('PROOF_EMPTY');
const bool _dark = bool.fromEnvironment('PROOF_DARK');

String _s(Map<String, dynamic> f, List<String> keys) {
  for (final String k in keys) {
    final dynamic v = f[k];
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

class _Feed extends SavedSessionsController {
  _Feed(this.ids, this.all, this.speakers);
  final Set<String> ids;
  final List<SessionDoc> all;
  final List<SpeakerDoc> speakers;

  @override
  Stream<Map<String, Map<String, dynamic>>> watchFavorites() =>
      Stream<Map<String, Map<String, dynamic>>>.value(
        <String, Map<String, dynamic>>{
          for (final String id in ids) id: <String, dynamic>{},
        },
      );
  @override
  Stream<List<SessionDoc>> watchSessions() =>
      Stream<List<SessionDoc>>.value(all);
  @override
  Stream<List<SpeakerDoc>> watchSpeakers() =>
      Stream<List<SpeakerDoc>>.value(speakers);
}

void main() {
  testWidgets('issue 12: saved sessions', (WidgetTester tester) async {
    final FontLoader loader = FontLoader('Outfit');
    for (final String f in <String>[
      'OutfitRegular',
      'OutfitMedium',
      'OutfitSemiBold',
      'OutfitBold',
    ]) {
      loader.addFont(
        Future<ByteData>.value(
          ByteData.view(File('assets/fonts/$f.ttf').readAsBytesSync().buffer),
        ),
      );
    }
    await loader.load();
    await (FontLoader('MaterialIcons')..addFont(
          Future<ByteData>.value(
            ByteData.view(File(_icons).readAsBytesSync().buffer),
          ),
        ))
        .load();

    final List<SessionDoc> all = _docs('sessions.json').map((
      Map<String, dynamic> d,
    ) {
      final Map<String, dynamic> f = d['fields'] as Map<String, dynamic>;
      return SessionDoc(
        id: (d['name'] as String).split('/').last,
        name: _s(f, <String>['name', 'title']),
        location: _s(f, <String>['location', 'room']),
        date: _s(f, <String>['date', 'startDate']),
        time: _s(f, <String>['time']),
        description: '',
        eventId: _s(f, <String>['eventId']),
        eventSchedule: _s(f, <String>['eventSchedule']),
        speakerId: _s(f, <String>['speakerId']),
        speaker: _s(f, <String>['speaker', 'speakerName']),
        createdAt: null,
        eventFor: _s(f, <String>['eventFor']),
      );
    }).toList();
    final List<SpeakerDoc> speakers = _docs('speakers.json').map((
      Map<String, dynamic> d,
    ) {
      final Map<String, dynamic> f = d['fields'] as Map<String, dynamic>;
      return SpeakerDoc(
        id: (d['name'] as String).split('/').last,
        name: _s(f, <String>['name']),
        email: '',
        role: _s(f, <String>['role']),
        company: _s(f, <String>['company']),
        topic: '',
        bio: '',
        status: '',
        cohort: '',
        category: '',
        avatar: _s(f, <String>['avatar']),
        linkedin: '',
        twitter: '',
        experience: 0,
        countries: 0,
        expertise: const <String>[],
        createdAt: null,
      );
    }).toList();

    final Set<String> ids = <String>{};
    if (!_empty) {
      for (final String spec in _hearts.split(',')) {
        final List<String> p = spec.split('@');
        ids.add(
          all
              .firstWhere(
                (SessionDoc s) =>
                    s.name == p[0] && s.time == p[1] && s.eventFor == p[2],
              )
              .id,
        );
      }
      // Stale favorites that are not real THE.EX sessions: never listed.
      ids.addAll(<String>['demo-opening-keynote', 'demo-ai-systems']);
    }

    Get.put<SavedSessionsController>(_Feed(ids, all, speakers));
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 2532); // 390 x 844 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _dark ? AppTheme.dark : AppTheme.light,
        home: RepaintBoundary(
          key: boundary,
          child: const SavedSessionsScreen(),
        ),
      ),
    );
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
      File('$_outDir/$_name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  });
}
