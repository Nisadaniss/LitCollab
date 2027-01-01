# premium geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/premium.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Üyelik ve Premium veya Free sınırı bildirimi → Premium |
| Başarı | Demo planını güncelle; sonucu Premium ekranında göster |
| Hata | Planı değiştirme, ekranda kal ve hata göster |
| Geri/iptal | Önceki ekrana dön |

## Gereksinimler
- PREMIUM-001 — Mevcut planı, günlük AI kullanımını ve plan karşılaştırmasını göster. Free arama açık, PDF 4 farklı dosya ve AI 5/gündür. Premium AI 50/gün ve PDF adet sınırı yoktur.
- PREMIUM-002 — Premium geçişi yalnızca simülasyondur; kart veya gerçek ödeme alınmaz. Demo onayı planı güvenilir bir ortamda günceller. Güvenilir servis kararı verilene kadar yalnızca ekranda simüle edilir ve Firestore planı değiştirilmez. Başarı ekranında yeni plan ve Premium özelliklerinin etkin olduğu belirtilir. Vazgeç değişiklik yapmadan önceki ekrana döner.
- PREMIUM-003 — Free'ye dönüşte mevcut üyeleri ve belgeleri silme; limit üstündeki alana yeni üye ekleme. İstemci doğrudan plan yazamaz. Simülasyonun güvenli sunucu yetkisi kararı bekleniyor.

## İlgili ders konuları
2: onay ve işlem durumu; 3: belirsiz sonuç; 5: ortak plan durumu; 7: sunucu onayı.

### 2. hafta · Free/Premium simülasyonu
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · Free/Premium simülasyonu
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · Free/Premium simülasyonu
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · Free/Premium simülasyonu
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-PREMIUM-001
- İlgili gereksinimler: PREMIUM-002
- Senaryo ve beklenen sonuç: Vazgeç planı değiştirmez.
- Durum: Çalıştırılmadı

### TEST-PREMIUM-002
- İlgili gereksinimler: PREMIUM-002, PREMIUM-003
- Senaryo ve beklenen sonuç: Başarılı geçiş planı günceller; onaylanan dönüş akışı izlenir.
- Durum: Çalıştırılmadı

### TEST-PREMIUM-003
- İlgili gereksinimler: PREMIUM-003
- Senaryo ve beklenen sonuç: İzinsiz doğrudan plan yazımı reddedilir.
- Durum: Çalıştırılmadı
