#!/usr/bin/env python3
"""Authoring source for assets/data/events.json. Run: python3 tool/build_events.py"""
import json
import pathlib

E = []


def t(tr, en):
    return {"tr": tr, "en": en}


def later(days, tr, en, **fx):
    return {"days": days, "effects": fx, "text": t(tr, en)}


def ch(cid, tr, en, then=None, **fx):
    c = {"id": cid, "label": t(tr, en), "effects": fx}
    if then:
        c["later"] = then
    return c


def ev(eid, category, title, text, choices, when=None, weight=10, cooldown=60, max=3):
    E.append({"id": eid, "category": category, "weight": weight, "cooldown": cooldown,
              "max": max, "when": when or {}, "title": title, "text": text, "choices": choices})


# --- Work and career ---
ev("extra_project", "work", t("Ek proje teklifi", "An extra project"),
   t("Yöneticin teslim tarihi yakın bir işi senin alıp alamayacağını soruyor.",
     "Your manager asks whether you can take on work with a close deadline."),
   [ch("accept", "Projeyi al", "Take it on", energy=-20, stress=10,
       then=later(14, "Proje başarıyla teslim edildi; prim ve güven kazandın.",
                  "The project shipped well; you earned a bonus and trust.", balance=260, relationship=10)),
    ch("decline", "Nazikçe reddet", "Decline politely", relationship=-4)],
   when={"minDay": 5})
ev("colleague_sick", "work", t("İş arkadaşın hasta", "A colleague is ill"),
   t("Ekip arkadaşın rapor aldı, vardiyası açıkta.", "A teammate is off sick and their shift is uncovered."),
   [ch("cover", "Yerine bak", "Cover the shift", energy=-18, relationship=6,
       then=later(21, "Arkadaşın iyiliğini unutmadı ve sana bir izin günü devretti.",
                  "Your colleague remembered and passed you a leave day.", leave=1)),
    ch("pass", "Kendi işine odaklan", "Stick to your own work", relationship=-3)])
ev("training", "work", t("Kurum içi eğitim", "In-house training"),
   t("Hafta sonu yapılacak bir eğitim için kontenjan açıldı.", "A weekend training course has a free seat."),
   [ch("join", "Katıl", "Attend", energy=-15,
       then=later(30, "Eğitimde öğrendiklerin fark edildi.", "What you learned got noticed.", relationship=9, stress=-5)),
    ch("skip", "Hafta sonunu dinlen", "Keep your weekend", energy=10, stress=-4)],
   when={"minDay": 10}, cooldown=90)
ev("performance_review", "work", t("Performans görüşmesi", "Performance review"),
   t("Yöneticinle yılın gidişatını konuşacaksın.", "You sit down with your manager to discuss how things are going."),
   [ch("raise", "Zam iste", "Ask for a raise", stress=8,
       then=later(20, "Zam talebin değerlendirildi: bir defalık iyileştirme ödemesi yattı.",
                  "Your request was considered: a one-off adjustment arrived.", balance=300)),
    ch("leave", "Ek izin iste", "Ask for extra leave", leave=2, relationship=-5),
    ch("listen", "Sadece geri bildirim al", "Just take feedback", relationship=4)],
   when={"minDay": 40, "minRelationship": 55}, cooldown=120)
ev("tense_meeting", "work", t("Gergin toplantı", "A tense meeting"),
   t("Yöneticin son zamanlardaki yokluğundan rahatsız.", "Your manager is unhappy about your recent absences."),
   [ch("explain", "Planını açıkça anlat", "Explain your plans openly", stress=6, relationship=8),
    ch("defend", "Kendini savun", "Push back", stress=4, relationship=-6),
    ch("extra", "Telafi için geç kal", "Stay late to make up", energy=-20, relationship=10)],
   when={"maxRelationship": 62}, weight=16, cooldown=30)
ev("freelance_gig", "work", t("Serbest iş fırsatı", "A freelance gig"),
   t("Eski bir tanıdık küçük bir iş için yazdı.", "An old contact messages you about a small job."),
   [ch("take", "Akşamları yap", "Do it in the evenings", energy=-22, stress=7,
       then=later(10, "Serbest işin ödemesi yattı.", "The freelance payment arrived.", balance=340)),
    ch("refer", "Bir arkadaşına yönlendir", "Refer a friend", stress=-3)],
   when={"maxBalance": 4000}, cooldown=45, max=5)
