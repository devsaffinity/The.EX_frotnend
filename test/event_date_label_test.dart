import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/data/models/event_doc.dart';

EventDoc _e(String start, String end) => EventDoc(
  id: 'e',
  title: 'T',
  startingDate: start,
  endDate: end,
  room: '',
  type: '',
  description: '',
  createdAt: null,
);

void main() {
  group('EventDoc.dateLabel', () {
    test('the live THE.EX Experience dates', () {
      expect(_e('2026-12-10', '2026-12-12').dateLabel, 'December 10–12, 2026');
    });
    test('single day, or end equal to start', () {
      expect(_e('2026-12-10', '').dateLabel, 'December 10, 2026');
      expect(_e('2026-12-10', '2026-12-10').dateLabel, 'December 10, 2026');
    });
    test('across months and years', () {
      expect(
        _e('2026-06-30', '2026-07-02').dateLabel,
        'June 30 – July 2, 2026',
      );
      expect(
        _e('2026-12-30', '2027-01-02').dateLabel,
        'December 30, 2026 – January 2, 2027',
      );
    });
    test('ISO timestamps are read by their day', () {
      expect(
        _e('2026-12-10T00:00:00.000Z', '2026-12-12T00:00:00.000Z').dateLabel,
        'December 10–12, 2026',
      );
    });
    test('text that is not a date is shown as stored', () {
      expect(_e('June 26th', '').dateLabel, 'June 26th');
      expect(_e('June 26th', 'June 27th').dateLabel, 'June 26th - June 27th');
      expect(_e('', '').dateLabel, '');
    });
  });
}
