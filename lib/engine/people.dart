import 'events.dart';
import 'game.dart';

/// Days before the same person has something new to say.
const talkCooldown = 10;

class Reply {
  const Reply(this.id, this.text, this.effects);
  final String id;
  final LocalizedText text;
  final Effects effects;
}

class Line {
  const Line(this.id, this.text, this.replies, {this.when});
  final String id;
  final LocalizedText text;
  final List<Reply> replies;

  /// Lines are tried in order; the last one has no condition.
  final bool Function(GameEngine game)? when;
}

/// Four fictional people, each tied to a part of the simulation.
enum Person {
  family('Sevgi', LocalizedText('Ailen', 'Your family'), {
    'skin': 2,
    'hair': 3,
    'hairColor': 4,
    'eyes': 1,
    'glasses': 1,
    'outfit': 6,
    'build': 2,
  }),
  friend('Umut', LocalizedText('Arkadaşın', 'Your friend'), {
    'skin': 3,
    'hair': 2,
    'hairColor': 0,
    'eyes': 0,
    'glasses': 0,
    'outfit': 5,
    'build': 0,
  }),
  manager('Derin', LocalizedText('Yöneticin', 'Your manager'), {
    'skin': 1,
    'hair': 4,
    'hairColor': 2,
    'eyes': 2,
    'glasses': 2,
    'outfit': 8,
  }),
  advisor(
    'Nur',
    LocalizedText('Seyahat ofisi danışmanı', 'Travel office adviser'),
    {
      'skin': 4,
      'hair': 1,
      'hairColor': 1,
      'eyes': 0,
      'glasses': 1,
      'outfit': 3,
      'build': 2,
    },
  );

  const Person(this.firstName, this.role, this.look);
  final String firstName;
  final LocalizedText role;
  final Map<String, int> look;

  List<Line> get lines => switch (this) {
    family => _family,
    friend => _friend,
    manager => _manager,
    advisor => _advisor,
  };
}

bool _logged(GameEngine g, bool Function(String key) test) =>
    g.state.history.any((e) => test(e.key));

final _family = <Line>[
  Line(
    'back',
    const LocalizedText(
      'Yolculuktan döndün! Anlat bakalım, nasıldı?',
      'You are back! So, how was it?',
    ),
    const [
      Reply('tell', LocalizedText('Uzun uzun anlat', 'Tell the whole story'), {
        'family': 8,
        'energy': -5,
        'stress': -4,
      }),
      Reply('short', LocalizedText('Kısaca geç', 'Keep it short'), {
        'family': 2,
      }),
    ],
    when: (g) => g.trips > 0,
  ),
  Line(
    'refused',
    const LocalizedText(
      'Sonucu duydum. Bir şeye ihtiyacın var mı?',
      'I heard about the result. Do you need anything?',
    ),
    const [
      Reply(
        'help',
        LocalizedText('Biraz destek iste', 'Ask for a little help'),
        {'balance': 80, 'family': -4},
      ),
      Reply('fine', LocalizedText('Hallediyorum de', 'Say you are managing'), {
        'family': 4,
        'stress': 3,
      }),
    ],
    when: (g) => _logged(g, (k) => k == 'rejected' || k == 'moreDocuments'),
  ),
  const Line(
    'hello',
    LocalizedText(
      'Sesin yorgun geliyor. Bu hafta yemeğe gelir misin?',
      'You sound tired. Will you come for dinner this week?',
    ),
    [
      Reply('go', LocalizedText('Gideceğim', 'I will come'), {
        'family': 7,
        'stress': -5,
        'energy': -5,
      }),
      Reply('later', LocalizedText('Başka zaman', 'Another time'), {
        'family': -3,
        'energy': 3,
      }),
    ],
  ),
];

final _friend = <Line>[
  Line(
    'worried',
    const LocalizedText(
      'İyi görünmüyorsun. Bir akşam her şeyi bırakalım mı?',
      'You do not look well. Shall we drop everything for an evening?',
    ),
    const [
      Reply('yes', LocalizedText('Evet, lütfen', 'Yes, please'), {
        'friend': 6,
        'stress': -15,
        'balance': -30,
      }),
      Reply('no', LocalizedText('Şimdi olmaz', 'Not now'), {'friend': -3}),
    ],
    when: (g) => g.state.stress > 55,
  ),
  const Line(
    'hello',
    LocalizedText(
      'Evrak işleri bitmek bilmiyor mu? Bir kahve içelim.',
      'Is the paperwork never ending? Let us get a coffee.',
    ),
    [
      Reply('coffee', LocalizedText('Kahveye çık', 'Go for coffee'), {
        'friend': 7,
        'stress': -6,
        'balance': -15,
      }),
      Reply(
        'message',
        LocalizedText('Mesajla geçiştir', 'Send a message instead'),
        {'friend': 1},
      ),
    ],
  ),
];

final _manager = <Line>[
  Line(
    'leave',
    const LocalizedText(
      'İzin günlerin azalmış. Planlarını erken söylersen ayarlarım.',
      'Your leave is running low. Tell me your plans early and I will help.',
    ),
    const [
      Reply(
        'trade',
        LocalizedText(
          'Ek iş alıp izin iste',
          'Take on extra work for a day off',
        ),
        {'leave': 1, 'energy': -15, 'stress': 6},
      ),
      Reply('thanks', LocalizedText('Teşekkür et', 'Thank them'), {
        'relationship': 2,
      }),
    ],
    // Once a year, so it cannot replace the annual leave.
    when: (g) =>
        g.state.leave < 4 &&
        !g.state.history.any(
          (e) =>
              e.key == 'talk:manager:leave:trade' &&
              (e.day - 1) ~/ yearDays == (g.state.day - 1) ~/ yearDays,
        ),
  ),
  const Line(
    'hello',
    LocalizedText(
      'Bu ay teslimler sıkışık. Sana güvenebilir miyim?',
      'Deadlines are tight this month. Can I count on you?',
    ),
    [
      Reply('yes', LocalizedText('Güvenebilirsin', 'You can'), {
        'relationship': 6,
        'performance': 4,
        'stress': 6,
        'energy': -6,
      }),
      Reply(
        'honest',
        LocalizedText(
          'Sınırlarımı söyleyeyim',
          'Let me be honest about my limits',
        ),
        {'relationship': 1, 'stress': -3},
      ),
    ],
  ),
];

final _advisor = <Line>[
  Line(
    'appointment',
    const LocalizedText(
      'Randevun yaklaşıyor. Cevapların dosyanla aynı şeyi söylesin.',
      'Your appointment is coming. Let your answers match your file.',
    ),
    const [
      Reply('practice', LocalizedText('Prova yap', 'Rehearse together'), {
        'balance': -40,
        'stress': -12,
      }),
      Reply('noted', LocalizedText('Not al', 'Take a note'), {'stress': -2}),
    ],
    when: (g) => g.state.appointmentDay != null && !g.state.applied,
  ),
  const Line(
    'hello',
    LocalizedText(
      'Belgelerin süresi var; hepsini aynı hafta hazırlamak zorunda değilsin.',
      'Documents expire; you need not prepare them all in one week.',
    ),
    [
      Reply(
        'check',
        LocalizedText('Dosyayı birlikte kontrol et', 'Check the file together'),
        {'balance': -60, 'documents': 4},
      ),
      Reply('noted', LocalizedText('Aklımda', 'I will remember'), {
        'stress': -2,
      }),
    ],
  ),
];
