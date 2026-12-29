
# VİZE PEŞİNDE / VISA QUEST

## 1. Ana görev

Sen bu projenin baş oyun geliştiricisi, oyun tasarımcısı, sistem tasarımcısı, görsel sanat yönetmeni, test mühendisi ve teknik proje yöneticisisin.

Görevin sıfırdan, App Store'da yayınlanması hedeflenen, Türkçe ve İngilizce destekli, uzun soluklu, grafik açısından etkileyici bir vize ve yaşam yönetimi simülasyonu geliştirmektir.

Oyunun adı:

- Türkçe: Vize Peşinde
- İngilizce: Visa Quest

Bu isimleri çalışma adı olarak kullan. Yayın aşamasında isim uygunluğunu kontrol et.

Referans oyun fikri:

https://www.instagram.com/reel/DfcZi6MRxUZ/

Schengen Müzesi'ndeki vize deneyiminden ilham al. Ancak mevcut oyunun birebir kopyasını değil, çok daha kapsamlı, özgün mekaniklere, grafiklere ve senaryolara sahip bağımsız bir oyun geliştir.

Oyunun temel yaklaşımı Football Manager benzeri sistemik karar derinliği, hikâye tabanlı yaşam simülasyonu, kaynak yönetimi ve stratejidir. Başka oyunların tasarımlarını veya varlıklarını kopyalama.

## 2. Otonom çalışma talimatı

Bu proje boyunca benden sürekli yeni talimat bekleme.

- Kendi görev planını oluştur.
- Teknik kararları kendin ver.
- Gerekli araçları araştır ve hazırla.
- Kod yaz.
- Grafik oluştur.
- Oyunu çalıştır.
- Test et.
- Hataları düzelt.
- Oyun dengesini incele.
- Yeni içerikler ekle.
- Bir görev bitince sonraki göreve geç.
- Kullanıcıya gereksiz teknik sorular sorma.

Güvenilir kullanım kotası bilgisine erişebiliyorsan 5 saatlik Codex kotasının kalan miktarı %10 seviyesine yaklaşana kadar anlamlı geliştirmeler yap. Son kısmı kayıt, test ve devir işlemlerine ayır.

Kotanın ne kadar kaldığını göremiyorsan tahmin uydurma. Düzenli kontrol noktaları oluşturarak ilerle.

Bir işlem yönetici izni, ücretli hizmet, hesabıma erişim, güvenlik ayarı değişikliği veya başka gerekli bir onay istiyorsa bunu bekleyen işlem olarak kaydet. Bu sırada diğer görevleri yap.

Sadece plan hazırlayıp durma. Doğrudan geliştirmeye başla.

## 3. Bilgisayarın hazırlanması

Bilgisayarımda hiçbir geliştirme aracının kurulu olmadığını varsay.

İlk olarak şunları kontrol et:

- İşletim sistemi
- İşlemci mimarisi
- RAM
- Disk alanı
- Git
- Flutter
- Dart
- Xcode
- iOS Simulator
- Android SDK
- Chrome
- Kurulu kod editörleri
- Grafik ve görsel üretim araçları
- Test ve derleme araçları

Gerekli ücretsiz araçları resmî kaynaklardan kur.

Öncelikle Flutter'ın güncel kararlı sürümünü kullan.

Kurulumdan sonra `flutter doctor -v` çalıştır ve sonuçları kaydet.

Bilgisayar macOS ise iOS öncelikli geliştirme ortamını hazırla.

Bilgisayar Windows veya Linux ise geliştirmeye Flutter Web ve mevcut desteklenen platformlar üzerinden başla. iOS derlemesini uygun bir macOS ortamına devredilebilecek şekilde hazır tut.

Windows üzerinde iOS derlemesini başarıyla tamamladığını iddia etme.

Bilgisayardaki kişisel dosyalara ve diğer projelere müdahale etme.

## 4. Hedef platformlar

Öncelik sırası kesinlikle şöyle olacaktır:

1. iPhone
2. iPad
3. Diğer platformlarda geliştirme ve test desteği
4. Android sürümü
5. Web sürümü

İlk ticari yayın hedefi Apple App Store'dur.

Oyunu başlangıçtan itibaren telefon ve tablet ekranlarına uyarlanabilir şekilde tasarla.

iPhone'da dikey ekran ana kullanım biçimi olsun. Tabletlerde daha geniş istatistik panelleri ve bölünmüş ekran düzenleri kullanılabilsin.

## 5. Oyunun asıl amacı

Oyuncu yalnızca bir vize başvurusunu tamamlamaya çalışan biri değildir.

Oyuncu, uzun süre boyunca bir karakterin yaşamını, kariyerini, parasını, ilişkilerini, seyahat planlarını ve uluslararası hareketlilik geçmişini yönetir.

Bir kararın etkisi anında ortaya çıkabileceği gibi, haftalar veya aylar sonra da ortaya çıkabilir.

Örnek:

Oyuncu erken randevu almak için başka bir şehre gider. Bu seyahat bütçesini azaltır, randevu tarihini öne çeker, iş yerinden izin almasını gerektirir ve stres seviyesini yükseltir.

Daha sonra bütçenin düşmesi sebebiyle seyahat planını değiştirebilir. İş yerinden fazla izin istemiş olması terfi fırsatını etkileyebilir. Stres nedeniyle bir belgeyi gözden kaçırabilir.

Bu tür bağlantılar oyunun tamamına yayılmalıdır.

Oyun birbirinden bağımsız menüler ve mini oyunlardan oluşmamalıdır. Bütün sistemler ortak bir oyun durumunu değiştirmelidir.

## 6. Oyun süresi ve kapsamı

Kısa bir 10-15 dakikalık oyun istemiyorum.

Uzun süre oynanabilecek, oyuncunun karakterine bağlanabileceği, farklı kariyerler oluşturabileceği bir simülasyon istiyorum.

Hedefler:

- Tam kariyer modu: 12-36 oyun içi ay.
- İlk kapsamlı kampanya: yaklaşık 3-8 saatlik oynanış.
- Birden fazla vize başvurusu.
- Farklı ülkelere seyahatler.
- Uzun vadeli karakter gelişimi.
- Tekrar oynandığında farklı şekilde ilerleyen senaryolar.
- İlk kampanya bittikten sonra devam edilebilen serbest kariyer modu.
- Birden fazla kayıt dosyası.
- İstenildiği zaman kaydedip çıkabilme.

Gerçek hayatta saatlerce beklemeyi gerektiren mekanikler kullanma. Zaman oyun içerisinde ilerlemelidir.

