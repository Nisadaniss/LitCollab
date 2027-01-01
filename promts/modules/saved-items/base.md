# saved-items geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/saved-items.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Kaydedilenler |
| Başarı | Makale veya yayın detayını aç |
| Hata | Erişim kalktıysa içeriği gizle |
| Geri/iptal | Aynı filtreyle listeye dön |

## Gereksinimler
- SAVED_ITEMS-001 — Profilde Kaydedilenler ekranına erişim ver. Tümü, Makaleler ve Yayınlar filtreleri bulunur. Satırdan içerik açılır veya kaldırılır.
- SAVED_ITEMS-002 — Yayın sahibi içeriği Private yapmışsa içeriği açma; artık erişilemiyor durumunu göster.

## İlgili ders konuları
5: kaydetme durumunu ortak kaynaktan yönet; 2: boş liste; 7: başarısız kaldırmayı geri al.

### 2. hafta · kaydedilenler listesi
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · kaydedilenler listesi
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · kaydedilenler listesi
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-SAVED_ITEMS-001
- İlgili gereksinimler: SAVED_ITEMS-001
- Senaryo ve beklenen sonuç: Kaydetme başka cihazda aynı hesapta görünür.
- Durum: Çalıştırılmadı

### TEST-SAVED_ITEMS-002
- İlgili gereksinimler: SAVED_ITEMS-002
- Senaryo ve beklenen sonuç: Erişimi kaldırılan yayının içeriği gösterilmez.
- Durum: Çalıştırılmadı

### TEST-SAVED_ITEMS-003
- İlgili gereksinimler: SAVED_ITEMS-001
- Senaryo ve beklenen sonuç: Kaldırma başarısızsa satır korunur.
- Durum: Çalıştırılmadı