ev("team_dinner", "work", t("Ekip yemeği", "Team dinner"),
   t("Ekip akşam yemeğine çıkıyor.", "The team is going out for dinner."),
   [ch("go", "Katıl", "Go along", balance=-60, relationship=7, stress=-6),
    ch("home", "Eve git", "Head home", energy=8)])

# --- Bureaucracy and documents ---
ev("document_rule", "bureaucracy", t("Belge listesi güncellendi", "The checklist changed"),
   t("Oyun dünyasındaki başvuru merkezi ek bir açıklama yazısı istemeye başladı.",
     "The fictional application centre now asks for an extra cover letter."),
   [ch("now", "Hemen hazırla", "Prepare it now", balance=-80, energy=-8, documents=5),
    ch("later", "Sonra bakarım", "Deal with it later",
       then=later(9, "Ertelediğin yazı dosyanda eksik kaldı.", "The letter you postponed left a gap in your file.", documents=-20, stress=8))],
   when={"minDocuments": 25}, weight=12)
ev("photo_rejected", "bureaucracy", t("Fotoğraf uygun değil", "Photo not suitable"),
   t("Kontrol listesine göre fotoğrafının ışığı yetersiz.", "Your checklist flags the lighting in your photo."),
   [ch("studio", "Stüdyoda yenile", "Redo it at a studio", balance=-70),
    ch("diy", "Evde kendin çek", "Retake it at home", energy=-10, stress=5),
    ch("keep", "Aynı fotoğrafla devam et", "Keep the same photo", documents=-15)],
   when={"minDocuments": 25, "maxDocuments": 90})
ev("translator", "bureaucracy", t("Tercüman yoğun", "The translator is busy"),
   t("Gelir belgenin çevirisi gecikebilir.", "The translation of your income letter may be late."),
   [ch("rush", "Acil ücretini öde", "Pay the rush fee", balance=-120, documents=10, stress=-4),
    ch("wait", "Sırayı bekle", "Wait your turn", stress=5,
       then=later(7, "Çeviri sırayla tamamlandı.", "The translation was completed in turn.", documents=10))],
   when={"minDocuments": 25, "maxDocuments": 80})
ev("missing_signature", "bureaucracy", t("Eksik imza", "A missing signature"),
   t("Formda bir imza alanını atlamış olabilirsin. Yorgunluk dikkatini dağıtıyor.",
     "You may have skipped a signature box. Tiredness is getting to your attention."),
   [ch("check", "Baştan kontrol et", "Check from the start", energy=-12, documents=5),
    ch("trust", "Sorun olmaz de", "Assume it is fine",
       then=later(6, "Eksik imza fark edildi; sayfayı yeniden hazırlaman gerekti.",
                  "The missing signature surfaced; you had to redo the page.", documents=-20, stress=10))],
   when={"minDocuments": 25, "minStress": 28}, weight=18)
ev("cancellation_slot", "bureaucracy", t("İptal randevusu açıldı", "A cancellation slot opened"),
   t("Daha erken bir randevu boşaldı.", "An earlier appointment has become free."),
   [ch("grab", "Erken saati al", "Take the earlier slot", stress=8, appointment=-5),
    ch("keep", "Planını koru", "Keep your plan", stress=-3)],
   when={"appointment": True}, weight=25, max=2, cooldown=8)
ev("centre_capacity", "bureaucracy", t("Merkez kapasitesi düştü", "Centre capacity reduced"),
   t("Kurgusal bir sistem bakımı randevuları erteliyor.", "Fictional system maintenance is pushing appointments back."),
   [ch("accept", "Yeni tarihi kabul et", "Accept the new date", stress=6, appointment=5),
    ch("fee", "Öncelikli sıra ücreti öde", "Pay for priority handling", balance=-150),
    ch("push", "Telefonla takip et", "Chase by phone", energy=-15, stress=8, appointment=2)],
   when={"appointment": True}, weight=18, max=2, cooldown=10)