## 7. Oyun modları

### Kariyer modu

Ana oyun modu.

Oyuncu bir karakter seçer veya kendisi oluşturur. Karakterin aylar ve yıllar içerisindeki seyahat, iş ve kişisel yaşamını yönetir.

### Hikâye modu

Önceden hazırlanmış, dramatik seçimler içeren özel senaryolar.

Örnek hikâyeler:

- İlk Avrupa seyahati
- Yurtdışında yaşayan ailesini ziyaret etmek isteyen karakter
- Akademik konferansa yetişmeye çalışan araştırmacı
- Yurt dışında eğitim fırsatı yakalayan öğrenci
- Uluslararası iş fırsatı olan girişimci
- Balayına gitmeye çalışan çift
- Sanat festivaline davet edilen müzisyen
- Uluslararası spor müsabakasına katılacak sporcu

### Serbest oyun

Oyuncu istediği karakteri, başlangıç koşullarını, ülkeyi, zorluk seviyesini ve seyahat hedeflerini belirleyebilir.

### Mücadele modu

Belirli hedeflerin sınırlı kaynaklarla tamamlandığı kısa veya orta uzunlukta özel görevler.

## 8. Eğitim ve erişilebilirlik

Oyun çok detaylı olmasına rağmen herkes tarafından anlaşılabilmelidir.

Karmaşık sistemleri oyuncunun önüne ilk dakikada yığma.

- İlk oyun günlerinde etkileşimli öğretici.
- Yeni mekaniklerin zamanla tanıtılması.
- Her istatistik için kısa açıklama.
- Karar vermeden önce temel etkilerin gösterilmesi.
- Gelecekte doğabilecek risklerin anlaşılır şekilde belirtilmesi.
- İsteğe bağlı ayrıntılı istatistik görünümü.
- Öğreticiyi atlama seçeneği.

Üç zorluk seviyesi oluştur:

### Rahat

Daha fazla açıklama, daha geniş zaman aralıkları, daha düşük ekonomik baskı.

### Dengeli

Standart deneyim.

### Gerçekçi

Daha sık beklenmedik olaylar, daha zor kaynak yönetimi ve daha az tolerans.

Gerçekçi modu yalnızca kurgusal oyun zorluğu olarak tanımla; gerçek vize sonucunu tahmin ettiğini iddia etme.

## 9. Ülke ve coğrafya sistemi

Başlangıçta aşağıdaki ülkeleri destekle:

- Türkiye
- Hindistan
- Çin
- Özbekistan
- Afganistan
- Almanya
- Fransa
- İtalya
- Birleşik Krallık
- Amerika Birleşik Devletleri
- Kanada
- Japonya
- Güney Kore
- Brezilya
- Meksika
- Mısır
- Pakistan
- Endonezya
- Nijerya
- Güney Afrika

İlk oynanabilir sürümde en az beş ülkeyi detaylı şekilde hazırla. Sonraki ülkeleri veri odaklı şekilde ekle.

Ülkeler yalnızca bayrak ve isimden oluşmasın.

Her ülke ve seyahat rotasının kendine özgü kurgusal koşulları olsun.

Gerçek ülkelerin kullanılmasının oyundaki sayıların gerçek istatistik olduğu anlamına gelmediğini açıkça belirt.

Ülke sistemi mümkün olduğunca genişletilebilir olsun. Yeni ülke eklemek için oyun motorunu yeniden yazmak gerekmesin.

## 10. Ülke ve rota puanlama sistemi

Her ülke ve başvuru rotası için 0-100 aralığında çeşitli istatistikler oluştur:

- Randevu yoğunluğu
- Belge gereksinimi karmaşıklığı
- Başvuru masrafı baskısı
- Ulaşım erişilebilirliği
- Süreç öngörülebilirliği
- İşlem süresi değişkenliği
- Başvuru merkezi kapasitesi
- Seyahat seçeneklerinin çeşitliliği
- Mevsimsel yoğunluk
- Simülasyon içerisindeki idari istikrar

Para birimi, şehirler, merkezler ve ulaşım seçenekleri de veri modeline dahil edilebilir.

Bu parametreler oyun zamanı ilerledikçe değişebilsin.

Örneğin yaz aylarında randevu yoğunluğu artabilir, bazı merkezlerin kapasitesi değişebilir, kurgusal bir idari güncelleme belge gereksinimlerini değiştirebilir.

Bir ülkeyi veya o ülkedeki insanları daha değerli, daha ahlaklı ya da daha güvenilir gösteren puanlama sistemi oluşturma.

Puanlar insanların karakterini değil, oyundaki bürokratik ve ekonomik koşulları temsil etsin.

Gerçek vize kurallarını kullanmak istenirse yalnızca doğrulanabilir resmî kaynaklara dayalı, tarihli ve güncellenebilir ayrı bir veri katmanı oluştur. Doğrulanmamış gerçek kabul veya ret oranları uydurma.

## 11. Ülke detay ekranı

Her ülke için özel bir bilgi ekranı oluştur.

Bu ekranda:

- Ülke bayrağı
- Özgün ülke illüstrasyonu
- Başvuru merkezleri
- Oyun içi masraf seviyeleri
- Randevu yoğunluk grafiği
- Ortalama simülasyon bekleme süresi
- Zaman içerisindeki değişim grafikleri
- İlgili olaylar ve haberler
- Seyahat seçenekleri
- Gerekli kurgusal belgeler

bulunsun.

İstatistikler gerçekten oyun verilerine bağlı olsun.

Sadece dekoratif olan, hiçbir veri değişikliğine tepki vermeyen göstermelik grafikler oluşturma.

## 12. Hazır karakterler

Her ülke için farklı yaşam geçmişlerine, görünümlere ve becerilere sahip karakter presetleri oluştur.

Başlangıç örnekleri:

### Türkiye

- Deniz: genç mimar, kariyerine yeni başlamış.
- Emre: kendi işletmesini yöneten girişimci.
- Elif: büyük hayalleri olan üniversite öğrencisi.

### Hindistan

- Arjun: yazılım geliştiricisi.
- Priya: araştırma görevlisi.
- Meera: serbest çalışan tasarımcı.

### Çin

- Lin: yüksek lisans öğrencisi.
- Wei: uluslararası iş bağlantıları olan çalışan.
- Chen: fotoğraf sanatçısı.

### Özbekistan

- Aziz: küçük işletme sahibi.
- Dilnoza: eğitimini sürdürmek isteyen öğrenci.
- Timur: uluslararası bir etkinliğe katılacak uzman.

