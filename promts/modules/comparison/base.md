# comparison geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/comparison.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Karşılaştırma matrisi |
| Başarı | Sonucu göster ve yetki varsa belgeye ekle |
| Hata | Geçersiz seçimde mevcut seçimi koru |
| Geri/iptal | Aynı çalışmaya dön |

## Gereksinimler
- COMPARISON-001 — Çalışmadaki analiz edilmiş en fazla 4 makaleyi seç. Analiz edilmemiş kaynakta Önce analiz et bağlantısı göster.
- COMPARISON-002 — İsteğe bağlı karşılaştırma sorusu al. Matris satırlarında makaleler, sütunlarda amaç, yöntem, veri kümesi, bulgu ve sınırlılık bulunur.
- COMPARISON-003 — Oluşturma bir AI hakkı kullanır; makaleleri tekrar analiz etme. Yetkili kullanıcı sonucu belgeye tablo olarak ekler.

## İlgili ders konuları
2: seçim doğrulama; 3: asenkron oluşturma; 5: sonuç durumu ve belge ilişkisi.

### 2. hafta · karşılaştırma matrisi
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · karşılaştırma matrisi
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · karşılaştırma matrisi
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-COMPARISON-001
- İlgili gereksinimler: COMPARISON-001
- Senaryo ve beklenen sonuç: Beşinci seçim engellenir.
- Durum: Çalıştırılmadı

### TEST-COMPARISON-002
- İlgili gereksinimler: COMPARISON-002
- Senaryo ve beklenen sonuç: Soru boşken ve doluyken matris oluşturulabilir.
- Durum: Çalıştırılmadı

### TEST-COMPARISON-003
- İlgili gereksinimler: COMPARISON-003
- Senaryo ve beklenen sonuç: Yetkisiz kullanıcı belgeye ekleyemez.
- Durum: Çalıştırılmadı
