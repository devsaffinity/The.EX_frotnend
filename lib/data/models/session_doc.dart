import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `sessions` collection (connects events to speakers).
class SessionDoc {
  final String id;
  final String name;
  final String location;
  final String date;
  final String time;
  final String description;
  final String eventId;
  final String eventSchedule;
  final String speakerId;
  final String speaker;

  /// Track the session belongs to: `GAL.EX`, `MAN.EX`, or empty/both for a
  /// session shared by everyone.
  final String eventFor;
  final DateTime? createdAt;

  /// True for a session both tracks attend. Set by [forTrack], which merges
  /// the two stored copies into one, so the card can label it "Shared".
  final bool sharedAcrossTracks;

  const SessionDoc({
    required this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.time,
    required this.description,
    required this.eventId,
    required this.eventSchedule,
    required this.speakerId,
    required this.speaker,
    required this.createdAt,
    this.eventFor = '',
    this.sharedAcrossTracks = false,
  });

  factory SessionDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return SessionDoc(
      id: snap.id,
      name: Parse.str(d, <String>['name', 'title'], fallback: 'Session'),
      location: Parse.str(d, <String>['location', 'room']),
      date: Parse.str(d, <String>['date', 'startDate']),
      time: Parse.str(d, <String>['time']),
      description: Parse.str(d, <String>['description']),
      eventId: Parse.str(d, <String>['eventId', 'eventScheduleId', 'event_id']),
      eventSchedule: Parse.str(d, <String>[
        'eventSchedule',
        'event',
        'eventTitle',
      ]),
      speakerId: Parse.str(d, <String>['speakerId', 'speaker_id']),
      speaker: Parse.str(d, <String>['speaker', 'speakerName']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
      eventFor: _readEventFor(d['eventFor']),
    );
  }

  /// `eventFor` is normally a string ("GAL.EX"), but accept a list too.
  static String _readEventFor(dynamic raw) {
    if (raw is List) {
      return raw.map((dynamic e) => e?.toString() ?? '').join(',');
    }
    return raw is String ? raw : '';
  }

  String get _track => eventFor.toUpperCase();

  /// Tagged for the women's track (GAL.EX).
  bool get isForGalEx => _track.contains('GAL');

  /// Tagged for the men's track (MAN.EX).
  bool get isForManEx => _track.contains('MAN');

  /// Shared by both tracks: tagged for both, or not tagged for either.
  bool get isShared => isForGalEx == isForManEx || _track.contains('BOTH');

  /// Whether a user on the men's ([isMen]) or women's track should see it.
  bool isVisibleToTrack({required bool isMen}) =>
      isShared || (isMen ? isForManEx : isForGalEx);

  static final RegExp _clock = RegExp(
    r'(\d{1,2})(?::(\d{2}))?\s*(a\.?m?\.?|p\.?m?\.?)?',
    caseSensitive: false,
  );

  SessionDoc _markedShared() => SessionDoc(
    id: id,
    name: name,
    location: location,
    date: date,
    time: time,
    description: description,
    eventId: eventId,
    eventSchedule: eventSchedule,
    speakerId: speakerId,
    speaker: speaker,
    createdAt: createdAt,
    eventFor: eventFor,
    sharedAcrossTracks: true,
  );

  static const List<String> _weekdays = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  static const List<String> _months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// The day for display: `2026-12-11` -> `Friday, December 11`. A date that
  /// cannot be read is shown as stored.
  String get dayLabel {
    final DateTime? d = DateTime.tryParse(date.trim());
    if (d == null) {
      return date;
    }
    return '${_weekdays[d.weekday - 1]}, ${_months[d.month - 1]} ${d.day}';
  }

  /// [time] for display, always 12-hour: `18:00` -> `6:00 PM`.
  String get displayTime => Parse.time12(time);

  /// Start time as minutes after midnight, for ordering. Reads "09:00",
  /// "9:00 AM", "5:00 pm" or the start of a range such as "9:00 - 10:30".
  /// A time that cannot be read sorts after every real one.
  int get startMinutes {
    final RegExpMatch? m = _clock.firstMatch(time);
    if (m == null) {
      return 24 * 60 + 1;
    }
    int hour = int.parse(m.group(1)!);
    final int minute = int.tryParse(m.group(2) ?? '0') ?? 0;
    final String meridiem = (m.group(3) ?? '').toLowerCase();
    if (meridiem.startsWith('p') && hour < 12) {
      hour += 12;
    } else if (meridiem.startsWith('a') && hour == 12) {
      hour = 0;
    }
    return hour * 60 + minute;
  }

  /// Identity of a session for de-duplication: name, date and start time,
  /// ignoring case, repeated spaces and curly vs straight apostrophes.
  String get dedupeKey {
    final String normalizedName = name
        .replaceAll('’', "'")
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim()
        .toLowerCase();
    return '$normalizedName|${date.trim()}|${time.trim()}';
  }

  /// The sessions a user on the men's ([isMen]) or women's track sees: their
  /// own track's sessions plus shared ones, each session once.
  ///
  /// The admin has no "Both" option, so a shared session is saved once per
  /// track and arrives twice; copies are collapsed on [dedupeKey].
  static List<SessionDoc> forTrack(
    Iterable<SessionDoc> all, {
    required bool isMen,
  }) {
    // A session is shared when it is tagged for both tracks (or neither), or
    // when the same session was saved once for each track.
    final List<SessionDoc> everything = all.toList();
    final Set<String> sharedKeys = <String>{};
    final Map<String, Set<bool>> tracksByKey = <String, Set<bool>>{};
    for (final SessionDoc s in everything) {
      if (s.isShared) {
        sharedKeys.add(s.dedupeKey);
      } else {
        tracksByKey.putIfAbsent(s.dedupeKey, () => <bool>{}).add(s.isForManEx);
      }
    }
    tracksByKey.forEach((String key, Set<bool> tracks) {
      if (tracks.length > 1) {
        sharedKeys.add(key);
      }
    });

    final Set<String> seen = <String>{};
    final List<SessionDoc> result = <SessionDoc>[];
    for (final SessionDoc s in everything) {
      if (!s.isVisibleToTrack(isMen: isMen)) {
        continue;
      }
      if (seen.add(s.dedupeKey)) {
        result.add(sharedKeys.contains(s.dedupeKey) ? s._markedShared() : s);
      }
    }
    // Earliest first, per day. The index keeps equal start times in the
    // order they arrived (List.sort alone is not stable).
    final List<MapEntry<int, SessionDoc>> indexed = result
        .asMap()
        .entries
        .toList();
    indexed.sort((MapEntry<int, SessionDoc> a, MapEntry<int, SessionDoc> b) {
      final int byDate = a.value.date.compareTo(b.value.date);
      if (byDate != 0) {
        return byDate;
      }
      final int byTime = a.value.startMinutes.compareTo(b.value.startMinutes);
      return byTime != 0 ? byTime : a.key.compareTo(b.key);
    });
    return indexed.map((MapEntry<int, SessionDoc> e) => e.value).toList();
  }
}