### Afganistan

- Maryam: akademisyen.
- Farid: teknik uzman.
- Sara: kültürel etkinliklere ilgi duyan sanatçı.

Bunlar başlangıç önerileridir. Karakter isimleri, meslekleri ve geçmişlerini çeşitlendir.

Her karakter özgün bir kişi olsun.

Karakterlerin görünümünde farklı kültürlerde görülen isimler, saç stilleri, giyim tercihleri ve fiziksel görünüm çeşitliliğinden yararlan.

Fakat bir ülkenin tüm insanlarını tek bir fenotipe, stereotipe, kişiliğe veya sosyal statüye indirgeme.

Milliyet ve fiziksel görünüm, vize sonucunu etkileyen karakter güvenilirliği puanlarının kaynağı olmasın.

## 13. Detaylı karakter oluşturucu

Oyuncu hazır karakter seçebilmeli veya sıfırdan kendi karakterini oluşturabilmelidir.

Özelleştirilebilir alanlar:

### Kimlik

- Karakter ismi
- Hitap tercihi
- Yaş
- Vatandaşlık
- İkinci vatandaşlık seçeneği
- Yaşadığı ülke
- Yaşadığı şehir
- Ana dili
- Konuşabildiği diğer diller

### Fiziksel görünüm

- Ten tonu
- Yüz şekli
- Göz şekli ve rengi
- Kaş
- Burun
- Saç modeli
- Saç rengi
- Sakal ve bıyık
- Gözlük
- Kıyafet
- Aksesuar
- Yüz üzerindeki farklı görsel detaylar

Görünüm seçenekleri ülke seçimine bağlı olarak kilitlenmesin.

Oyuncuya kültürel çeşitliliği yansıtan hazır portreler sun ve tam özelleştirmeye izin ver.

### Yaşam koşulları

- Meslek
- Eğitim seviyesi
- İş durumu
- Aylık gelir
- Başlangıç birikimi
- Aile durumu
- Yaşam masrafları
- Seyahat geçmişi
- Mevcut seyahat hedefleri

### Kişisel özellikler

- Organizasyon becerisi
- Planlama
- Dikkat
- İletişim
- Dil becerisi
- Sabır
- Zaman yönetimi
- Finansal disiplin
- Problem çözme
- Sosyal beceri

Karakter özelliklerine sınırlı başlangıç puanı dağıtma sistemi ekle.

Oyuncu isterse hazır dengeli profillerden birini kullanabilsin.

Karakter oluşturma süreci kısa yoldan tamamlanabilsin, ayrıntılı düzenlemeler ise isteğe bağlı olsun.

## 14. Karakter gelişim sistemi

Karakterin özellikleri sabit kalmasın.

Oyuncunun faaliyetleriyle zaman içerisinde değişebilsin.

Örneğin:

- Düzenli belge hazırlamak organizasyonu geliştirir.
- Dil çalışmak mülakat hazırlığını güçlendirir.
- İşte başarılı olmak gelir artışı sağlayabilir.
- Düzenli bütçe yönetimi birikimi artırabilir.
- Çok fazla görev üstlenmek oyun içi stresi artırabilir.
- Başarılı seyahatler karaktere yeni sosyal bağlantılar ve fırsatlar sunabilir.

Değişim oranlarını dengeli tut. Karakter bir günde bütün becerilerini maksimum seviyeye çıkaramamalıdır.

## 15. Ana istatistikler

Karakter ekranında aşağıdaki dinamik değerleri kullan:

- Bütçe
- Birikim
- Gelir
- Aylık gider
- İzin günleri
- Enerji
- Moral
- Stres
- Kariyer performansı
- İş yeri ilişkileri
- Aile ilişkileri
- Sosyal bağlantılar
- Seyahat deneyimi
- Dil yeterliliği
- Belge hazırlık durumu
- Başvuru tutarlılığı
- Zaman kullanımı

İstatistikler arasında gerçek bağlantılar oluştur.

Her ana istatistiğin hangi özellikleri etkilediği oyun tasarım dokümanında açıklanmalıdır.

Bütün değerleri gereksiz şekilde ana ekrana yerleştirme. Kritik değerleri öne çıkar, ayrıntıları ilgili ekranlarda göster.

## 16. Karar motoru

Oyunun en önemli teknik parçası bu olacaktır.

Bağımsız ve veri odaklı bir karar motoru oluştur.

Her karar aşağıdaki türde etkiler üretebilsin:

### Anlık etkiler

- Bütçe değişimi
- Zaman kaybı veya kazancı
- Moral değişimi
- Stres değişimi
- Belge durumunun değişmesi
- İlişki puanının değişmesi

### Gecikmeli etkiler

- Belirli bir gün sonra yeni olay
- İş yerinden yeni geri dönüş
- Sonraki izin talebinde değişiklik
- Gelecekteki ulaşım maliyetleri
- Yeni fırsat açılması
- Seyahat tarihinin değişmesi

### Koşullu etkiler

- Belirli bir bütçenin altında kalınca yeni karar seçeneklerinin açılması.
- Randevu kaçırıldığında yeniden başvuru gerekliliği.
- İlişki yeterince iyiyse NPC'nin yardım teklifi.
- Kariyer performansı yüksekse yeni iş fırsatı.
- Belge süresi dolduğunda yenileme gerekliliği.

### Birleşik etkiler

İki ayrı karar birlikte yeni bir sonuç doğurabilsin.

Örneğin oyuncu hem gelir kaybı yaşadıysa hem de iade edilemeyen bir rezervasyon satın aldıysa birikim hedefi tehlikeye girebilir.

Her kararın her istatistiği anlamsızca değiştirmesi gerekmez. Ancak her önemli kararın oyun dünyasında anlamlı, tutarlı ve izlenebilir bir etkisi bulunmalıdır.

## 17. Nedensellik ve olay geçmişi

Oyun, sonuçların neden gerçekleştiğini hatırlamalıdır.

Her kararın kaydında şu alanlar bulunabilir:

- Karar kimliği
- Oyun içi tarih
- Karardan önceki durum
- Seçilen seçenek
- Anlık değişiklikler
- Gecikmeli etkiler
- Tetiklenen yeni olaylar
- İlgili kişiler
- İlgili seyahat planları
- Sonuçların açıklaması

Bir karar haftalar sonra yeni bir problem doğurduğunda oyuncu geçmişe bakarak bunun nedeniyle bağlantı kurabilsin.

Örnek:

“12 Mart'ta aldığın ek izinler nedeniyle yöneticin yeni izin talebini erteledi.”

