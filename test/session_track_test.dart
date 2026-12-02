import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/data/models/session_doc.dart';

SessionDoc _s(
  String id,
  String name,
  String track, {
  String time = '09:00',
  String speaker = 'A',
}) {
  return SessionDoc(
    id: id,
    name: name,
    location: '',
    date: '2026-12-10',
    time: time,
    description: '',
    eventId: '',
    eventSchedule: '',
    speakerId: '',
    speaker: speaker,
    createdAt: null,
    eventFor: track,
  );
}

List<String> _names(List<SessionDoc> l) =>
    l.map((SessionDoc s) => s.id).toList();

void main() {
  orderTests();
  sharedFlagTests();
  final List<SessionDoc> all = <SessionDoc>[
    _s('man-only', 'Who Are You?', 'MAN.EX'),
    _s('gal-only', 'You Are a Carrier', 'GAL.EX'),
    // Shared, saved once per track by the admin.
    _s('open-gal', 'THE.EX Combined Opening', 'GAL.EX', time: '20:00'),
    _s('open-man', 'THE.EX Combined Opening', 'MAN.EX', time: '20:00'),
    // Shared, saved once and tagged for both / for neither.
    _s('both', 'Lunch', 'GAL.EX, MAN.EX', time: '12:00'),
    _s('untagged', 'Check-in', '', time: '08:00'),
  ];

  test('GAL.EX sees GAL.EX + shared sessions, each once', () {
    // Listed by start time: 08:00, 09:00, 12:00, 20:00.
    expect(_names(SessionDoc.forTrack(all, isMen: false)), <String>[
      'untagged',
      'gal-only',
      'both',
      'open-gal',
    ]);
  });

  test('MAN.EX sees MAN.EX + shared sessions, each once', () {
    expect(_names(SessionDoc.forTrack(all, isMen: true)), <String>[
      'untagged',
      'man-only',
      'both',
      'open-man',
    ]);
  });

  test('duplicates are collapsed on name, date and start time', () {
    final List<SessionDoc> dup = <SessionDoc>[
      _s('a', 'What’s in Your Arsenal?', '', time: '18:00', speaker: 'X'),
      _s('b', "  what's in  your arsenal? ", '', time: '18:00', speaker: 'Y'),
      _s('c', "What's in Your Arsenal?", '', time: '19:00'), // other time: kept
    ];
    expect(_names(SessionDoc.forTrack(dup, isMen: false)), <String>['a', 'c']);
  });

  test('the other track\'s session never appears', () {
    expect(
      SessionDoc.forTrack(
        all,
        isMen: false,
      ).any((SessionDoc s) => s.id == 'man-only'),
      false,
    );
    expect(
      SessionDoc.forTrack(
        all,
        isMen: true,
      ).any((SessionDoc s) => s.id == 'gal-only'),
      false,
    );
  });
}

SessionDoc _at(
  String name,
  String time,
  String track, {
  String date = '2026-12-11',
}) {
  return SessionDoc(
    id: '$name$time$track',
    name: name,
    location: '',
    date: date,
    time: time,
    description: '',
    eventId: '',
    eventSchedule: '',
    speakerId: '',
    speaker: '',
    createdAt: null,
    eventFor: track,
  );
}

