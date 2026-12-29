import 'events.dart';

/// Fictional headlines. Each holds for two weeks and changes a game number.
enum NewsItem {
  quiet(
    LocalizedText('Sakin bir dönem', 'A quiet spell'),
    LocalizedText(
      'Başvuru ofisinde her şey olağan.',
      'Nothing unusual at the application office.',
    ),
  ),
  queue(
    LocalizedText('Randevu yoğunluğu', 'Appointments are crowded'),
    LocalizedText(
      'Yeni alınan randevular 7 gün daha ileriye veriliyor.',
      'New appointments are given 7 days further out.',
    ),
    waitDelta: 7,
  ),
  openSlots(
    LocalizedText('Ek randevu saatleri', 'Extra appointment hours'),
    LocalizedText(
      'Yeni alınan randevular 5 gün daha erkene veriliyor.',
      'New appointments are given 5 days sooner.',
    ),
    waitDelta: -5,
  ),
  feeUp(
    LocalizedText('Hizmet bedeli arttı', 'Service fee raised'),
    LocalizedText(
      'Randevu ücreti bir süre %15 daha yüksek.',
      'The appointment fee is 15% higher for a while.',
    ),
    feePercent: 115,
  ),
  cheapPapers(
    LocalizedText('Evrak indirimi', 'Paperwork discount'),
    LocalizedText(
      'Belge hazırlama masrafları %25 düştü.',
      'Preparing documents costs 25% less.',
    ),
    paperPercent: 75,
  ),
  dearPapers(
    LocalizedText('Evrak zammı', 'Paperwork costs more'),
    LocalizedText(
      'Belge hazırlama masrafları %20 arttı.',
      'Preparing documents costs 20% more.',
    ),
    paperPercent: 120,
  ),
  busySeason(
    LocalizedText('İşte yoğun sezon', 'Busy season at work'),
    LocalizedText(
      'Fazla mesai %50 daha çok kazandırıyor.',
      'Overtime pays 50% more.',
    ),
    payPercent: 150,
  );

  const NewsItem(
    this.title,
    this.body, {
    this.waitDelta = 0,
    this.feePercent = 100,
    this.paperPercent = 100,
    this.payPercent = 100,
  });
  final LocalizedText title, body;
  final int waitDelta, feePercent, paperPercent, payPercent;
}

const newsPeriod = 14;