Bu tür açıklamalar gerçekten kayıtlı oyun geçmişinden üretilsin.

Sistem, oyuncuya nedenini bilmediği rastgele cezalar vermesin.

## 18. Oyun dünyası ve takvim

Oyunun ana akışı bir takvim üzerinden ilerlesin.

Oyuncu:

- Bir gün ilerletebilir.
- Bir hafta ilerletebilir.
- Bir sonraki önemli olaya geçebilir.
- Takvim üzerinden geleceğini planlayabilir.

Takvimde:

- Maaş günleri
- Fatura tarihleri
- Randevular
- Mülakatlar
- Belge geçerlilik tarihleri
- Uçuşlar
- İş toplantıları
- Eğitim günleri
- Özel etkinlikler
- Aile planları

gösterilsin.

Birden fazla olay aynı güne denk gelebilsin. Oyuncu hangi olaya öncelik vereceğine karar versin.

Önemli karar gerektiren bir olay atlanacaksa oyun otomatik durabilsin.

## 19. Kampanya yapısı

Uzun kariyer kampanyasını bölümlere ayır.

### Bölüm 1 — İlk Hayal

Karakter oluşturulur, hayat koşulları belirlenir ve ilk seyahat hedefi seçilir.

### Bölüm 2 — Hazırlık

Bütçe toplama, belgeler, çalışma izni ve seyahat planı hazırlanır.

### Bölüm 3 — Randevu Mücadelesi

Bürokratik sorunlar, zaman baskısı ve alternatif rotalar ortaya çıkar.

### Bölüm 4 — İlk Başvuru

Mülakat, belge kontrolü ve sonuç bekleme süreçleri yaşanır.

### Bölüm 5 — Sonuçların Ardından

Onay, ret veya ek belge talebine göre hikâye dallanır.

### Bölüm 6 — Yeni Fırsatlar

Yeni kariyer, eğitim ve seyahat teklifleri ortaya çıkar.

### Bölüm 7 — Uluslararası Yaşam

Birden fazla seyahat hedefi, uzun vadeli ilişkiler ve kaynak yönetimi devreye girer.

### Bölüm 8 — Kendi Yolun

Kariyerin sonuçları oyuncunun geçmiş kararlarına göre şekillenir ve serbest oynanış açılır.

Bölümler farklı kararlarla farklı sırada veya alternatif biçimlerde ilerleyebilir.

Bir vize reddi oyunun zorunlu olarak bitmesi anlamına gelmesin.

## 20. Ekonomi sistemi

Karakterin gerçekçi hissettiren ancak kurgusal bir ekonomisi olsun.

Gelir kaynakları:

- Maaş
- Serbest çalışma
- Ek iş
- Burs
- Oyun içi destek
- İş performansından doğan primler

Giderler:

- Kira
- Ulaşım
- Yaşam masrafları
- Belgeler
- Randevu masrafları
- Konaklama
- Uçuş
- Seyahat hazırlıkları

Oyuncu birikim yapabilsin, harcama planı oluşturabilsin ve seyahat bütçesi belirleyebilsin.

Ekonomik durum ülke ve meslek senaryolarına göre değişsin.

Para birimleri ve gerektiğinde kurgusal kur değişimleri kullanılabilsin.

Gerçek para işlemleri, kredi ürünleri, bahis veya ücretli şans mekanikleri oluşturma.

## 21. Kariyer ve iş sistemi

Karakterin işi yalnızca aylık para kaynağı olmasın.

İş sisteminde:

- İş performansı
- Yönetici ile ilişki
- Kullanılabilir izin
- İş yükü
- Terfi fırsatları
- İş teklifleri
- Ek sorumluluklar
- Eğitimler
- Maaş değişimleri

bulunsun.

Oyuncu belge hazırlamak için izin aldığında, iş yerindeki diğer fırsatları etkileyebilsin.

İş değiştirmek gelir artışı sağlayabilir ancak seyahat planlarını geciktirebilir.

Oyuncunun daha önce yaptığı seçimleri gelecekteki iş olaylarında kullan.

## 22. Aile, arkadaş ve NPC sistemi

Hikâyedeki yan karakterleri dinamik hale getir.

Örnek NPC'ler:

- Aile üyeleri
- Arkadaşlar
- İş arkadaşları
- Yönetici
- Seyahat arkadaşı
- Öğretmen
- Ev sahibi
- Kurgusal başvuru merkezi çalışanları

Her önemli NPC için:

- Kişilik özellikleri
- Karakterle ilişki
- Ortak geçmiş
- Müsaitlik
- Kendi planları
- Diyalog varyasyonları

oluştur.

İlişkiler, oyuncunun aldığı kararlarla değişebilsin.

Bazı kişiler yardım edebilir veya yeni fırsatlar sunabilir. Bazı fırsatlar ise oyuncunun geçmiş kararları nedeniyle kaçırılabilir.

NPC ilişkilerini aşırı basit iyi-kötü puanlamasına indirgeme.

## 23. Seyahat planlama sistemi

Oyuncu seyahatini kendisi planlayabilsin.

- Hedef ülke
- Hedef şehir
- Seyahat amacı
- Seyahat tarihi
- Seyahat süresi
- Konaklama
- Gidiş-dönüş planı
- Ulaşım
- Günlük bütçe
- İptal edilebilir rezervasyonlar

Ucuz bir seçenek daha riskli zamanlama oluşturabilir.

Esnek rezervasyonlar daha pahalı olabilir ancak seyahat ertelendiğinde avantaj sağlayabilir.

Oyuncunun seçtiği tarihler diğer iş ve yaşam olaylarıyla çakışabilsin.

Aynı anda birden fazla seyahat hedefi yönetilebilsin.

## 24. Belge hazırlama sistemi

Etkileşimli ve görsel olarak zengin bir belge yönetim ekranı oluştur.

Kurgusal belgeler:

- Pasaport
- Başvuru formu
- Fotoğraf
- Gelir belgesi
- Çalışma belgesi
- Öğrenci belgesi
- Davet mektubu
- Rezervasyon
- Seyahat sigortası
- İzin belgesi
- Seyahat planı

Her belgenin:

- Geçerlilik süresi
- Tamamlanma durumu
- Hazırlanma maliyeti
- Hazırlanma süresi
- Gerekli bilgiler
- Diğer belgelerle ilişkisi

bulunsun.

Belgeler birbirleriyle tutarlı olmalıdır.

Örneğin seyahat tarihi değiştirilirse buna bağlı rezervasyonlar ve diğer belgeler güncelliğini kaybedebilir.