# --- Money ---
ev("phone_broke", "money", t("Telefonun bozuldu", "Your phone broke"),
   t("Ekran tamamen karardı.", "The screen went completely black."),
   [ch("repair", "Tamir ettir", "Get it repaired", balance=-220),
    ch("old", "Eski telefonu kullan", "Use your old phone", stress=9)],
   weight=8, cooldown=150, max=2)
ev("rent_notice", "money", t("Ev sahibinden mesaj", "A message from your landlord"),
   t("Aidat farkı istiyor.", "They are asking for an extra building charge."),
   [ch("pay", "Hemen öde", "Pay right away", balance=-140),
    ch("negotiate", "Taksit iste", "Ask to split it", stress=6,
       then=later(30, "Ertelenen aidat tahsil edildi.", "The deferred charge was collected.", balance=-150))],
   when={"minDay": 15}, cooldown=90)
ev("tax_refund", "money", t("Beklenmedik iade", "An unexpected refund"),
   t("Fazla ödediğin bir ücret hesabına dönebilir.", "A fee you overpaid can come back to you."),
   [ch("claim", "Başvuruyu yap", "File the claim", energy=-8,
       then=later(12, "İade hesabına geçti.", "The refund reached your account.", balance=190)),
    ch("ignore", "Uğraşma", "Do not bother")],
   weight=7, cooldown=180, max=2)
ev("second_hand", "money", t("Eşya satışı", "Selling things"),
   t("Kullanmadığın eşyaları satmayı düşünüyorsun.", "You consider selling things you no longer use."),
   [ch("sell", "İlan ver", "List them", energy=-12,
       then=later(8, "Eşyaların satıldı.", "Your things sold.", balance=160, stress=-3)),
    ch("keep", "Vazgeç", "Keep them")],
   when={"maxBalance": 1500}, weight=18, cooldown=75)
ev("flight_sale", "travel", t("Uçuş kampanyası", "A flight sale"),
   t("Rotan için sınırlı süreli, iadesiz bir fiyat çıktı.", "A limited, non-refundable fare appeared for your route."),
   [ch("buy", "Şimdi al", "Buy now", balance=-300,
       then=later(18, "Erken aldığın bilet sayesinde için rahatladı.", "Buying early paid off: you feel settled.", stress=-12, documents=10)),
    ch("watch", "Takip et", "Watch the price", stress=3)],
   when={"minBalance": 600, "minDocuments": 25}, cooldown=90)
ev("insurance_offer", "travel", t("Sigorta seçeneği", "Insurance option"),
   t("Seyahat sigortası dosyanı güçlendirebilir.", "Travel insurance can round out your file."),
   [ch("flex", "Esnek poliçe al", "Buy the flexible policy", balance=-110, documents=10, stress=-5),
    ch("basic", "Sonraya bırak", "Leave it for later")],
   when={"minDocuments": 25, "maxDocuments": 90}, cooldown=90)

# --- Social and family ---
ev("family_wedding", "social", t("Aile düğünü", "A family wedding"),
   t("Şehir dışındaki bir düğüne davetlisin.", "You are invited to an out-of-town wedding."),
   [ch("attend", "Git", "Go", balance=-180, leave=-1, stress=-15, energy=10),
    ch("gift", "Hediye gönder", "Send a gift", balance=-60, stress=4),
    ch("skip", "Gidemeyeceğini söyle", "Say you cannot make it", stress=10)],
   when={"minDay": 20}, cooldown=180, max=2)
ev("friend_visit", "social", t("Arkadaşın şehirde", "A friend is in town"),
   t("Uzun süredir görmediğin biri uğramak istiyor.", "Someone you have not seen in ages wants to drop by."),
   [ch("host", "Ağırla", "Host them", balance=-50, stress=-14, energy=-6,
       then=later(25, "Arkadaşın gideceğin yerde kalacak bir tanıdık ayarladı.",
                  "Your friend connected you with a place to stay at your destination.", balance=120, stress=-5)),
    ch("short", "Kısa bir kahve", "A quick coffee", stress=-5),
    ch("no", "Ertele", "Postpone", stress=3)],
   cooldown=90)