void orderTests() {
  group('ordering', () {
    // Friday, December 11 in admin (jumbled) order, shared sessions saved twice.
    final List<SessionDoc> friday = <SessionDoc>[
      _at("What's in Your Arsenal?", '18:00', 'GAL.EX'),
      _at('Big Boys Don\'t Cry', '18:00', 'MAN.EX'),
      _at('No Shame Carrying Kelli', '11:00', 'GAL.EX'),
      _at('The Godly Family Man', '11:00', 'MAN.EX'),
      _at('Addressing Your Little Girl', '09:00', 'GAL.EX'),
      _at('What If You Didn\'t Have a Role Model?', '09:00', 'MAN.EX'),
      _at('Breakfast', '07:00', 'GAL.EX'),
      _at('Breakfast', '07:00', 'MAN.EX'),
      _at('Games', '16:00', 'MAN.EX'),
      _at('Games', '16:00', 'GAL.EX'),
      _at('Smashing Lies', '13:00', 'GAL.EX'),
      _at('Smashing Lies', '13:00', 'MAN.EX'),
      _at('Purpose Partners', '20:00', 'GAL.EX'),
      _at('Manexplaining Christ', '20:00', 'MAN.EX'),
      _at('Morning Seek / Soak', '05:00', 'MAN.EX'),
      _at('Morning Seek / Soak', '05:00', 'GAL.EX'),
      _at('THE.EX Clinics / Processing Time', '14:30', 'MAN.EX'),
      _at('THE.EX Clinics / Processing Time', '14:30', 'GAL.EX'),
    ];

    List<String> titles(bool isMen) => SessionDoc.forTrack(
      friday,
      isMen: isMen,
    ).map((SessionDoc s) => s.name).toList();

    test('Friday GAL.EX runs earliest to latest', () {
      expect(titles(false), <String>[
        'Morning Seek / Soak',
        'Breakfast',
        'Addressing Your Little Girl',
        'No Shame Carrying Kelli',
        'Smashing Lies',
        'THE.EX Clinics / Processing Time',
        'Games',
        "What's in Your Arsenal?",
        'Purpose Partners',
      ]);
    });

    test('Friday MAN.EX runs earliest to latest', () {
      expect(titles(true), <String>[
        'Morning Seek / Soak',
        'Breakfast',
        'What If You Didn\'t Have a Role Model?',
        'The Godly Family Man',
        'Smashing Lies',
        'THE.EX Clinics / Processing Time',
        'Games',
        'Big Boys Don\'t Cry',
        'Manexplaining Christ',
      ]);
    });

    test('days stay in date order and times sort across formats', () {
      final List<SessionDoc> mixed = <SessionDoc>[
        _at('d2 late', '1:00 PM', '', date: '2026-12-12'),
        _at('d1 evening', '8:00 PM', '', date: '2026-12-11'),
        _at('d1 noon', '12:00 PM', '', date: '2026-12-11'),
        _at('d1 midnight', '12:00 AM', '', date: '2026-12-11'),
        _at('d1 morning', '9:30 am', '', date: '2026-12-11'),
        _at('d1 range', '10:00 - 11:00', '', date: '2026-12-11'),
        _at('d1 unreadable', 'TBA', '', date: '2026-12-11'),
        _at('d2 early', '05:00', '', date: '2026-12-12'),
      ];
      expect(
        SessionDoc.forTrack(
          mixed,
          isMen: false,
        ).map((SessionDoc s) => s.name).toList(),
        <String>[
          'd1 midnight',
          'd1 morning',
          'd1 range',
          'd1 noon',
          'd1 evening',
          'd1 unreadable',
          'd2 early',
          'd2 late',
        ],
      );
    });
  });
}

void sharedFlagTests() {
  group('sharedAcrossTracks', () {
    final List<SessionDoc> data = <SessionDoc>[
      _at('Breakfast', '07:00', 'GAL.EX'),
      _at('Breakfast', '07:00', 'MAN.EX'), // same session saved per track
      _at('Lunch', '12:00', 'GAL.EX, MAN.EX'), // tagged for both
      _at('Check-in', '08:00', ''), // not tagged for a track
      _at('Little Girl', '09:00', 'GAL.EX'),
      _at('Role Model', '09:00', 'MAN.EX'),
    ];

    Map<String, bool> flags(bool isMen) => <String, bool>{
      for (final SessionDoc s in SessionDoc.forTrack(data, isMen: isMen))
        s.name: s.sharedAcrossTracks,
    };

    test('GAL.EX view marks shared sessions and only those', () {
      expect(flags(false), <String, bool>{
        'Check-in': true,
        'Breakfast': true,
        'Little Girl': false,
        'Lunch': true,
      });
    });

    test('MAN.EX view marks shared sessions and only those', () {
      expect(flags(true), <String, bool>{
        'Check-in': true,
        'Breakfast': true,
        'Role Model': false,
        'Lunch': true,
      });
    });
  });
}