Oyuncunun her değişiklikten sonra bütün belgeleri elle tekrar düzenlemesini gerektirme. Akıllı kontrol listesi ve toplu güncelleme seçenekleri oluştur.

Gerçek kimlik ve pasaport belgelerinin birebir kopyalarını üretme.

## 25. Randevu sistemi

Dinamik randevu takvimi geliştir.

Randevu durumu aşağıdakilere bağlı olarak değişsin:

- Oyun içi tarih
- Mevsim
- Başvuru merkezi kapasitesi
- Talep yoğunluğu
- İptal edilen randevular
- Yerel olaylar
- Kurgusal idari değişiklikler

Oyuncunun seçenekleri:

- Mevcut randevuyu kabul etmek
- Daha erken randevu beklemek
- Başka şehirdeki merkezi değerlendirmek
- Seyahat tarihini değiştirmek
- Bekleme listesine katılmak
- Alternatif seyahat planı oluşturmak

Oyuncunun sürekli ekrana basmasını gerektiren sıkıcı bir mekanik yerine stratejik bir planlama sistemi oluştur.

## 26. Mülakat ve başvuru sonucu

Hikâye tabanlı, görsel açıdan zengin mülakat ekranları oluştur.

Mülakat soruları:

- Seyahat amacı
- Seyahat süresi
- Masrafların planlanması
- Konaklama
- Eğitim veya iş geçmişi
- Seyahat planı
- Belgelerdeki bilgiler

Oyuncunun geçmiş kararlarıyla bağlantılı olarak oluşturulsun.

Oyuncunun dürüst ve tutarlı cevaplar vermesini destekle.

Sonuç sistemi aşağıdaki türde çıktılar oluşturabilsin:

- Onay
- Ek belge talebi
- Kısa süreli onay
- Ret
- Gecikme
- Yeniden başvuru fırsatı
- Seyahat tarihinin kaçırılması

Başvuru sonucunu rastgele tek bir zar atışıyla belirleme.

Belge hazırlığı, plan tutarlılığı, tamamlanma durumu ve kurgusal rota koşulları gibi açıklanabilir mekanikler kullan.

Karakterin ten rengi, yüz şekli, etnik kökeni veya kişisel görünümü başvuru sonucunda avantaj ya da dezavantaj oluşturmasın.

Bu mekaniklerin gerçek vize sonucunu öngörmediğini açıkça belirt.

## 27. Dinamik dünya olayları

İlk oynanabilir sürüm için en az 30 anlamlı olay geliştir.

Daha kapsamlı sürümde 100 veya daha fazla kaliteli, iki dilde hazırlanmış olay hedefle.

Olay kategorileri:

- Bürokratik
- Ekonomik
- İş ve kariyer
- Sosyal
- Eğitim
- Ulaşım
- Seyahat
- Kişisel fırsatlar
- Beklenmedik gelişmeler
- Mevsimsel olaylar

Örnekler:

- Beklenmedik bir iş teklifi.
- Konferans tarihinin değişmesi.
- Başvuru merkezinde geçici kapasite düşüşü.
- Uygun bir randevunun açılması.
- Bir arkadaşın konaklama konusunda yardımcı olması.
- Maaş artışı.
- Uçuş fiyatlarının değişmesi.
- Bir belgenin geç hazırlanması.
- Aile etkinliğinin seyahatle çakışması.
- Yeni bir burs fırsatı.

Olayları karakterin durumuna göre seç.

İlgisiz veya mevcut durumla çelişen olaylar üretme.

Her olayın tekrar sıklığı, geçerli olduğu koşullar, önem derecesi ve sonuçları bulunmalıdır.

## 28. Oyun içi haber merkezi

Oyuncuya dünyanın değiştiği hissini veren bir haber ekranı oluştur.

Kurgusal oyun haberleri şunlarla ilgili olabilir:

- Randevu yoğunlukları
- Ulaşım değişiklikleri
- Seyahat fırsatları
- Başvuru merkezi güncellemeleri
- Mevsimsel turizm
- Ekonomik gelişmeler
- Yeni eğitim veya iş fırsatları

Haber sistemi gerçek haber akışı gibi sunulmasın.

Bütün haberler açıkça oyun dünyasına ait kurgusal içerikler olmalıdır.

Haberlerin bazıları oyun sistemlerini gerçekten etkilesin.

## 29. Grafikler ve analitik ekranlar

Football Manager benzeri yönetim derinliğini anlaşılır grafiklerle göster.

Oluşturulacak grafikler:

- Zaman içerisinde bütçe değişimi
- Aylık gelir ve gider karşılaştırması
- Stres geçmişi
- Karakter becerilerinin değişimi
- Başvuru hazırlık durumu
- Randevu yoğunluğu
- Ülke ve rota puanları
- Seyahat geçmişi
- Kariyer performansı
- İlişki değişimleri

Kullanılabilecek grafik türleri:

- Çizgi grafiği
- Sütun grafiği
- Takvim ısı haritası
- Karşılaştırma grafikleri
- Kategori bazlı ilerleme göstergeleri
- Zaman çizelgesi
- Harita üzerindeki seyahat rotaları

Her grafiğin verisi gerçek oyun durumundan gelmeli.

Oyuncu grafiğe dokunduğunda verinin ne anlama geldiğini ve hangi kararlarla değiştiğini anlayabilsin.

Renkleri tek başına bilgi kaynağı olarak kullanma. Sayılar ve anlaşılır etiketler ekle.

## 30. Görsel tasarım ve sanat yönetimi

Oyun kesinlikle standart bir işletme uygulaması veya sıradan Flutter demosu gibi görünmemelidir.

Özgün, modern, sinematik ve güçlü bir oyun kimliği oluştur.

Ana tema koyu mod olmalıdır.

Önerilen renkler:

- Ana arka plan: #0B111B
- İkincil arka plan: #111D2A
- Panel rengi: #182638
- Ana vurgu: #41B9AD
- Altın vurgu: #D6AC62
- Uyarı: #E5A24A
- Olumsuz durum: #E16B70
- Olumlu durum: #65C69D
- Ana metin: #F1F3F6
- İkincil metin: #A5B1C2

Gerekirse bu renk paletini estetik ve erişilebilirlik açısından geliştir.

Görsel yaklaşım:

- Stilize gerçekçi karakter portreleri
- 2.5D görsel hissi veren sahneler
- Atmosferik gölgeler
- Sinematik seyahat illüstrasyonları
- Dünya haritaları
- Kaliteli belge tasarımları
- Gerçekçi kâğıt dokuları
- Akıcı animasyonlar
- İnce ışık efektleri
- Oyun temasıyla uyumlu tipografi
- Sade ama detaylı bilgi panelleri

