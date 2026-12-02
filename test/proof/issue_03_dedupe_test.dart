// Proof harness for client issue 3 (shared sessions appear twice).
//
// Renders the real EventScheduleSessionCard for the sessions the schedule shows
// on Thursday Dec 10 to a GAL.EX user and to a MAN.EX user, using the LIVE
// sessions/speakers documents (fetched beforehand into PROOF_DATA).
//
//   flutter test test/proof/issue_02_track_filter_test.dart \
//     --dart-define=PROOF_DATA=<dir> --dart-define=PROOF_OUT=<dir> \
//     --dart-define=PROOF_ICONS=<MaterialIcons-Regular.otf> --dart-define=PHASE=before|after
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/widgets/event_schedule_session_card.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _phase = String.fromEnvironment('PHASE');
const String _day = String.fromEnvironment(
  'PROOF_DAY',
  defaultValue: '2026-12-11',
);
const String _label = String.fromEnvironment(
  'PROOF_LABEL',
  defaultValue: 'Friday, December 11',
);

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

/// The sessions the schedule screen lists for [isMen]'s user on [_day].
List<SessionDoc> _visible(List<SessionDoc> all, {required bool isMen}) {
  if (_phase == 'before') {
    // Old behaviour: every stored record for the day, shared ones twice.
    return (all.where((SessionDoc s) => s.date == _day).toList()
      ..sort((SessionDoc a, SessionDoc b) => a.time.compareTo(b.time)));
  }
  // Current behaviour: what EventScheduleController keeps for this track.
  return SessionDoc.forTrack(
      all,
      isMen: isMen,
    ).where((SessionDoc s) => s.date == _day).toList()
    ..sort((SessionDoc a, SessionDoc b) => a.time.compareTo(b.time));
}

void main() {
  for (final bool isMen in <bool>[false, true]) {
    final String track = isMen ? 'MAN.EX' : 'GAL.EX';
    testWidgets('issue 2: $track schedule, Dec 10', (
      WidgetTester tester,
    ) async {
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
      await (FontLoader('MaterialIcons')..addFont(
            Future<ByteData>.value(
              ByteData.view(File(_icons).readAsBytesSync().buffer),
            ),
          ))
          .load();

      final List<Map<String, dynamic>> speakers = _docs('speakers.json');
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

      Map<String, dynamic>? speakerFor(SessionDoc s) {
        for (final Map<String, dynamic> sp in speakers) {
          if (s.speakerId.isNotEmpty &&
              (sp['name'] as String).split('/').last == s.speakerId) {
            return sp['fields'] as Map<String, dynamic>;
          }
        }
        for (final Map<String, dynamic> sp in speakers) {
          final Map<String, dynamic> f = sp['fields'] as Map<String, dynamic>;
          if (s.speaker.isNotEmpty && _s(f, <String>['name']) == s.speaker)
            return f;
        }
        return null;
      }

      final List<SessionDoc> shown = _visible(all, isMen: isMen);
      final List<Widget> cards = <Widget>[];
      for (final SessionDoc s in shown) {
        final Map<String, dynamic>? sp = speakerFor(s);
        cards.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: EventScheduleSessionCard(
              time: s.time,
              title: s.name,
              speakerName: s.speaker,
              speakerRole: sp == null ? '' : _s(sp, <String>['role']),
              speakerImage: sp == null ? '' : _s(sp, <String>['avatar']),
              venue: s.location.isEmpty ? s.eventSchedule : s.location,
              isFavorite: false,
              onFavoriteTap: () {},
              onTap: () {},
              onSpeakerTap: () {},
            ),
          ),
        );
      }

      final GlobalKey boundary = GlobalKey();
      tester.view.physicalSize = const Size(1170, 7200); // 390 x 2400 @3x
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          builder: (BuildContext context, Widget? child) => MediaQuery(
            // Lay the cards out as on a 390 x 844 phone, on a taller canvas.
            data: MediaQuery.of(context).copyWith(size: const Size(390, 844)),
            child: child!,
          ),
          home: RepaintBoundary(
            key: boundary,
            child: Scaffold(
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '$track  ·  $_label  ·  ${shown.length} sessions (sorted by time to make repeats easy to see)',
                          style: const TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...cards,
                      ],
                    ),
                  ),
                ),
              ),
            ),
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
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final ui.Image img = await rb.toImage(pixelRatio: 1);
        final ByteData? bytes = await img.toByteData(
          format: ui.ImageByteFormat.png,
        );
        Directory(_outDir).createSync(recursive: true);
        final String base = isMen ? 'manex_dec11' : 'galex_dec11';
        final String name = _phase == 'before'
            ? '${base}before.png'
            : '$base.png';
        File('$_outDir/$name').writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    });
  }
}