ev("family_help", "social", t("Aileden destek", "Family support"),
   t("Ailen hazırlığın için yardım öneriyor.", "Your family offers to help with your preparations."),
   [ch("accept", "Kabul et", "Accept", balance=250, stress=-4,
       then=later(35, "Ailen senden bir hafta sonunu onlara ayırmanı istedi.",
                  "Your family asked for a weekend in return.", energy=-15)),
    ch("decline", "Kendin halledeceğini söyle", "Say you will manage", stress=4)],
   when={"maxBalance": 1200}, weight=22, cooldown=120, max=2)
ev("neighbor_noise", "social", t("Gürültülü gece", "A noisy night"),
   t("Komşu tadilatı uykunu bölüyor.", "Renovation next door is wrecking your sleep."),
   [ch("talk", "Konuş", "Have a word", stress=4, energy=5),
    ch("cafe", "Kafede çalış", "Work from a café", balance=-45, stress=-3),
    ch("endure", "Katlan", "Put up with it", energy=-15, stress=6)],
   weight=7)

# --- Education and personal ---
ev("language_group", "education", t("Dil pratik grubu", "Language practice group"),
   t("Haftalık bir konuşma grubu yeni üye alıyor.", "A weekly conversation group is taking new members."),
   [ch("join", "Katıl", "Join", balance=-40, energy=-8,
       then=later(28, "Pratik sayesinde görüşme fikri seni eskisi kadar germiyor.",
                  "Practice means an interview no longer worries you so much.", stress=-14, documents=5)),
    ch("no", "Şimdilik geç", "Not right now")],
   cooldown=100)
ev("scholarship", "education", t("Kısa burs çağrısı", "A small grant call"),
   t("Seyahat amacına uygun küçük bir destek açıklandı.", "A small grant that fits your trip was announced."),
   [ch("apply", "Başvur", "Apply", energy=-18, stress=5,
       then=later(30, "Burs başvurun desteklendi.", "Your grant application was funded.", balance=420)),
    ch("pass", "Bu sefer geç", "Skip this round")],
   when={"minDay": 12, "minDocuments": 25}, cooldown=150, max=2)
ev("conference_invite", "education", t("Etkinlik daveti", "An event invitation"),
   t("Gideceğin ülkede ilgini çeken bir etkinlik için davet yazısı alabilirsin.",
     "You could get an invitation letter for an event at your destination."),
   [ch("request", "Daveti iste", "Request the letter", stress=3,
       then=later(11, "Davet mektubu geldi ve dosyanı güçlendirdi.", "The invitation arrived and strengthened your file.", documents=15)),
    ch("skip", "İsteme", "Do not ask")],
   when={"maxDocuments": 80, "minDay": 8}, cooldown=90)
ev("burnout", "personal", t("Tükenmişlik sinyali", "Signs of burnout"),
   t("Uzun süredir yüksek tempodasın.", "You have been running hot for a long time."),
   [ch("day_off", "Bir gün izin al", "Take a day off", leave=-1, stress=-25, energy=30),
    ch("doctor", "Destek al", "Get support", balance=-90, stress=-18),
    ch("push", "Devam et", "Push through", energy=-10, stress=8)],
   when={"minStress": 55}, weight=30, cooldown=30, max=6)
ev("good_sleep", "personal", t("Sakin bir hafta", "A quiet week"),
   t("Takvimin beklenmedik şekilde boşaldı.", "Your calendar unexpectedly cleared."),
   [ch("recharge", "Dinlen", "Recharge", energy=25, stress=-8),
    ch("organise", "Evrakını düzenle", "Sort your papers", documents=10, energy=-8)],
   weight=8, max=5)
ev("cold", "personal", t("Soğuk algınlığı", "A cold"),
   t("Kendini halsiz hissediyorsun.", "You feel run down."),
   [ch("rest", "Evde kal", "Stay home", leave=-1, energy=20),
    ch("meds", "İlaç al, devam et", "Take medicine and carry on", balance=-35, energy=-12),
    ch("ignore", "Umursama", "Ignore it", energy=-25, stress=5)],
   when={"maxEnergy": 70}, weight=16, cooldown=75)