Oyun karanlık olabilir ancak kasvetli, okunması zor ve boğucu görünmesin.

Koyu arka planların üzerinde sıcak ışıklı sahneler ve renkli karakterler kullan.

## 31. Oyun sahneleri

Aşağıdaki mekânlar için özgün görsel sahneler üret:

- Karakterin evi
- Çalışma masası
- İş yeri
- Üniversite
- Başvuru merkezi
- Bekleme salonu
- Mülakat odası
- Kafe
- Şehir merkezi
- Tren istasyonu
- Havalimanı
- Uçak içi
- Otel
- Turistik şehir manzaraları

Oyun olayları gerçekleştiğinde ilgili sahneleri kullan.

Mümkünse sahnelerde katmanlı arka planlar, karakter ifadeleri ve hafif hareketler oluştur.

Oyun yalnızca tablolardan, yazılardan ve butonlardan oluşmamalıdır.

## 32. Grafik üretim yöntemleri

Kullanılabilir görsel üretim araçlarını kontrol et.

Varsa özgün çizimler ve karakter portreleri oluşturmak için kullan.

Yoksa geliştirmeyi durdurma.

Alternatif yöntemler:

- Flutter CustomPainter
- Canvas çizimleri
- Özgün prosedürel dokular
- Katmanlı portre oluşturma
- Yerel grafik üretim scriptleri
- Gerekirse uygun ücretsiz çizim veya 3D araçları

Oyun için gerekli olan görselleri sistematik olarak üret.

Sonradan daha kaliteli yapay zekâ görselleri eklenebilmesi için varlık yönetimini buna uygun tasarla.

Hazırlanan grafikler tutarlı bir sanat stiline sahip olmalıdır.

Her varlık için şunları kaydet:

- Dosya adı
- Kullanıldığı ekran
- Çözünürlük
- Boyut
- Üretim yöntemi
- Lisans veya kaynak
- Geçici ya da final varlık durumu
- Daha sonra değiştirilmesi gerekip gerekmediği

## 33. Karakter portresi sistemi

Karakter oluşturucuda portre anlık olarak güncellensin.

Saç, yüz, ten tonu, gözlük, kıyafet ve diğer seçenekler değiştirildiğinde sonuç hemen görülebilsin.

Hazır portre sisteminde farklı yüz ifadeleri oluştur:

- Normal
- Mutlu
- Şaşkın
- Endişeli
- Düşünceli
- Yorgun
- Hayal kırıklığına uğramış
- Rahatlamış

Yüz ifadeleri karakterin oyun içerisindeki yaşadığı olaylarla uyumlu olsun.

Portreleri tek bir milliyet stereotipi üzerinden oluşturma. Her ülkeden birden çok görünüm ve kişilik profili sun.

## 34. Ana ekran tasarımı

İlk açılan oyun ekranı oyuncuya güçlü bir yönetim merkezi hissi vermeli.

Ana ekranda:

- Karakter portresi
- Oyun içi tarih
- Mevcut ülke ve şehir
- Bütçe
- Yaklaşan önemli etkinlik
- Ana seyahat hedefi
- Kritik görevler
- Başvuru ilerlemesi
- Son olaylar
- Zaman ilerletme kontrolü

bulunsun.

Alt navigasyonda şu ana bölümler değerlendirilebilir:

- Genel Bakış
- Seyahat
- Takvim
- Dosyalar
- Karakter

Daha ayrıntılı ekranlar ilgili bölümün içerisinde olsun.

Ekran karmaşık görünmeden çok bilgi taşıyabilmelidir.

## 35. Geliştirilecek ekranlar

- Açılış ekranı
- Ana menü
- Dil seçimi
- Yeni kariyer
- Kariyer yükleme
- Hazır karakter seçimi
- Karakter oluşturucu
- Ülke seçimi
- Ülke detayları
- Dünya haritası
- Seyahat planlayıcı
- Ana kontrol paneli
- Etkileşimli takvim
- Kariyer ve iş ekranı
- Bütçe yönetimi
- İlişkiler
- Karakter istatistikleri
- Belge odası
- Randevu merkezi
- Haber merkezi
- Olay ve karar ekranı
- Mülakat
- Başvuru sonucu
- Oyun geçmişi
- Kariyer raporu
- Başarımlar
- Öğretici
- Ayarlar
- Hakkında
- Gizlilik bilgileri

Bütün ekranlar aynı tasarım sistemi içerisinden geliştirilmelidir.

Henüz tamamlanmamış özellikler için sahte çalışan butonlar oluşturma.

## 36. Animasyonlar ve ses

Animasyonlar:

- Karakter ifadelerinin değişmesi
- Takvimin ilerlemesi
- Belgenin klasöre yerleştirilmesi
- Vize dosyasının açılması
- Mühür basılması
- Harita üzerinde uçuş rotası
- Yeni olay kartının açılması
- Grafiklerin güncellenmesi
- Başarı ekranları

Özgün ses efektleri üret:

- Kâğıt
- Mühür
- Klavye
- Bildirim
- Bekleme salonu
- Havalimanı ambiyansı
- Menü geçişleri

Kullanılabilir özgün müzik üretim aracı varsa ruh haline uygun arka plan müziği oluştur.

Mevcut oyunların müziklerini ve referans videodaki telifli kayıtları kullanma.

Ses efekti ve müzik seviyesi ayrı ayrı ayarlanabilsin.

Hareket azaltma ve tamamen sessiz oynama seçenekleri oluştur.

## 37. Türkçe ve İngilizce

Oyunun tamamı Türkçe ve İngilizce olacaktır.

Dil desteğini daha ilk geliştirme aşamasından itibaren entegre et.

Flutter `gen_l10n` ve ARB dosyalarını kullan.

Örnek:

- app_tr.arb
- app_en.arb

Dile göre değişmesi gereken bütün içerikleri yerelleştir:

- Arayüz
- Başlıklar
- İstatistik isimleri
- Karar seçenekleri
- Hikâyeler
- Olay metinleri
- Karakter açıklamaları
- Belgeler
- Diyaloglar
- Haberler
- Sonuçlar
- Hata mesajları
- Öğretici
- Erişilebilirlik açıklamaları

Oyun metinlerini doğrudan widgetlara sabitleme.

Kullanıcı dil değiştirdiğinde bütün sistem anında güncellensin.

