import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/saved_sessions/saved_session_model.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_controller.dart';

SessionDoc _s(
  String id,
  String name,
  String time, {
  String date = '2026-12-11',
  String speaker = 'Pastor Venisha Frith',
  String speakerId = 'sp1',
  String location = 'Mount Kisco, New York',
}) => SessionDoc(
  id: id,
  name: name,
  location: location,
  date: date,
  time: time,
  description: '',
  eventId: '',
  eventSchedule: 'THE.EX Experience 2026',
  speakerId: speakerId,
  speaker: speaker,
  createdAt: null,
);

SpeakerDoc _sp(String id, String name, String role, String company) =>
    SpeakerDoc(
      id: id,
      name: name,
      email: '',
      role: role,
      company: company,
      topic: '',
      bio: '',
      status: '',
      cohort: '',
      category: '',
      avatar: 'https://example.com/$id.jpg',
      linkedin: '',
      twitter: '',
      experience: 0,
      countries: 0,
      expertise: const <String>[],
      createdAt: null,
    );

void main() {
  final List<SessionDoc> all = <SessionDoc>[
    _s('a', 'Purpose Partners', '20:00'),
    _s(
      'b',
      'No Shame Carrying Kelli',
      '11:00',
      speaker: 'Kelli-Ann Francis',
      speakerId: 'sp2',
    ),
    _s('c', 'THE.EX Combined Opening', '20:00', date: '2026-12-10'),
    // The same shared session, stored once for each track.
    _s('d1', 'Smashing Lies', '13:00'),
    _s('d2', 'Smashing Lies', '13:00'),
    _s('e', 'Not hearted', '09:00'),
  ];
  final List<SpeakerDoc> speakers = <SpeakerDoc>[
    _sp('sp1', 'Pastor Venisha Frith', 'Pastor', 'Mount Kisco'),
    _sp('sp2', 'Kelli-Ann Francis', 'Speaker', ''),
  ];

  List<SavedSessionModel> build(Set<String> ids) =>
      SavedSessionsController.build(ids, all, speakers);

  test('lists only the hearted sessions, earliest first', () {
    expect(
      build(<String>{
        'a',
        'b',
        'c',
      }).map((SavedSessionModel s) => s.title).toList(),
      <String>[
        'THE.EX Combined Opening',
        'No Shame Carrying Kelli',
        'Purpose Partners',
      ],
    );
  });

  test('demo or deleted sessions are never listed', () {
    final List<SavedSessionModel> list = build(<String>{
      'a',
      'demo-opening-keynote',
      'demo-ai-systems',
    });
    expect(list.map((SavedSessionModel s) => s.title).toList(), <String>[
      'Purpose Partners',
    ]);
  });

  test('nothing hearted -> nothing listed', () {
    expect(build(<String>{}), isEmpty);
  });

  test('a shared session hearted on both copies shows once', () {
    expect(build(<String>{'d1', 'd2'}).length, 1);
  });

  test('details come from the real session and speaker', () {
    final SavedSessionModel m = build(<String>{'a'}).single;
    expect(m.time, '8:00 PM');
    expect(m.dayLabel, 'Friday, December 11');
    expect(m.venue, 'Mount Kisco, New York');
    expect(m.speaker, 'Pastor Venisha Frith');
    expect(m.role, 'Pastor, Mount Kisco');
    expect(m.imageUrl, 'https://example.com/sp1.jpg');
    expect(build(<String>{'b'}).single.role, 'Speaker');
  });
}