# --- Transport and season ---
ev("transit_strike", "transport", t("Ulaşım aksaması", "Transport disruption"),
   t("Oyun dünyasında hatlar aksıyor.", "Lines are disrupted in the game world."),
   [ch("taxi", "Taksiye bin", "Take a taxi", balance=-65),
    ch("walk", "Yürü", "Walk", energy=-16, stress=4)],
   weight=8, max=5)
ev("summer_rush", "season", t("Yaz yoğunluğu", "Summer rush"),
   t("Kurgusal takvimde yaz dönemi başladı; herkes plan yapıyor.", "Summer has started in the fictional calendar and everyone is planning."),
   [ch("early", "Konaklamayı şimdiden ayırt", "Reserve a room now", balance=-160, stress=-10),
    ch("gamble", "Son dakikayı bekle", "Wait for last minute",
       then=later(21, "Son dakika fiyatları yükseldi.", "Last-minute prices went up.", balance=-260, stress=8))],
   when={"minDay": 60, "minBalance": 200}, cooldown=300, max=2, weight=14)
ev("job_offer", "work", t("İş teklifi", "A job offer"),
   t("Başka bir ekip seni istiyor; geçiş yorucu olacak.", "Another team wants you; the switch would be demanding."),
   [ch("move", "Geçişi kabul et", "Make the move", stress=18, leave=-2,
       then=later(30, "Yeni ekibin imza primi yattı ve ilişkiler taze başladı.",
                  "The signing bonus arrived and you start with a clean slate.", balance=600, relationship=15)),
    ch("stay", "Kal ve bunu söyle", "Stay, and say so", relationship=12),
    ch("quiet", "Sessizce reddet", "Quietly decline")],
   when={"minDay": 90, "minRelationship": 50}, cooldown=240, max=2)

# --- Route flavour: fictional happenings tied to the chosen destination ---
ev("italy_language_cafe", "route", t("Roma akşamı", "A Rome evening"),
   t("Mahallede İtalya temalı bir sohbet akşamı var.", "There is an Italy-themed conversation night nearby."),
   [ch("go", "Katıl", "Go", balance=-35, stress=-8, friend=6), ch("skip", "Evde kal", "Stay in", energy=8)],
   when={"route": "italy"}, weight=14, cooldown=90)
ev("germany_forms", "route", t("Form sürümü değişti", "A new form edition"),
   t("Kurgusal Almanya rotasında formun yeni sürümü yayımlandı.", "The fictional Germany route published a new form edition."),
   [ch("redo", "Yeni sürümü doldur", "Fill the new one", energy=-12, documents=8),
    ch("old", "Eskisiyle devam et", "Keep the old one", documents=-10)],
   when={"route": "germany", "minDocuments": 30}, weight=16, cooldown=90)
ev("france_festival", "route", t("Festival dönemi", "Festival season"),
   t("Fransa rotasında konaklamalar hızla doluyor.", "Rooms are filling fast on the France route."),
   [ch("secure", "Yerini ayırt", "Secure a room", balance=-130, documents=8, stress=-6),
    ch("risk", "Bekle", "Wait", stress=7)],
   when={"route": "france", "minBalance": 130}, weight=16, cooldown=120)
ev("japan_contact", "route", t("Tokyo’dan bir mesaj", "A message from Tokyo"),
   t("Ortak bir tanıdık plan hazırlamana yardım edebilir.", "A mutual contact can help with your plan."),
   [ch("write", "Yazış", "Write back", energy=-10, friend=5,
       then=later(14, "Tanıdığın ayrıntılı bir plan taslağı gönderdi.", "Your contact sent a detailed draft plan.", documents=12, stress=-6)),
    ch("no", "Gerek yok", "No need")],
   when={"route": "japan"}, weight=16, cooldown=150, max=2)
ev("canada_invite", "route", t("Davet gecikiyor", "The invitation is late"),
   t("Kanada rotasında davet yazısı için takip gerekiyor.", "The invitation letter for the Canada route needs chasing."),
   [ch("call", "Ara ve takip et", "Call and follow up", energy=-12, documents=8),
    ch("wait", "Bekle", "Wait", stress=8)],
   when={"route": "canada"}, weight=16, cooldown=90)

