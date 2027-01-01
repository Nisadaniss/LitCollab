# publication geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/publications.md`, `promts/screen/publication-detail.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Yayınla veya Profil → Paylaşımlarım |
| Başarı | Yayını oluştur ve başarı bildir |
| Hata | Formu koru, hata göster |
| Geri/iptal | Yayından çalışma belgesine veya yayın listesine dön |

## Gereksinimler
- PUBLICATION-001 — Owner ve Admin başlık, açıklama ve Public/Private görünürlük seçerek yayına alır. Yayın belge, kaynakça ve matrisi içerir; PDF dosyası veya özel dosya yolu içermez.
- PUBLICATION-002 — Public yayın ana sayfada görünür. Private yalnızca sahibine açıktır. Görünürlük değişikliğinde onay al ve erişimi yeniden denetle.
- PUBLICATION-003 — Yayın sahibi başlık ve açıklamayı düzenleyebilir, yayından kaldırabilir. Kaynak çalışma silinmez. Diğer kullanıcılar beğenir, kaydeder ve yorum yapar.

## İlgili ders konuları
2: iyimser beğeniyi geri alma; 4: erişilemeyen bağlantı; 5: ortak yayın durumu; 7: güvenli tekrar.

### 2. hafta · yayın akışı
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · yayın akışı
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · yayın akışı
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · yayın akışı
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-PUBLICATION-001
- İlgili gereksinimler: PUBLICATION-002
- Senaryo ve beklenen sonuç: Private yapılan yayın akıştan kaldırılır.
- Durum: Çalıştırılmadı

### TEST-PUBLICATION-002
- İlgili gereksinimler: PUBLICATION-001
- Senaryo ve beklenen sonuç: Yayın içeriğinde PDF dosyası bulunmaz.
- Durum: Çalıştırılmadı

### TEST-PUBLICATION-003
- İlgili gereksinimler: PUBLICATION-003
- Senaryo ve beklenen sonuç: Yayından kaldırma çalışma belgesini silmez.
- Durum: Çalıştırılmadı