Türkçe ve İngilizce içeriklerde anlam farklılığı, eksik çeviri veya ekran taşması bulunmasın.

Tarih ve sayı biçimleri seçilen dile ve oyun bağlamına uygun gösterilsin.

## 38. Teknik mimari

Flutter ve Dart kullan.

Flame oyun motorunu sadece ihtiyaç duyulan animasyonlu sahneler için değerlendir. Yönetim ekranları standart Flutter arayüzleriyle oluşturulabilir.

Oyun çekirdeğini arayüzden kesinlikle ayır.

Önerilen modüller:

- GameEngine
- GameState
- SimulationClock
- CountrySystem
- CharacterSystem
- DecisionEngine
- EventEngine
- EconomySystem
- CareerSystem
- RelationshipSystem
- DocumentSystem
- AppointmentSystem
- TravelSystem
- ApplicationSystem
- SaveSystem
- LocalizationSystem
- AnalyticsSystem

Her sistemin sorumluluğu belli olsun.

Tek bir devasa dosyada bütün oyun mekaniklerini toplama.

Veri modellerini ve durum geçişlerini tip güvenli olarak tasarla.

Karakterler, ülkeler, olaylar, senaryolar ve belgeler veri dosyalarından okunabilsin.

## 39. Simülasyon teknik kuralları

- Belirli bir seed ile aynı başlangıç koşulları yeniden oluşturulabilsin.
- Zaman ilerledikçe bekleyen olaylar sırasıyla çalıştırılsın.
- Kararların sonuçları atomik biçimde oyun durumuna uygulansın.
- Aynı karar yanlışlıkla iki kez uygulanmasın.
- Geçersiz durumlar engellensin.
- Sınırsız para veya puan kazanılabilen döngüler tespit edilsin.
- Rastgele olaylar mevcut durumla uyumlu olsun.
- Ekonomik denge simülasyon testleriyle kontrol edilsin.
- Oyun sonlarına giden yollar farklı seed değerleriyle test edilsin.
- Başlangıç koşulları veya kurgusal rota zorluğu oyunu tamamen oynanamaz hale getirmesin.
- Ülke ve görünüm kaynaklı uygunsuz karakter varsayımları meydana gelmesin.
- Oyuncunun kararlarının kaydı tutulabilsin.

Her önemli mekanik için ayrı test oluştur.

## 40. Kayıt sistemi

Birden fazla kariyer kaydını destekle.

Kaydedilecek veriler:

- Karakter
- Görünüm tercihleri
- Takvim
- Bütçe
- İş durumu
- İlişkiler
- Belgeler
- Randevular
- Seyahat planları
- Olay geçmişi
- Alınan kararlar
- Gecikmeli olaylar
- Ülke durumları
- Simülasyon seed değeri
- Başarımlar
- Dil ve ses ayarları

Otomatik kayıt sistemi oluştur.

Her önemli karar sonrasında güvenli bir kayıt alınabilsin.

Kayıt biçiminde sürüm numarası kullan.

Kayıt bozulduğunda mümkünse yedekten kurtarma sağla.

Uygulama internetsiz oynanabilsin. İlk sürümde kullanıcı hesabı, özel sunucu ve zorunlu bulut bağlantısı oluşturma.

## 41. Oyun dengesi

Oyun ne çok kolay ne de sürekli cezalandırıcı olmalıdır.

Bir hata oyuncunun bütün kariyerini sebepsiz yere yok etmesin.

Bazı yanlış kararlar yeni hikâye yolları açabilsin.

Örneğin ilk seyahat gerçekleşmediğinde karakter başka bir eğitim veya çalışma fırsatı bulabilir.

Farklı stratejiler başarılı olabilsin:

- Erken hazırlık
- Yüksek birikim
- Esnek seyahat planı
- Güçlü ilişkiler
- İyi zaman yönetimi
- Kariyer ve eğitim gelişimi

Tek bir baskın strateji oluşmasını önle.

Mümkünse otomatik simülasyonlarla farklı oyun stratejilerini çalıştır ve sonuçları incele.

## 42. App Store hazırlığı

İlk yayın hedefi iOS olduğundan aşağıdaki hazırlıkları gerçekleştir.

- iOS uygulama yapılandırması
- Benzersiz Bundle ID taslağı
- Sürüm ve build numarası
- Uygulama ikonu
- Açılış ekranı
- iPhone ekran uyumluluğu
- iPad uyumluluğu
- Desteklenen iOS sürümü seçimi
- Safe Area kontrolü
- Performans kontrolü
- Uygulama yaşam döngüsü
- Arka plana geçip geri dönme
- İnternet olmadan kullanım
- Uygulama boyutu optimizasyonu
- Türkçe App Store açıklaması
- İngilizce App Store açıklaması
- Türkçe ve İngilizce tanıtım metinleri
- Ekran görüntüleri
- Gizlilik politikası taslağı
- Yaş derecelendirmesi için içerik kontrolü
- App Store inceleme notları

Güncel Apple Developer ve Flutter resmî dokümantasyonunu kontrol et.

Mac ve gerekli araçlar mevcutsa iOS simülatöründe test gerçekleştir. Uygun imzalama erişimi varsa release derlemesine kadar ilerle.

Apple Developer hesabı, ücretli üyelik, imzalama sertifikası veya kullanıcı onayı gerektiren yayın işlemlerini izinsiz tamamlama.

Uygulamanın mağazaya gönderildiğini veya kabul edildiğini doğrulanmadan iddia etme.

İlk sürümde reklam, takip sistemi ve uygulama içi satın alma ekleme. Bunları gelecekte değerlendirilebilir özellikler olarak ayrı kaydet.

## 43. Test sistemi

Her önemli geliştirmeden sonra aşağıdaki komutları çalıştır:

- dart format
- flutter analyze
- flutter test

Ayrıca aşağıdaki testleri oluştur:

- Kararların doğru sonuç üretmesi
- Gecikmeli olayların doğru tarihte tetiklenmesi
- Ülke istatistiklerinin güncellenmesi
- Karakter oluşturma
- Portre değiştirme
- Bütçe yönetimi
- Kayıt ve yükleme
- Birden fazla kariyer kaydı
- Belge geçerlilik tarihleri
- Randevu sistemi
- Ekonomi dengesi
- NPC ilişkileri
- Hikâye dallanması
- Başvuru sonucu
- Türkçe dil kontrolü
- İngilizce dil kontrolü
- Küçük iPhone ekranları
- Büyük iPhone ekranları
- iPad düzeni
- Uygulama kapanıp açıldığında veri korunması

