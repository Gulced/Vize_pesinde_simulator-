// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Vize Peşinde';

  @override
  String get subtitle => 'Hareket hâlinde bir hayat';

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
  String get documents => 'Belgeler';

  @override
  String get relationship => 'Yönetici ilişkisi';

  @override
  String get leave => 'İzin günü';

  @override
  String get destination => 'SIRADAKİ DURAK';

  @override
  String get destinationName => 'İtalya · Roma';

  @override
  String get goal => 'İlk yolculuğuna hazırlan';

  @override
  String get prepare => 'Belgeleri hazırla';

  @override
  String get prepareDetail => '−100 bütçe · −10 enerji · +25 hazırlık';

  @override
  String get overtime => 'Fazla mesai yap';

  @override
  String get overtimeDetail => '+180 bütçe · −15 enerji · +8 stres';

  @override
  String get rest => 'Mola ver';

  @override
  String get restDetail => '+20 enerji · −10 stres';

  @override
  String get appointment => 'Erken randevu al';

  @override
  String get appointmentDetail => '−250 bütçe · −1 izin · 14 gün sonra randevu';

  @override
  String get actions => 'SEÇİMLERİN';

  @override
  String get advance => 'Bir gün ilerle';

  @override
  String get week => 'Bir hafta ilerle';

  @override
  String get history => 'Son gelişmeler';

  @override
  String get none => 'Henüz bir karar alınmadı.';

  @override
  String get submit => 'Randevuya katıl';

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
  String get intro =>
      'Her seçimin bir izi var. Hazırlan, zaman yarat ve sonuçları takip et.';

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
    return '−$fee bütçe · −1 izin · $days gün sonra randevu';
  }

  @override
  String get nextJourney => 'Yeni bir yolculuk planla';

  @override
  String get journeyEvent => 'Yeni yolculuk hedefi';

  @override
  String get characterSelect => 'Karakter seç';

  @override
  String get incomeLabel => 'Aylık gelir';

  @override
  String get expensesLabel => 'Aylık gider';

  @override
  String get characterLabel => 'Karakter';

  @override
  String get characterOrigin => 'Yaşadığı ülke';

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
}
