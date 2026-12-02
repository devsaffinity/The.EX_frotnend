import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/data/firestore_parsers.dart';

void main() {
  group('Parse.time12', () {
    test('converts the schedule times from the client report', () {
      expect(Parse.time12('18:00'), '6:00 PM');
      expect(Parse.time12('20:00'), '8:00 PM');
      expect(Parse.time12('09:00'), '9:00 AM');
      expect(Parse.time12('07:00'), '7:00 AM');
      expect(Parse.time12('05:00'), '5:00 AM');
      expect(Parse.time12('14:30'), '2:30 PM');
      expect(Parse.time12('13:15'), '1:15 PM');
      expect(Parse.time12('21:10'), '9:10 PM');
    });

    test('noon and midnight', () {
      expect(Parse.time12('12:00'), '12:00 PM');
      expect(Parse.time12('00:00'), '12:00 AM');
      expect(Parse.time12('00:30'), '12:30 AM');
      expect(Parse.time12('23:59'), '11:59 PM');
    });

    test('ranges and surrounding text', () {
      expect(Parse.time12('09:00 - 10:30'), '9:00 AM - 10:30 AM');
      expect(Parse.time12('17:00-21:00'), '5:00 PM-9:00 PM');
      expect(Parse.time12('Doors 18:00.'), 'Doors 6:00 PM.');
    });

    test('already 12-hour is kept and tidied', () {
      expect(Parse.time12('6:00 PM'), '6:00 PM');
      expect(Parse.time12('6:00PM'), '6:00 PM');
      expect(Parse.time12('9:30 am'), '9:30 AM');
      expect(Parse.time12('9:00 AM - 6:00 PM'), '9:00 AM - 6:00 PM');
      expect(Parse.time12('5:00 p.m.'), '5:00 PM');
    });

    test('leaves non-times alone', () {
      expect(Parse.time12(''), '');
      expect(Parse.time12('TBA'), 'TBA');
      expect(Parse.time12('25:00'), '25:00');
      expect(Parse.time12('10:75'), '10:75');
      expect(Parse.time12('2026-12-11'), '2026-12-11');
    });
  });
}