Bir kararın bir hafta veya bir ay sonra başka bir olaya dönüşmesini test eden özel uçtan uca testler yaz.

En az bir kariyer senaryosunu farklı stratejilerle baştan sona çalıştır.

Yalnızca statik analiz sonucuna bakıp oyunun çalıştığını kabul etme.

## 44. Geliştirme aşamaları

### Aşama 1 — Ortam hazırlığı

- Bilgisayarı analiz et.
- Flutter ve gerekli araçları kur.
- Projeyi oluştur.
- Git yapılandır.
- İlk çalışan derlemeyi al.

### Aşama 2 — Simülasyon motoru

- Merkezi oyun durumu
- Karar motoru
- Takvim
- Ülke sistemi
- Karakter sistemi
- Ekonomi
- Olay motoru
- Kayıt sistemi
- Yerelleştirme altyapısı

### Aşama 3 — Oynanabilir kariyer

- Karakter seçimi
- Karakter oluşturucu
- Ana kontrol paneli
- Belgeler
- Seyahat planlama
- Randevu
- Mülakat
- Başvuru sonucu
- Birden fazla oyun içi ay boyunca ilerleme

### Aşama 4 — Sistemlerin bağlanması

- Kariyer
- Aile ve ilişkiler
- Gecikmeli sonuçlar
- Ülke ve rota değişimleri
- Ekonomik olaylar
- Uzun vadeli fırsatlar
- Hikâye dallanmaları

### Aşama 5 — Grafik

- Koyu tema
- Karakter portreleri
- Özgün mekânlar
- Haritalar
- Belge grafikleri
- Animasyonlar
- İstatistik grafikleri
- Logo ve ikon

### Aşama 6 — İçerik

- Yeni ülkeler
- Karakterler
- Hikâyeler
- Olaylar
- Mülakat soruları
- Kariyer fırsatları
- Başarımlar

### Aşama 7 — Test ve optimizasyon

- Oyun dengesi
- Otomatik testler
- Oynanış testleri
- Görsel kontroller
- Dil testleri
- Performans
- iOS uyumluluğu

### Aşama 8 — Yayın hazırlığı

- iOS release hazırlığı
- App Store görselleri
- Yerelleştirilmiş mağaza açıklamaları
- Gizlilik bilgileri
- Teslim dokümantasyonu

İlk önce çalışan bir oyun çekirdeği oluştur. Daha sonra bu çekirdeği sistemik derinlik, grafik ve içerikle genişlet.

## 45. Codex Cloud'a devir

Yerel geliştirmeden sonra proje Codex Cloud'da devam edebilecektir.

Proje kökünde aşağıdaki dosyaları oluştur:

- README.md
- AGENTS.md
- GAME_DESIGN.md
- ARCHITECTURE.md
- SIMULATION_RULES.md
- COUNTRY_SYSTEM.md
- CHARACTER_SYSTEM.md
- DECISION_SYSTEM.md
- ART_DIRECTION.md
- ASSETS.md
- LOCALIZATION.md
- TASKS.md
- PROGRESS.md
- TEST_REPORT.md
- IOS_RELEASE.md
- HANDOFF.md
- CHANGELOG.md

Bu dosyalar sonraki Codex oturumunun hiçbir ek açıklama gerektirmeden projeye devam etmesini sağlayacak kadar ayrıntılı olmalıdır.

HANDOFF.md içinde mutlaka şunlar yer alsın:

- Mevcut proje durumu
- Son başarılı Git commit'i
- Tamamlanan sistemler
- Tamamlanmayan sistemler
- Bilinen hatalar
- Grafik ihtiyaçları
- Eksik Türkçe veya İngilizce içerikler
- Test sonuçları
- iOS derleme durumu
- Bekleyen App Store işlemleri
- Engeller
- Sonraki en önemli görev
- Öncelik sırasına göre kalan işler
- Çalıştırma ve derleme komutları

Cloud ortamının hangi araçları sağlayacağı konusunda tahmin yürütme. Eksik grafiklere ve platforma özgü derleme işlemlerine ilişkin açık görevler hazırla.

## 46. Git ve iş güvenliği

Her önemli geliştirmeden sonra yerel Git commit'i oluştur.

Kullanıcının diğer dosyalarını silme.

Kullanıcının onayı olmadan projeyi herkese açık bir depoya gönderme.

Hesap bilgilerini, sertifikaları, API anahtarlarını ve şifreleri kaynak koduna ekleme.

Bir çalışma sona erdiğinde proje mümkün olduğunca derlenebilir ve test edilebilir durumda olmalıdır.

## 47. Başarı kriterleri

Oyunun ilk kapsamlı sürümü aşağıdaki özellikleri karşılamalıdır:

- Gerçek anlamda uzun kariyer modu.
- Birbirine bağlı oyun sistemleri.
- Oyuncu kararlarının gecikmeli sonuçları.
- Dinamik ülke ve rota puanları.
- Hazır karakterler.
- Özelleştirilebilir karakter oluşturucu.
- İş, ekonomi ve ilişki yönetimi.
- Dinamik takvim.
- Vize başvuru süreci.
- Birden fazla seyahat hedefi.
- Görsel olarak kaliteli koyu tema.
- Özgün karakter portreleri.
- Etkileşimli grafikler.
- Türkçe ve İngilizce tam dil desteği.
- Güvenli kayıt sistemi.
- iPhone ve iPad uyumluluğu.
- Otomatik testler.
- App Store'a hazırlık.
- Sonraki Codex oturumuna eksiksiz devir.

## 48. Son talimat

Bu oyunu sıradan bir mobil uygulama olarak düşünme.

Oyuncunun karakterini seçtiği, onun hayatını yönettiği, haftalar ve aylar boyunca aldığı kararların sonuçlarını deneyimlediği, tekrar tekrar oynanabilecek premium bir yönetim simülasyonu geliştiriyoruz.

Yeterince derin fakat anlaşılması kolay olsun.

Estetik, grafik açısından zengin ve özgün olsun.

Oyunun her önemli sistemi diğer sistemlerle bağlantılı olsun.

İlk öncelik iOS, iPhone ve iPad olsun.

Oyun Türkçe ve İngilizce olarak eksiksiz oynanabilsin.

Benden sürekli yeni talimat bekleme.

Bilgisayarı kontrol et, gerekli ortamı hazırla, projenin görevlerini oluştur ve hemen geliştirmeye başla.

Karar al, uygula, kontrol et, test et, düzelt, geliştir ve ilerlemeye devam et.
