import 'events.dart';

/// Fictional travel choices and prices; no real fares or schedules.
enum Departure {
  soon(5, 130),
  mid(15, 100),
  later(30, 80);

  const Departure(this.inDays, this.pricePercent);
  final int inDays, pricePercent;
}

enum Flight {
  direct(300, {'energy': -3}),
  connecting(180, {'energy': -10, 'stress': 4});

  const Flight(this.price, this.effects);
  final int price;
  final Effects effects;
}

enum Stay {
  hostel(30, {'energy': -5, 'friend': 3}),
  hotel(70, {'energy': 10, 'stress': -5}),
  friend(0, {'friend': 8, 'stress': -3});

  const Stay(this.nightly, this.effects);
  final int nightly;
  final Effects effects;
}

const tripLengths = [3, 5];
const dailySpending = 30;

class TripPlan {
  const TripPlan({
    required this.departure,
    required this.length,
    required this.flight,
    required this.stay,
  });
  final Departure departure;
  final int length;
  final Flight flight;
  final Stay stay;
}

/// A booked trip, and how many of its three moments have been lived.
class TripState {
  TripState(this.plan, this.departDay, [this.moment = 0]);
  final TripPlan plan;
  final int departDay;
  int moment;

  /// Days after departure on which each moment happens, then the return.
  List<int> get schedule => [0, plan.length ~/ 2, plan.length - 1, plan.length];
}

class TripChoice {
  const TripChoice(this.id, this.text, this.effects);
  final String id;
  final LocalizedText text;
  final Effects effects;
}

class TripMoment {
  const TripMoment(this.id, this.text, this.choices);
  final String id;
  final LocalizedText text;

  /// The last choice never costs money.
  final List<TripChoice> choices;

  static TripMoment? find(String id) {
    for (final phase in phases) {
      for (final moment in phase) {
        if (moment.id == id) return moment;
      }
    }
    return null;
  }

  /// Arrival, a day in the middle and the last day, two variants each.
  static const phases = <List<TripMoment>>[
    [
      TripMoment(
        'luggage',
        LocalizedText(
          'Bavulun uçaktan çıkmadı.',
          'Your suitcase did not arrive.',
        ),
        [
          TripChoice(
            'buy',
            LocalizedText('Gerekenleri satın al', 'Buy what you need'),
            {'balance': -60, 'stress': -3},
          ),
          TripChoice(
            'wait',
            LocalizedText('Havaalanında bekle', 'Wait at the airport'),
            {'energy': -10, 'stress': 4},
          ),
        ],
      ),
      TripMoment(
        'lost',
        LocalizedText(
          'Akşam vakti yanlış durakta indin.',
          'You got off at the wrong stop after dark.',
        ),
        [
          TripChoice('taxi', LocalizedText('Taksiye bin', 'Take a taxi'), {
            'balance': -40,
          }),
          TripChoice(
            'walk',
            LocalizedText('Yürüyerek bul', 'Find your way on foot'),
            {'energy': -10, 'stress': -2},
          ),
        ],
      ),
    ],
    [
      TripMoment(
        'freeDay',
        LocalizedText(
          'Önünde planı olmayan bir gün var.',
          'You have a day with no plans.',
        ),
        [
          TripChoice(
            'explore',
            LocalizedText('Şehri baştan sona yürü', 'Walk the whole city'),
            {'energy': -12, 'stress': -12},
          ),
          TripChoice(
            'call',
            LocalizedText('Gördüklerini ailene anlat', 'Call home about it'),
            {'family': 8, 'energy': -3},
          ),
          TripChoice('rest', LocalizedText('Dinlen', 'Rest'), {'energy': 12}),
        ],
      ),
      TripMoment(
        'invite',
        LocalizedText(
          'Tanıştığın biri seni yerel bir sofraya çağırıyor.',
          'Someone you met invites you to a local supper.',
        ),
        [
          TripChoice(
            'join',
            LocalizedText('Katıl ve hesabı paylaş', 'Join and share the bill'),
            {'balance': -35, 'friend': 7, 'stress': -8},
          ),
          TripChoice(
            'decline',
            LocalizedText('Teşekkür edip dinlen', 'Thank them and rest'),
            {'energy': 8},
          ),
        ],
      ),
    ],
    [
      TripMoment(
        'gifts',
        LocalizedText(
          'Dönüş günü. Evdekilere bir şey götürecek misin?',
          'It is your last day. Will you bring something home?',
        ),
        [
          TripChoice('gifts', LocalizedText('Hediye al', 'Buy gifts'), {
            'balance': -50,
            'family': 6,
            'friend': 6,
          }),
          TripChoice('light', LocalizedText('Hafif dön', 'Travel light'), {
            'stress': -3,
          }),
        ],
      ),
      TripMoment(
        'message',
        LocalizedText(
          'Dönmeden önce işten bir mesaj geliyor.',
          'A message from work arrives before you leave.',
        ),
        [
          TripChoice('answer', LocalizedText('Hemen yanıtla', 'Reply now'), {
            'performance': 6,
            'relationship': 4,
            'stress': 6,
          }),
          TripChoice(
            'later',
            LocalizedText('Dönüşe bırak', 'Leave it until you are back'),
            {'stress': -4},
          ),
        ],
      ),
    ],
  ];
}
