import 'events.dart';
import 'game.dart';

/// Fictional counter interview. It checks answers against the player's own
/// file and history, never against appearance, origin or a real procedure.
typedef Fact = bool Function(GameEngine game);

class InterviewAnswer {
  const InterviewAnswer(this.id, this.text, {this.holds});
  final String id;
  final LocalizedText text;

  /// Whether the file supports this claim; null for an evasive answer.
  final Fact? holds;
}

class InterviewQuestion {
  const InterviewQuestion(this.id, this.text, this.answers, {this.when});
  final String id;
  final LocalizedText text;
  final List<InterviewAnswer> answers;

  /// Set for questions raised by the player's past.
  final Fact? when;

  static const vaguePenalty = 8;
  static const falsePenalty = 20;

  InterviewAnswer? answer(String answerId) {
    for (final a in answers) {
      if (a.id == answerId) return a;
    }
    return null;
  }

  static InterviewQuestion? find(String id) {
    for (final q in all) {
      if (q.id == id) return q;
    }
    return null;
  }

  static final all = <InterviewQuestion>[
    InterviewQuestion(
      'purpose',
      const LocalizedText(
        'Bu yolculuğun amacı nedir?',
        'What is the purpose of this trip?',
      ),
      [
        InterviewAnswer(
          'visit',
          const LocalizedText(
            'Kısa bir ziyaret; bitince evime döneceğim.',
            'A short visit, after which I go home.',
          ),
          holds: (g) => true,
        ),
        const InterviewAnswer(
          'unsure',
          LocalizedText(
            'Gidince duruma bakarım.',
            'I will see once I get there.',
          ),
        ),
        InterviewAnswer(
          'stay',
          const LocalizedText(
            'İş arayacağım, belki kalırım.',
            'I will look for work and may stay.',
          ),
          holds: (g) => false,
        ),
      ],
    ),
    InterviewQuestion(
      'refused',
      const LocalizedText(
        'Daha önceki başvurun sonuçsuz kalmış. Ne değişti?',
        'An earlier application did not succeed. What changed?',
      ),
      when: (g) => g.state.history.any(
        (e) => e.key == 'rejected' || e.key == 'moreDocuments',
      ),
      [
        InterviewAnswer(
          'completed',
          const LocalizedText(
            'Eksik belgelerimi tamamladım.',
            'I have completed the missing papers.',
          ),
          holds: (g) => g.readiness >= g.rules.approvedAt,
        ),
        InterviewAnswer(
          'partly',
          const LocalizedText(
            'Dosyamda hâlâ eksikler var, farkındayım.',
            'I know my file still has gaps.',
          ),
          holds: (g) => g.readiness < g.rules.approvedAt,
        ),
        const InterviewAnswer(
          'luck',
          LocalizedText(
            'Bu sefer şansım yaver gider.',
            'I expect better luck this time.',
          ),
        ),
      ],
    ),
    InterviewQuestion(
      'freelance',
      const LocalizedText(
        'Maaşın dışında bir gelirin oldu mu?',
        'Have you had income besides your salary?',
      ),
      when: (g) =>
          g.state.history.any((e) => e.key == 'event:freelance_gig:take'),
      [
        InterviewAnswer(
          'yes',
          const LocalizedText(
            'Evet, serbest bir iş yaptım.',
            'Yes, I took a freelance job.',
          ),
          holds: (g) => true,
        ),
        InterviewAnswer(
          'salary',
          const LocalizedText(
            'Hayır, tek gelirim maaşım.',
            'No, my salary is all I earn.',
          ),
          holds: (g) => false,
        ),
        const InterviewAnswer(
          'vague',
          LocalizedText(
            'Ufak tefek şeyler, hatırlamıyorum.',
            'Bits and pieces, I forget.',
          ),
        ),
      ],
    ),
    InterviewQuestion(
      'newJob',
      const LocalizedText(
        'Ne zamandır bu işte çalışıyorsun?',
        'How long have you been in this job?',
      ),
      when: (g) => g.state.history.any((e) => e.key == 'event:job_offer:move'),
      [
        InterviewAnswer(
          'moved',
          const LocalizedText(
            'Yakın zamanda ekip değiştirdim.',
            'I changed teams recently.',
          ),
          holds: (g) => true,
        ),
        InterviewAnswer(
          'years',
          const LocalizedText(
            'Yıllardır aynı yerdeyim.',
            'I have been in the same place for years.',
          ),
          holds: (g) => false,
        ),
        const InterviewAnswer(
          'vague',
          LocalizedText('Bir süredir.', 'For a while.'),
        ),
      ],
    ),
    InterviewQuestion(
      'history',
      const LocalizedText(
        'Daha önce yolculuk yaptın mı?',
        'Have you travelled before?',
      ),
      when: (g) => g.approvals > 0,
      [
        InterviewAnswer(
          'returned',
          const LocalizedText(
            'Evet, gittim ve zamanında döndüm.',
            'Yes, I went and came back on time.',
          ),
          holds: (g) => g.trips > 0,
        ),
        InterviewAnswer(
          'first',
          const LocalizedText(
            'Hayır, bu ilk seyahatim.',
            'No, this is my first trip.',
          ),
          holds: (g) => g.trips == 0,
        ),
        const InterviewAnswer(
          'vague',
          LocalizedText('Pek sayılmaz.', 'Not really.'),
        ),
      ],
    ),
    InterviewQuestion(
      'money',
      const LocalizedText(
        'Masraflarını nasıl karşılayacaksın?',
        'How will you pay for the trip?',
      ),
      [
        InterviewAnswer(
          'savings',
          const LocalizedText(
            'Birikimim masrafları karşılıyor.',
            'My savings cover the costs.',
          ),
          holds: (g) => g.state.balance >= g.fee * 2,
        ),
        InterviewAnswer(
          'family',
          const LocalizedText(
            'Ailem destek oluyor.',
            'My family is supporting me.',
          ),
          holds: (g) =>
              g.state.family >= 75 ||
              g.state.history.any(
                (e) =>
                    e.key == 'support' || e.key == 'event:family_help:accept',
              ),
        ),
        const InterviewAnswer(
          'somehow',
          LocalizedText('Bir şekilde hallederim.', 'I will manage somehow.'),
        ),
      ],
    ),
    InterviewQuestion(
      'lodging',
      const LocalizedText('Nerede kalacaksın?', 'Where will you stay?'),
      [
        InterviewAnswer(
          'booked',
          const LocalizedText(
            'Konaklama rezervasyonum dosyada.',
            'My accommodation booking is in the file.',
          ),
          holds: (g) => g.isValid('reservation'),
        ),
        InterviewAnswer(
          'none',
          const LocalizedText(
            'Henüz rezervasyonum yok.',
            'I have no booking yet.',
          ),
          holds: (g) => !g.isValid('reservation'),
        ),
        const InterviewAnswer(
          'find',
          LocalizedText('Bir yer bulurum.', 'I will find somewhere.'),
        ),
      ],
    ),
    InterviewQuestion(
      'work',
      const LocalizedText(
        'Döndüğünde seni ne bekliyor?',
        'What is waiting for you when you return?',
      ),
      [
        InterviewAnswer(
          'letter',
          const LocalizedText(
            'İşim; çalışma belgem dosyada.',
            'My job; the employment letter is in the file.',
          ),
          holds: (g) => g.isValid('work'),
        ),
        InterviewAnswer(
          'noLetter',
          const LocalizedText(
            'Güncel bir çalışma belgesi sunamıyorum.',
            'I cannot show a current employment letter.',
          ),
          holds: (g) => !g.isValid('work'),
        ),
        const InterviewAnswer(
          'something',
          LocalizedText('Bir şeyler çıkar.', 'Something will turn up.'),
        ),
      ],
    ),
    InterviewQuestion(
      'insurance',
      const LocalizedText(
        'Sağlık masraflarına karşı güvencen var mı?',
        'Are you covered for medical costs?',
      ),
      [
        InterviewAnswer(
          'covered',
          const LocalizedText(
            'Seyahat sigortam yolculuğu kapsıyor.',
            'My travel insurance covers the trip.',
          ),
          holds: (g) => g.isValid('insurance'),
        ),
        InterviewAnswer(
          'uncovered',
          const LocalizedText('Henüz sigortam yok.', 'I am not insured yet.'),
          holds: (g) => !g.isValid('insurance'),
        ),
        const InterviewAnswer(
          'healthy',
          LocalizedText('Hiç hastalanmam.', 'I never get ill.'),
        ),
      ],
    ),
  ];
}

/// The interview in progress: chosen questions and the answers so far.
class InterviewState {
  InterviewState(this.questions, [List<String>? answers])
    : answers = answers ?? [];
  final List<String> questions;
  final List<String> answers;
}
