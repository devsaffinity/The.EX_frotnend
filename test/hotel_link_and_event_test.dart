import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/data/booking_link.dart';
import 'package:gathera/data/models/event_doc.dart';

EventDoc _e(String id, DateTime? created) => EventDoc(
  id: id,
  title: id,
  startingDate: '',
  endDate: '',
  room: '',
  type: '',
  description: '',
  createdAt: created,
);

void main() {
  group('EventDoc.currentId', () {
    final List<EventDoc> events = <EventDoc>[
      _e('qO5V', DateTime(2026, 11, 19)),
    ];

    test(
      'a saved event id that no longer exists falls back to the real event',
      () {
        // Live case: 36 users still point at the deleted "event 4".
        expect(EventDoc.currentId('AhwxfPzUDEu1tONlyYZi', events), 'qO5V');
      },
    );
    test('no saved id -> the event', () {
      expect(EventDoc.currentId('', events), 'qO5V');
    });
    test(
      'a saved id that still exists is kept; a missing one gets the newest',
      () {
        final List<EventDoc> two = <EventDoc>[
          _e('old', DateTime(2026, 1, 1)),
          _e('new', DateTime(2026, 11, 19)),
        ];
        expect(EventDoc.currentId('old', two), 'old');
        expect(EventDoc.currentId('gone', two), 'new');
      },
    );
    test('no events -> empty', () {
      expect(EventDoc.currentId('x', <EventDoc>[]), '');
    });
  });

  group('BookingLink.forStay', () {
    const String live =
        'https://www.hilton.com/en/book/reservation/flexibledates/?ctyhocn=LGAMKUP&arrivalDate=2026-12-09&departureDate=2026-12-10&groupCode=91T&room1NumAdults=1&cid=OH%2CMB%2Cattendmyevent%2CMULTIPR%2COfferCTA%2CMultipage%2CBook%2Ci81912';

    test('the live Hilton link opens December 10-12 instead of 9-10', () {
      final String fixed = BookingLink.forStay(
        live,
        arrival: '2026-12-10',
        departure: '2026-12-12',
      );
      expect(
        fixed,
        contains('arrivalDate=2026-12-10&departureDate=2026-12-12'),
      );
      expect(fixed, isNot(contains('2026-12-09')));
    });
    test(
      'everything else in the link is untouched, including the group code',
      () {
        final String fixed = BookingLink.forStay(
          live,
          arrival: '2026-12-10',
          departure: '2026-12-12',
        );
        expect(fixed, contains('groupCode=91T'));
        expect(
          fixed.replaceAll(
            'arrivalDate=2026-12-10&departureDate=2026-12-12',
            'arrivalDate=2026-12-09&departureDate=2026-12-10',
          ),
          live,
        );
      },
    );
    test('a link without stay dates, or an unusable date, is unchanged', () {
      expect(
        BookingLink.forStay(
          'https://example.com/book?x=1',
          arrival: '2026-12-10',
          departure: '2026-12-12',
        ),
        'https://example.com/book?x=1',
      );
      expect(
        BookingLink.forStay(live, arrival: '', departure: '2026-12-12'),
        live,
      );
      expect(
        BookingLink.forStay(
          live,
          arrival: '12/10/2026',
          departure: '2026-12-12',
        ),
        live,
      );
    });
  });
}
