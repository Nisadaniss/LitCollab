# discover geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/discover.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Keşfet |
| Başarı | İncele ile makale okuyucuyu aç |
| Hata | Boş sonuç ve arXiv hatasını ayır |
| Geri/iptal | Okuyucudan aynı sorguya dön |

## Gereksinimler
- DISCOVER-001 — Arama kutusu arXiv makalelerini arar. Paylaşılan taramalar için ayrı Keşfet alanı gösterme; açık yayınlar ana sayfadadır.
- DISCOVER-002 — Boş sorguda konu yaz uyarısı göster. Sonuç kartında başlık, yazarlar, yıl, özet ve kaynak ile Kaydet ve İncele bulunur.
- DISCOVER-003 — Aramayı geciktirerek gönder, sayfaları yükle ve eski yanıtın yeni sorguyu ezmesini engelle. Kaynak erişilemezse Tekrar dene sun.

## İlgili ders konuları
3: debounce, timeout, yanıt doğrulama; 2: boş sonuç ile hata ayrımı; 1: erişilebilir arama.

### 1. hafta · arXiv araması
Uygulama: Dar ekran, büyük yazı, erişilebilir etiket ve bağlantı durumunu destekle.

Doğrulama: Dar ekranda taşmayı, büyük metni ve bağlantı kesildiğinde açıklamayı kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 2. hafta · arXiv araması
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · arXiv araması
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-DISCOVER-001
- İlgili gereksinimler: DISCOVER-002
- Senaryo ve beklenen sonuç: Boş sorgu API çağrısı başlatmaz.
- Durum: Çalıştırılmadı

### TEST-DISCOVER-002
- İlgili gereksinimler: DISCOVER-003
- Senaryo ve beklenen sonuç: Geç gelen eski sorgu sonucu ekrana yazılmaz.
- Durum: Çalıştırılmadı

### TEST-DISCOVER-003
- İlgili gereksinimler: DISCOVER-003
- Senaryo ve beklenen sonuç: arXiv hatasında tekrar deneme ve boş sonuçta açıklama gösterilir.
- Durum: Çalıştırılmadı
