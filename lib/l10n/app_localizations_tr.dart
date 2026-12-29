// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Vize Peşinde Simülatör';

  @override
  String get fiction =>
      'Kurgusal bir simülasyondur. Gerçek vize sonuçlarını öngörmez.';

  @override
  String get day => 'Gün';

  @override
  String get balance => 'Bütçe';

  @override
  String get energy => 'Enerji';

  @override
  String get stress => 'Stres';

  @override
  String get documents => 'Dosya gücü';

  @override
  String get relationship => 'Yönetici ilişkisi';

  @override
  String get leave => 'İzin günü';

  @override
  String get prepare => 'Belgeleri hazırla';

  @override
  String get overtime => 'Fazla mesai yap';

  @override
  String overtimeDetail(int pay) {
    return '+$pay € · −15 enerji · +8 stres · +3 performans';
  }

  @override
  String get rest => 'Mola ver';

  @override
  String restDetail(int energy) {
    return '+$energy enerji · −10 stres';
  }

  @override
  String get appointment => 'Erken randevu al';

  @override
  String get appointmentDetail => '−250 € · −1 izin · 14 gün sonra randevu';

  @override
  String get actions => 'SEÇİMLERİN';

  @override
  String get history => 'Son gelişmeler';

  @override
  String get none => 'Henüz bir karar alınmadı.';

  @override
  String get submit => 'Görüşmeye gir';

  @override
  String get approved => 'Kurgusal sonuç: onay';

  @override
  String get moreDocuments => 'Kurgusal sonuç: ek belge istendi';

  @override
  String get appointmentOn => 'Randevu: gün';

  @override
  String get manager => 'Yöneticinin tepkisi, izin aldığın şu güne bağlı:';

  @override
  String get income => 'Yaşam giderleri sonrası aylık gelir';

  @override
  String get prepareEvent => 'Belgeler hazırlandı';

  @override
  String get overtimeEvent => 'Fazla mesai yapıldı';

  @override
  String get restEvent => 'Mola verildi';

  @override
  String get appointmentEvent => 'Erken randevu alındı';

  @override
  String get newGame => 'Yeni kariyer';

  @override
  String get language => 'English';

  @override
  String get ready => 'Randevun bugün. Zamanı ilerletmeden katıl.';

  @override
  String get result => 'Başvuru sonucu';

  @override
  String get slots => 'Kariyer kayıtları';

  @override
  String get slot => 'Kayıt';

  @override
  String get emptySlot => 'Boş kayıt';

  @override
  String get recovered => 'Önceki kayıt yedeği geri yüklendi.';

  @override
  String get storageError => 'Kayda erişilemedi. Mevcut oyun bellekte duruyor.';

  @override
  String get corruptSave =>
      'Bu kayıt ve yedeği okunamadı. Üzerlerine yazılmadı.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get startNew => 'Yeni kariyer başlat';

  @override
  String get confirmNew => 'Bu kaydın yerine yeni bir kariyer başlatılsın mı?';

  @override
  String get cancel => 'İptal';

  @override
  String get replace => 'Değiştir';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get saved => 'Otomatik kaydedildi';

  @override
  String get loadSlot => 'Kaydı aç';

  @override
  String get routeSelect => 'Hedef seç';

  @override
  String get routeDetails => 'Rota ayrıntıları';

  @override
  String get routeInfo => 'Kurgusal rota koşulları (0–100)';

  @override
  String get fee => 'Randevu ücreti';

  @override
  String get wait => 'Randevu bekleme';

  @override
  String get days => 'gün';

  @override
  String get density => 'Randevu yoğunluğu';

  @override
  String get complexity => 'Belge karmaşıklığı';

  @override
  String get costPressure => 'Masraf baskısı';

  @override
  String get access => 'Ulaşım erişimi';

  @override
  String get predictability => 'Öngörülebilirlik';

  @override
  String get variability => 'İşlem değişkenliği';

  @override
  String get capacity => 'Merkez kapasitesi';

  @override
  String get options => 'Seyahat seçenekleri';

  @override
  String get seasonality => 'Mevsimsel yoğunluk';

  @override
  String get stability => 'İdari istikrar';

  @override
  String get routeNotice =>
      'Bu sayılar kurgusal oyun dünyasına aittir; gerçek vize istatistiği değildir.';

  @override
  String get chooseRoute => 'Bu hedefi seç';

  @override
  String appointmentDynamic(int fee, int days) {
    return '−$fee € · −1 izin · $days gün sonra randevu';
  }

  @override
  String get nextJourney => 'Yeni rota seç';

  @override
  String get journeyEvent => 'Yeni yolculuk hedefi';

  @override
  String get characterSelect => 'Karakter seç';

  @override
  String get incomeLabel => 'Aylık gelir';

  @override
  String get expensesLabel => 'Aylık gider';

  @override
  String get eventTag => 'YENİ GELİŞME';

  @override
  String get eventWaiting => 'Zaman, bir seçim yapana kadar durur.';

  @override
  String get followUpHint => 'İlerleyen günlerde bir yansıması olacak.';

  @override
  String get appointmentShift => 'Randevu (gün)';

  @override
  String get noImmediateEffect => 'Anlık etkisi yok';

  @override
  String because(int day, String choice) {
    return '$day. günde “$choice” seçimini yapmıştın.';
  }

  @override
  String get focusEvent => 'İşe odaklanıldı';

  @override
  String get familyEvent => 'Aileyle zaman geçirildi';

  @override
  String get friendsEvent => 'Arkadaşlarla buluşuldu';

  @override
  String get supportEvent => 'Ailen destek gönderdi';

  @override
  String get raiseEvent => 'Zam aldın';

  @override
  String get warningEvent => 'Performans uyarısı aldın';

  @override
  String get paperEvent => 'Belge hazırlandı';

  @override
  String get rejected => 'Kurgusal sonuç: ret';

  @override
  String fileScore(int score) {
    return 'dosya $score/100';
  }

  @override
  String get howToPlay =>
      'Her gün bir iş yaparsın. Dosyanı tamamla, randevu al, randevu günü katıl. Zamanı aşağıdan ilerlet.';

  @override
  String get adviceEvent => 'Yeni bir gelişme var: yukarıdan bir seçim yap.';

  @override
  String get adviceAttend => 'Randevun bugün. Katıl!';

  @override
  String get advicePlan => 'Başvuru sonuçlandı. Yeni bir rota seç.';

  @override
  String get adviceRest => 'Enerjin çok düşük. Mola ver.';

  @override
  String get adviceEarn =>
      'Bütçe yetmiyor. Fazla mesai yap veya maaş gününü bekle.';

  @override
  String advicePrepare(String paper) {
    return 'Sıradaki belge: $paper.';
  }

  @override
  String get adviceTomorrow => 'Bugünlük hazırlık bitti. Sonraki güne geç.';

  @override
  String get adviceBook => 'Dosyan güçlü. Şimdi randevu al.';

  @override
  String get adviceWait => 'Her şey hazır. Randevu gününe ilerle.';

  @override
  String get nothingToPrepare => 'Şu an hazırlanabilecek belge yok';

  @override
  String get focus => 'İşine odaklan';

  @override
  String get focusDetail => '−10 enerji · +7 performans · +2 yönetici';

  @override
  String get familyTime => 'Aileye zaman ayır';

  @override
  String get familyDetail => '−30 € · −8 stres · aile bağı güçlenir';

  @override
  String get friendTime => 'Arkadaşlarla buluş';

  @override
  String get friendDetail => '−40 € · −10 stres · arkadaşlık güçlenir';

  @override
  String get fileStrength => 'Dosya gücü';

  @override
  String thresholds(int approve, int retry) {
    return '$approve+ güçlü dosya · $retry+ ek belge hakkı · altı ret riski';
  }

  @override
  String fileNote(int value) {
    return 'Olayların etkisi: $value';
  }

  @override
  String onAppointmentDay(int value) {
    return 'Randevu günündeki tahmini güç: $value/100';
  }

  @override
  String get paperMissing => 'Eksik';

  @override
  String get paperExpired => 'Süresi doldu';

  @override
  String paperValid(int day) {
    return 'Hazır · $day. güne kadar geçerli';
  }

  @override
  String paperLapses(int day) {
    return 'Randevudan önce doluyor (gün $day)';
  }

  @override
  String validFor(int days) {
    return '$days gün geçerli';
  }

  @override
  String get prepareShort => 'Hazırla';

  @override
  String get actedToday =>
      'Bugünkü işini yaptın. Yeni gün için zamanı ilerlet.';

  @override
  String get payday => 'Maaş günü';

  @override
  String get reviewDay => 'İş değerlendirmesi';

  @override
  String get appointmentShort => 'Başvuru randevusu';

  @override
  String expiresEntry(String paper) {
    return 'Süresi doluyor: $paper';
  }

  @override
  String get managerPending => 'Yönetici izin konusunu açacak';

  @override
  String choicePending(String choice) {
    return '“$choice” seçiminin yansıması';
  }

  @override
  String get nextFourWeeks => 'Önündeki dört hafta';

  @override
  String get upcoming => 'Yaklaşanlar';

  @override
  String get approvalsCount => 'Onaylanan yolculuk';

  @override
  String get skills => 'Beceriler';

  @override
  String get workAndTies => 'İş ve ilişkiler';

  @override
  String get performance => 'İş performansı';

  @override
  String get performanceHint =>
      '70+ ve iyi yönetici ilişkisi 60 günde bir zam getirir.';

  @override
  String get relationshipHint => 'Zam için en az 60 gerekir.';

  @override
  String get familyTie => 'Aile';

  @override
  String get familyHint => '75+ olursa maaş gününde destek gelir.';

  @override
  String get friendTie => 'Arkadaşlar';

  @override
  String get friendHint => '75+ olursa konaklama yarı fiyat.';

  @override
  String get milestones => 'Başarımlar';

  @override
  String get goalFirstPaper => 'İlk belgeni hazırla';

  @override
  String get goalFullFile => 'Dosyayı 100\'e ulaştır';

  @override
  String get goalFirstApproval => 'İlk onayını al';

  @override
  String get goalRaise => 'Zam al';

  @override
  String get goalTies => 'Aile ve arkadaşlık 80+';

  @override
  String goalTraveller(int count) {
    return '$count onaylı yolculuk';
  }

  @override
  String get createCharacter => 'Karakterini düzenle';

  @override
  String get startCareer => 'Kariyere başla';

  @override
  String get characterName => 'İsim';

  @override
  String get appearance => 'Görünüm';

  @override
  String get lookSkin => 'Ten';

  @override
  String get lookHair => 'Saç';

  @override
  String get lookHairColor => 'Saç rengi';

  @override
  String get lookEyes => 'Göz rengi';

  @override
  String get lookGlasses => 'Gözlük';

  @override
  String get lookOutfit => 'Kıyafet';

  @override
  String pointsLeft(int count) {
    return '$count puan kaldı';
  }

  @override
  String get organisation => 'Organizasyon';

  @override
  String get organisationHint => 'Belge hazırlamak daha az enerji ister.';

  @override
  String get communication => 'İletişim';

  @override
  String get communicationHint =>
      'Bağlar hızlı güçlenir, izin tepkisi hafifler.';

  @override
  String get stamina => 'Dayanıklılık';

  @override
  String get staminaHint => 'Mola daha çok enerji verir.';

  @override
  String get tabOverview => 'Genel';

  @override
  String get tabFiles => 'Belgeler';

  @override
  String get tabCalendar => 'Takvim';

  @override
  String get tabLife => 'Karakter';

  @override
  String get skip => 'Sonraki önemli gün';

  @override
  String get dayShort => '+1 gün';

  @override
  String get weekShort => '+1 hafta';

  @override
  String get familyEffect => 'Aile';

  @override
  String get friendEffect => 'Arkadaşlık';

  @override
  String costLine(int cost, int energy) {
    return '−$cost € · −$energy enerji';
  }

  @override
  String get difficulty => 'Zorluk';

  @override
  String get relaxed => 'Rahat';

  @override
  String get balanced => 'Dengeli';

  @override
  String get realistic => 'Gerçekçi';

  @override
  String get relaxedHint =>
      'Bir belge eksikse de onay çıkabilir. Birikimin tam, izin bol, randevu erken gelir, belgeler uzun süre geçerli.';

  @override
  String get balancedHint =>
      'Yüksek şans için dosyanın neredeyse tamamı gerekir. Daha az birikim, biraz daha pahalı hayat.';

  @override
  String get realisticHint =>
      'Eksiksiz dosya, az birikim, yakın randevu, kısa süreli belgeler ve sık olaylar. Yalnızca kurgusal oyun zorluğudur; gerçek vize sonucunu tahmin etmez.';

  @override
  String get officer => 'Görevli';

  @override
  String questionNumber(int current, int total) {
    return 'Soru $current/$total';
  }

  @override
  String get contradicts => 'Dosyanla çelişiyor';

  @override
  String get interviewNote =>
      'Kurgusal bir görüşme. Cevapların dosyan ve geçmişinle tutarlı olsun.';

  @override
  String resultBreakdown(int file, int lost) {
    return 'Dosya $file · görüşme −$lost';
  }

  @override
  String get continueLabel => 'Devam';

  @override
  String get interviewEvent => 'Görüşme';

  @override
  String planTrip(String city) {
    return 'Yolculuğunu planla: $city';
  }

  @override
  String get departure => 'Gidiş';

  @override
  String inDays(int days) {
    return '$days gün sonra';
  }

  @override
  String get tripLength => 'Süre';

  @override
  String dayCount(int days) {
    return '$days gün';
  }

  @override
  String get flight => 'Uçuş';

  @override
  String get direct => 'Aktarmasız';

  @override
  String get connecting => 'Aktarmalı';

  @override
  String get stay => 'Konaklama';

  @override
  String get hostel => 'Hostel';

  @override
  String get hotel => 'Otel';

  @override
  String get friendsHome => 'Arkadaş evi';

  @override
  String tripCost(int price, int days) {
    return 'Toplam $price € · $days gün izin';
  }

  @override
  String needLeave(int days) {
    return '$days gün iznin olmalı.';
  }

  @override
  String get needFriend => 'Bunun için arkadaşlık bağın en az 75 olmalı.';

  @override
  String get needMoney => 'Bütçen yetmiyor. Fazla mesai yapabilirsin.';

  @override
  String get book => 'Bileti ve odayı ayırt';

  @override
  String get tripNote =>
      'Fiyatlar kurgusaldır. Yolculuk isteğe bağlıdır; yeni rota seçersen bu onay kullanılmadan kalır.';

  @override
  String tripBooked(int day) {
    return 'Biletin hazır: gidiş gün $day.';
  }

  @override
  String momentNumber(int current, int total) {
    return 'An $current/$total';
  }

  @override
  String get tripDone => 'Yolculuk tamamlandı';

  @override
  String get bookingEvent => 'Uçuş ve konaklama ayırtıldı';

  @override
  String get adviceTravel => 'Yoldasın. Yukarıdaki anı yaşa.';

  @override
  String get firstTrip => 'İlk yolculuğunu tamamla';

  @override
  String get adviceTrip =>
      'Onayın hazır. Yolculuğunu planla ya da yeni rota seç.';

  @override
  String get tabPeople => 'Çevre';

  @override
  String get people => 'Çevrendekiler';

  @override
  String get wantsToTalk => 'Konuşmak ister';

  @override
  String talkAgain(int days) {
    return '$days gün sonra yeniden konuşabilirsin.';
  }

  @override
  String get news => 'Haberler';

  @override
  String newsDay(int day) {
    return 'Gün $day';
  }

  @override
  String get inEffect => 'şu an geçerli';

  @override
  String get newsNote => 'Haberler kurgusaldır ve yalnızca oyunu etkiler.';

  @override
  String get talkEvent => 'Sohbet';

  @override
  String adviceNoLeave(int day) {
    return 'İznin bitti. Yıllık izin $day. günde yenilenecek; o güne kadar randevu alamazsın.';
  }

  @override
  String newYearEvent(int days) {
    return 'Yeni yıl: $days gün yıllık izin';
  }

  @override
  String get leaveRenews => 'Yıllık izin yenilenir';

  @override
  String career(int year) {
    return 'Kariyer · $year. yıl';
  }

  @override
  String cityGoal(int done, int target) {
    return 'Yıl sonu hedefi: $done/$target şehir';
  }

  @override
  String get careerNote =>
      'Üç yılda beş farklı şehri gör. Yolculuk yıllık izin harcar; hangi rotaya ne zaman gideceğini planla.';

  @override
  String get careerWon => 'Kariyer tamamlandı: beş farklı şehri gördün.';

  @override
  String careerEnded(int done) {
    return 'Üç yıl doldu: $done/5 şehir. İstersen oynamaya devam edebilir ya da yeni kariyer açabilirsin.';
  }

  @override
  String get visited => 'Gidildi';

  @override
  String get helpTitle => 'Ayarlar, yardım ve gizlilik';

  @override
  String get howTitle => 'Nasıl oynanır';

  @override
  String get howBody =>
      'Amaç vize almak. Her gün bir iş yaparsın; her hamle vize şansını artırır ya da azaltır. Rotanın belgelerini süreleri dolmadan hazırla, randevu al ve görüşmede dosyanla tutarlı cevap ver. Karar, ekranda gördüğün şansa göre çıkar. Onay alınca yolculuğunu planla. Üç yılda beş şehri görmeye çalış; her yolculuk yıllık izninden düşer.';

  @override
  String get aboutTitle => 'Hakkında';

  @override
  String get aboutBody =>
      'Vize Peşinde Simülatör kurgusal bir yaşam ve başvuru oyunudur. Ülkeler için kullanılan ücretler, süreler, sorular ve sonuçlar kurgudur; gerçek vize kurallarını, istatistiklerini veya sonuçlarını göstermez. Gerçek bir başvuru için resmi kaynaklara bak.';

  @override
  String get privacyTitle => 'Gizlilik';

  @override
  String get privacyBody =>
      'Hesap yok. Oyuna girdiğin bilgiler, karakter adın ve kayıtların yalnızca bu cihazda saklanır; uygulamayı ya da site verilerini silersen kayıtlar da silinir. iPhone ve iPad\'de küçük banner reklamlar ve istersen izleyebileceğin ödüllü videolar için Google\'ın reklam hizmeti kullanılır; bu hizmet cihaz ve kullanım bilgisi toplayabilir. Kişiselleştirilmiş reklam istenmez. Premium satın alırsan ödeme Apple üzerinden yapılır ve reklam gösterilmez.';

  @override
  String get licences => 'Açık kaynak lisansları';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get stampApproved => 'ONAY';

  @override
  String get stampMore => 'EKSİK';

  @override
  String get stampRejected => 'RET';

  @override
  String get lookFacial => 'Bıyık / sakal';

  @override
  String get startStrain => 'Başlangıç zorluğu';

  @override
  String get talkLater => 'Önce önündeki işi bitir.';

  @override
  String get lookBuild => 'Vücut yapısı';

  @override
  String get tutorialWelcome => 'Hoş geldin!';

  @override
  String get tutorialWelcomeBody =>
      'Ben Nur. Hedefin üç yılda beş şehir. Her gün bir iş yaparsın; istersen ilk adımları birlikte atalım.';

  @override
  String get tutorialStart => 'Başlayalım';

  @override
  String get tutorialPrepare => 'İlk adım: belge';

  @override
  String get tutorialPrepareBody =>
      'Aşağı kaydırıp “Belgeleri hazırla” kartına dokun. Belgeler sekmesinden de hazırlayabilirsin.';

  @override
  String get tutorialAdvance => 'Zaman sende';

  @override
  String get tutorialAdvanceBody =>
      'Bugünkü işini yaptın. Alttaki “+1 gün” ile yarına geç.';

  @override
  String get tutorialFiles => 'Dosyanı gör';

  @override
  String get tutorialFilesBody =>
      'Belgeler sekmesini aç: nelerin eksik olduğunu ve ne zaman geçersizleşeceğini görürsün.';

  @override
  String get tutorialBook => 'Randevu ve görüşme';

  @override
  String get tutorialBookBody =>
      'Dosyan güçlenince randevu al. Randevu günü görüşmeye gir; cevapların dosyanla tutarlı olsun.';

  @override
  String get tutorialDone => 'Anladım';

  @override
  String get tutorialSkip => 'Atla';

  @override
  String get tutorialAgain => 'Öğreticiyi yeniden göster';

  @override
  String get music => 'Müzik';

  @override
  String get papersNeeded => 'Gerekli belgeler';

  @override
  String get yourRecord => 'Senin geçmişin';

  @override
  String get noApplications => 'Bu ülke için henüz bir görüşme sonucun yok.';

  @override
  String get visitedCity => 'Bu şehri ziyaret ettin.';

  @override
  String get feeTrend => 'Randevu ücreti seyri';

  @override
  String get waitTrend => 'Randevu bekleme seyri (gün)';

  @override
  String get historyCharts => 'Geçmiş grafikleri';

  @override
  String get chartEmpty => 'Grafik için biraz zaman geçmesi gerekiyor.';

  @override
  String chartPoint(int day, String value) {
    return 'Gün $day: $value';
  }

  @override
  String get stampReady => 'TAMAM';

  @override
  String get stampMissing => 'YOK';

  @override
  String get stampExpired => 'GEÇTİ';

  @override
  String get stampDue => 'DİKKAT';

  @override
  String get visaChance => 'Vize şansı';

  @override
  String get chanceNote =>
      'Kurgusal oyun ihtimali; gerçek bir sonucu göstermez.';

  @override
  String get factorCountry => 'Ülke koşulları';

  @override
  String get factorSavings => 'Birikim';

  @override
  String get factorSurplus => 'Aylık artan para';

  @override
  String get factorWork => 'İş performansı';

  @override
  String get factorRecord => 'Başvuru geçmişi';

  @override
  String get chanceByCountry => 'Ülkelere göre şansın';

  @override
  String get chanceByCountryNote =>
      'Eksiksiz bir dosyayla, bugünkü durumuna göre.';

  @override
  String withFullFile(int value) {
    return 'Tam dosyayla %$value';
  }

  @override
  String chancePercent(int value) {
    return '%$value';
  }

  @override
  String get factorCondition => 'Rota şartı';

  @override
  String get factorProfession => 'Meslek durumu';

  @override
  String get factorSeniority => 'İş kıdemi';

  @override
  String get routeCondition => 'Bu rotanın şartı';

  @override
  String get conditionMet => 'Sağlanıyor';

  @override
  String get conditionMissed => 'Sağlanmıyor';

  @override
  String get conditionCushion => 'Randevu ücretinin en az beş katı birikim.';

  @override
  String get conditionSteady =>
      'En az 24 aydır aynı işte olmak; öğrenciysen güçlü aile desteği (60+).';

  @override
  String get conditionFreshBank => 'Son 14 gün içinde alınmış hesap dökümü.';

  @override
  String get conditionCleanRecord =>
      'Hiç ret almamış olmak ve düzenli bir dosya (Organizasyon 2+).';

  @override
  String get conditionHomeTies => 'Dönüş için güçlü aile bağı (60+).';

  @override
  String get employmentSalaried => 'Maaşlı';

  @override
  String get employmentOwner => 'Kendi işi';

  @override
  String get employmentStudent => 'Öğrenci';

  @override
  String tenureLine(String kind, int months) {
    return '$kind · $months aydır';
  }

  @override
  String get professionSalaried => 'Maaşlı: kıdem arttıkça şans artar.';

  @override
  String get professionOwner => 'Kendi işi: birikim ve işin yaşı önemli.';

  @override
  String get professionStudent => 'Öğrenci: aile desteği önemli.';

  @override
  String get conditionRested => 'En az 6 gün kullanılmamış yıllık izin.';

  @override
  String get conditionTravelled => 'Daha önce en az bir onaylanmış başvuru.';

  @override
  String get fictionNotice =>
      'Bu tamamen kurgu bir oyundur. Gerçek vize başvuruları hakkında hiçbir bilgi vermez: ülkelerin kuralları, ücretleri ve yüzdeleri kurgudur, gerçek bir sonucu tahmin etmez.';

  @override
  String get fictionAccept => 'Anladım, başla';

  @override
  String careerLine(String place, int day) {
    return '$place · $day. gün';
  }

  @override
  String get openEnvelope => 'Zarfı aç';

  @override
  String get envelopeArrived => 'Pasaportun geri geldi.';

  @override
  String get verdictApproved => 'Vizen onaylandı!';

  @override
  String get verdictMore => 'Ek belge istendi';

  @override
  String get verdictRejected => 'Bu sefer olmadı';

  @override
  String letterGreeting(String name) {
    return 'Sayın $name,';
  }

  @override
  String get letterApproved =>
      'Başvurun onaylandı. Vize sayfan pasaportuna işlendi. İyi yolculuklar.';

  @override
  String get letterMore =>
      'Dosyan şu haliyle karar vermeye yetmedi. Eksikleri tamamlayıp yeni bir randevu alabilirsin.';

  @override
  String get letterRejected =>
      'Başvurun bu kez onaylanmadı. Dosyanı güçlendirdikten sonra yeniden başvurabilirsin.';

  @override
  String chanceAtDecision(int value) {
    return 'Karar anındaki şansın %$value';
  }

  @override
  String get toImprove => 'Dosyanı güçlendirmek için';

  @override
  String get noWeakness =>
      'Dosyanda açık bir zayıflık yoktu; bu sefer şans yaver gitmedi.';

  @override
  String get weakPapers => 'Eksik ya da süresi dolmuş belgeleri hazırla.';

  @override
  String get weakContradiction =>
      'Görüşmede dosyanla tutarlı ve net cevap ver.';

  @override
  String get weakSavings =>
      'Birikimini artır: en az dört randevu ücreti kadar olsun.';

  @override
  String get weakWork => 'İş performansını toparla.';

  @override
  String get stepPapers => 'Dosya';

  @override
  String get stepBooked => 'Randevu';

  @override
  String get stepInterview => 'Görüşme';

  @override
  String get stepDecision => 'Karar';

  @override
  String get stepTrip => 'Yolculuk';

  @override
  String get visaType => 'Vize türü';

  @override
  String get visaTourist => 'Turist';

  @override
  String get visaBusiness => 'İş';

  @override
  String get visaFamily => 'Aile ziyareti';

  @override
  String get visaStudy => 'Öğrenci';

  @override
  String get visaTouristHint => 'Rotanın olağan belgeleri.';

  @override
  String get visaBusinessHint =>
      'Davet mektubu gerekir; iş performansı 60+ olmalı.';

  @override
  String get visaFamilyHint =>
      'Konaklama yerine davet mektubu; aile bağı 60+ olmalı.';

  @override
  String get visaStudyHint =>
      'Kabul mektubu (davet) gerekir; öğrenci olmayanın şansı düşer.';

  @override
  String get visaLocked => 'Randevu alındıktan sonra tür değişmez.';

  @override
  String get factorPurpose => 'Gidiş amacı';

  @override
  String get weakPurpose =>
      'Gidiş amacını destekleyemiyorsun: türünü değiştir ya da şartını sağla.';

  @override
  String get crossroads => 'Yol ayrımı';

  @override
  String get crossroadsBody => 'Her karar yeni bir yol açar. Buradan nereye?';

  @override
  String get pathAppeal => 'İtiraz et';

  @override
  String pathAppealHint(int fee, int days, int chance) {
    return '$fee € · $days gün sonra yanıt · şansın %$chance';
  }

  @override
  String get pathRetry => 'Dosyayı güçlendir';

  @override
  String get pathRetryHint => 'Belgelerine dön, sonra yeni randevu al.';

  @override
  String get pathCountry => 'Başka ülke dene';

  @override
  String get pathCountryHint =>
      'Geçmişin seninle gelir; rota belgeleri yenilenir.';

  @override
  String appealPending(int day) {
    return 'İtirazın inceleniyor: yanıt $day. günde.';
  }

  @override
  String get appealEvent => 'İtiraz gönderildi';

  @override
  String get appealLostEvent => 'İtiraz reddedildi';

  @override
  String visaChosen(String type) {
    return 'Vize türü seçildi: $type';
  }

  @override
  String get careerPath => 'Kariyer yolun';

  @override
  String get careerPathEmpty => 'İlk büyük kararın burada görünecek.';

  @override
  String get passportPages => 'Pasaport damgaları';

  @override
  String get passportEmpty => 'Henüz damga yok. İlk vizen buraya basılacak.';

  @override
  String get stampVisa => 'VİZE';

  @override
  String get stampEntry => 'GİRİŞ';

  @override
  String money(String amount) {
    return '$amount €';
  }

  @override
  String get splashTagline => 'Her karar yeni bir yol açar.';

  @override
  String get reviewTitle => 'Başvurun inceleniyor';

  @override
  String get reviewAppealTitle => 'İtirazın inceleniyor';

  @override
  String get reviewStory => 'Oyun içi süre';

  @override
  String reviewStoryDays(int days) {
    return '$days gün';
  }

  @override
  String get reviewReal => 'Gerçek bekleme';

  @override
  String get reviewNote =>
      'Bu sırada oynamaya devam edebilirsin; uygulama kapalıyken de süre işler. Süreyi kısaltan video isteğe bağlıdır.';

  @override
  String get reviewReady => 'Karar hazır.';

  @override
  String boostAd(String time) {
    return 'Video izle: −$time';
  }

  @override
  String boostNote(int left) {
    return 'Yalnızca süreyi kısaltır, sonucu değiştirmez. Kalan hak: $left.';
  }

  @override
  String get remindMe => 'Hazır olunca haber ver';

  @override
  String get reminderSet => 'Bildirim kuruldu';

  @override
  String get reminderRefused =>
      'Bildirim izni yok. Telefon ayarlarından açabilirsin.';

  @override
  String get reminderTitle => 'Vakti geldi';

  @override
  String get reminderBody => 'Kararın seni bekliyor.';

  @override
  String get whatsNew => 'Yenilikler';

  @override
  String get whatsNewBody =>
      '• Vize türleri: turist, iş, aile ziyareti, öğrenci\n• Ret sonrası yol ayrımı ve itiraz\n• Pasaport damgaları ve kariyer yolu\n• Kararlar artık gerçek zamanla bekliyor\n• Yeni açılış, sade tasarım ve euro';

  @override
  String get offlineTitle => 'İnternet bağlantısı gerekli';

  @override
  String get offlineBody =>
      'Vize Peşinde Simülatör reklamlarla ücretsiz; oynamak için internete bağlan. İlerlemen kayıtlı.';

  @override
  String get adviceReview =>
      'Kararın yolda. Beklerken başka işlerine bakabilirsin.';

  @override
  String get splashPassport => 'PASAPORT';

  @override
  String get splashStamp => 'ONAY';

  @override
  String showAll(int count) {
    return 'Tümünü göster ($count)';
  }

  @override
  String get noteDay => 'Takvim beklemiyor.';

  @override
  String get noteMoneyLow => 'Cüzdan diyette.';

  @override
  String get noteMoneyMid => 'İdare eder.';

  @override
  String get noteMoneyHigh => 'Cüzdanın keyfi yerinde.';

  @override
  String get noteEnergyLow => 'Pil bitmek üzere.';

  @override
  String get noteEnergyMid => 'Bir çay iyi gider.';

  @override
  String get noteEnergyHigh => 'Turp gibisin.';

  @override
  String get noteStressHigh => 'Rüyanda evrak görüyorsun.';

  @override
  String get noteStressMid => 'Azıcık gerginsin.';

  @override
  String get noteStressLow => 'Keyfine diyecek yok.';

  @override
  String get noteLeaveNone => 'Patron kapıda bekliyor.';

  @override
  String get noteLeaveFew => 'İdareli kullan.';

  @override
  String get noteLeaveMany => 'Tatil kokusu var.';

  @override
  String get bagCalm => 'Ben hazırım, tekerleklerim yağlı.';

  @override
  String get bagHappy => 'Bu gidişle beni de götüreceksin!';

  @override
  String get bagWorried => 'Derin nefes. Fermuarım bile gerildi.';

  @override
  String get bagTired => 'Sen uyu, evraklara ben bakarım. Bakamam ama olsun.';

  @override
  String get bagSurprised => 'Eyvah, bir şeyler oluyor!';

  @override
  String get premiumTitle => 'Premium';

  @override
  String get premiumBody =>
      'Tek seferlik satın alma. Hiç reklam çıkmaz, bekleme süresini video izlemeden kısaltırsın. Sonuçlar değişmez.';

  @override
  String premiumBuy(String price) {
    return 'Premium al · $price';
  }

  @override
  String get premiumRestore => 'Satın alımı geri yükle';

  @override
  String get premiumOn => 'Premium açık. Reklam yok.';

  @override
  String get premiumFailed => 'Satın alma tamamlanmadı.';

  @override
  String get premiumNothing => 'Geri yüklenecek bir satın alma bulunamadı.';

  @override
  String get premiumLink => 'Reklamsız oyna';

  @override
  String boostPremium(String time) {
    return 'Hızlandır: −$time';
  }

  @override
  String get adPrivacy => 'Reklam gizlilik seçenekleri';

  @override
  String get securityTitle => 'Güvenlik';

  @override
  String get securityBody =>
      'Uygulama hesap ya da şifre istemez. Oyun kayıtların için bize ait bir sunucu yoktur; kayıtlar bu cihazda durur. Premium ödemesini Apple alır, kart bilgin uygulamaya gelmez.';

  @override
  String get supportTitle => 'Destek';

  @override
  String get supportBody =>
      'Sorun ya da öneri için bize yaz: gulceduruko@gmail.com. Cihaz modelini ve ne olduğunu kısaca anlat. Satın alımın görünmüyorsa bu ekrandaki “Satın alımı geri yükle” düğmesini kullan.';

  @override
  String get openPrivacyPage => 'Gizlilik ve destek sayfasını aç';

  @override
  String get pageFailed => 'Sayfa açılamadı.';
}
