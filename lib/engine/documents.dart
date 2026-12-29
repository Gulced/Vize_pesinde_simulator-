import 'events.dart';

/// Fictional paperwork. None of this mirrors a real country's requirements.
class DocumentDefinition {
  const DocumentDefinition(
    this.id,
    this.name,
    this.cost,
    this.energy,
    this.validDays, {
    this.perJourney = false,
  });
  final String id;
  final LocalizedText name;
  final int cost, energy, validDays;

  /// Tied to one trip, so a new journey needs a new one.
  final bool perJourney;

  static const all = [
    DocumentDefinition(
      'passport',
      LocalizedText('Pasaport', 'Passport'),
      90,
      5,
      3650,
    ),
    DocumentDefinition(
      'photo',
      LocalizedText('Biyometrik fotoğraf', 'Passport photo'),
      40,
      5,
      180,
    ),
    DocumentDefinition(
      'form',
      LocalizedText('Başvuru formu', 'Application form'),
      0,
      10,
      90,
      perJourney: true,
    ),
    DocumentDefinition(
      'work',
      LocalizedText('Çalışma belgesi', 'Employment letter'),
      20,
      8,
      40,
    ),
    DocumentDefinition(
      'bank',
      LocalizedText('Gelir ve hesap dökümü', 'Income statement'),
      15,
      8,
      30,
    ),
    DocumentDefinition(
      'insurance',
      LocalizedText('Seyahat sigortası', 'Travel insurance'),
      80,
      5,
      120,
      perJourney: true,
    ),
    DocumentDefinition(
      'reservation',
      LocalizedText('Konaklama rezervasyonu', 'Accommodation booking'),
      120,
      8,
      60,
      perJourney: true,
    ),
    DocumentDefinition(
      'itinerary',
      LocalizedText('Seyahat planı', 'Itinerary'),
      0,
      12,
      90,
      perJourney: true,
    ),
    DocumentDefinition(
      'invitation',
      LocalizedText('Davet mektubu', 'Invitation letter'),
      50,
      8,
      60,
      perJourney: true,
    ),
  ];

  static DocumentDefinition? find(String id) {
    for (final d in all) {
      if (d.id == id) return d;
    }
    return null;
  }
}