ev("uk_centre", "route", t("Randevu merkezi taşındı", "The centre has moved"),
   t("Londra rotasının başvuru merkezi adres değiştirdi; belgelerin yeniden sıralanması isteniyor.", "The application centre for the London route has moved and wants files reordered."),
   [ch("today", "Bugün git ve düzenle", "Go and sort it today", energy=-14, documents=8),
    ch("later", "Sonraya bırak", "Leave it for later", stress=8)],
   when={"route": "uk"}, weight=16, cooldown=120, max=2)
ev("usa_queue", "route", t("Görüşme sırası uzuyor", "The queue is growing"),
   t("New York rotasında bekleyenler artıyor; bir forumda hazırlık grubu kuruluyor.", "More people are waiting on the New York route, and a preparation group is forming."),
   [ch("join", "Gruba katıl", "Join the group", energy=-10, stress=-6, friend=4),
    ch("alone", "Kendi başına hazırlan", "Prepare alone", stress=6, documents=5)],
   when={"route": "usa"}, weight=16, cooldown=120, max=2)

# --- Chains: earlier choices open later doors ---
ev("manager_trust", "work", t("Güvenilen kişi", "The one they rely on"),
   t("Projede gösterdiğin çabayı hatırlayan yöneticin yeni bir sorumluluk öneriyor.", "Remembering the project you took on, your manager offers a bigger role."),
   [ch("lead", "Üstlen", "Take the lead", energy=-20, stress=10, performance=15, balance=200),
    ch("pass", "Şimdilik geç", "Not now", relationship=-3)],
   when={"after": "extra_project:accept", "minDay": 40}, weight=25, max=1)
ev("colleague_returns", "social", t("Borç ödeme zamanı", "A favour returned"),
   t("Vardiyasını devraldığın arkadaşın sana yardım etmek istiyor.", "The colleague you covered for wants to help you."),
   [ch("help", "Evraklarda yardım iste", "Ask for help with papers", documents=10, friend=8),
    ch("swap", "İzin günü iste", "Ask for a day off", leave=1)],
   when={"after": "colleague_sick:cover", "minDay": 25}, weight=25, max=1)
ev("group_friend", "social", t("Gruptan bir arkadaş", "A friend from the group"),
   t("Dil grubunda tanıştığın biri birlikte pratik yapmayı öneriyor.", "Someone from the language group suggests practising together."),
   [ch("yes", "Buluş", "Meet up", balance=-30, stress=-10, friend=12),
    ch("no", "Zamanım yok", "No time", friend=-3)],
   when={"after": "language_group:join", "minDay": 20}, weight=25, max=1)
ev("gig_client", "work", t("Müşteri geri döndü", "The client is back"),
   t("Memnun kalan müşterin daha büyük bir iş öneriyor.", "A happy client offers a larger job."),
   [ch("take", "Kabul et", "Accept", energy=-25, stress=12, performance=-5,
       then=later(15, "Büyük işin ödemesi yattı.", "The larger job paid out.", balance=520)),
    ch("decline", "Reddet", "Decline", stress=-4)],
   when={"after": "freelance_gig:take", "minDay": 30}, weight=22, max=2, cooldown=90)
ev("family_return", "social", t("Aile sofrası", "Family table"),
   t("Gittiğin düğünden sonra akrabaların seni daha sık arıyor.", "Since the wedding, relatives keep in closer touch."),
   [ch("host", "Yemeğe çağır", "Invite them over", balance=-80, family=12, energy=-8),
    ch("call", "Telefonla konuş", "Phone them", family=4)],
   when={"after": "family_wedding:attend", "minDay": 40}, weight=22, max=1)
ev("lonely_home", "social", t("Aramalar seyrekleşti", "The calls have thinned"),
   t("Ailen uzun süredir senden haber alamadı.", "Your family has not heard from you in a while."),
   [ch("visit", "Ziyaret et", "Visit", balance=-90, energy=-8, family=20, stress=-6),
    ch("text", "Kısa mesaj at", "Send a short note", family=5),
    ch("later", "Ertele", "Put it off", family=-5, stress=6)],
   when={"maxFamily": 35}, weight=30, cooldown=40, max=4)

out = pathlib.Path(__file__).resolve().parent.parent / "assets/data/events.json"
out.write_text(json.dumps(E, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
print(len(E), "events")
