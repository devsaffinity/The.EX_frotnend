// Proof harness for client issue 6 (stale event date / location).
//
// Pumps the REAL EventScheduleScreen with the LIVE Event / sessions / speakers
// documents (fetched beforehand into PROOF_DATA) and saves a PNG named
// `<PROOF_NAME>.png` into PROOF_OUT. No Firestore is used: a controller subclass
// feeds the screen the documents.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/event_schedule/event_schedule_controller.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _name = String.fromEnvironment('PROOF_NAME');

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

/// Feeds the screen from the fetched documents instead of Firestore.
class _FeedController extends EventScheduleController {
  _FeedController(this.sessions, this.speakers, EventDoc ev) {
    event.value = ev;
    isLoading.value = false;
  }

  final List<SessionDoc> sessions;
  final List<SpeakerDoc> speakers;

  @override
  // ignore: must_call_super
  void onInit() {} // deliberately no Firestore subscriptions

  @override
  List<String> get dayDates =>
      (sessions.map((SessionDoc s) => s.date).toSet().toList()..sort());

  @override
  List<SessionDoc> get visibleSessions {
    final String d = dayDates[selectedDayIndex.value];
    return sessions.where((SessionDoc s) => s.date == d).toList();
  }

  @override
  SpeakerDoc? speakerFor(SessionDoc session) {
    for (final SpeakerDoc s in speakers) {
      if (session.speakerId.isNotEmpty && s.id == session.speakerId) return s;
    }
    for (final SpeakerDoc s in speakers) {
      if (session.speaker.isNotEmpty && s.name == session.speaker) return s;
    }
    return null;
  }
}

SpeakerDoc _speaker(Map<String, dynamic> d) {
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
}

void main() {
  testWidgets('issue 6: Event Schedule header from live Event doc', (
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

    final Map<String, dynamic> evDoc = _docs('events.json').first;
    final Map<String, dynamic> ef = evDoc['fields'] as Map<String, dynamic>;
    final EventDoc ev = EventDoc(
      id: (evDoc['name'] as String).split('/').last,
      title: _s(ef, <String>['title']),
      startingDate: _s(ef, <String>['startingDate']),
      endDate: _s(ef, <String>['endDate']),
      room: _s(ef, <String>['room']),
      type: _s(ef, <String>['type']),
      description: _s(ef, <String>['description']),
      createdAt: null,
    );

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

    CommunityPathService.selectPath(0); // GAL.EX user
    Get.put<EventScheduleController>(
      _FeedController(
        SessionDoc.forTrack(all, isMen: false),
        _docs('speakers.json').map(_speaker).toList(),
        ev,
      ),
    );
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 2532); // 390 x 844 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: RepaintBoundary(
          key: boundary,
          child: const EventScheduleScreen(),
        ),
      ),
    );
    for (int i = 0; i < 8; i++) {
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
