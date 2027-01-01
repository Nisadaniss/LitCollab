# home geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/home.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Ana Sayfa |
| Başarı | Devam kartından çalışmayı aç; İncele ile yayını aç |
| Hata | Akış hatasında tekrar sun |
| Geri/iptal | Detaydan ana sayfaya dön |

## Gereksinimler
- HOME-001 — Üstte Kaldığın yerden devam et kartı, altında en yeni herkese açık taramalar bulunur. Akışın üstüne Paylaşılanlar başlığı, hızlı işlem kartları veya Keşfet sekmeleri ekleme.
- HOME-002 — Devam kartı son açılan ve erişimi süren çalışmayı açar. Çalışma yoksa İlk çalışmanı oluştur düğmesi yeni çalışma ekranına gider.
- HOME-003 — Yayın kartında yazar, bölüm, tarih, başlık, açıklama ve etkileşimler gösterilir. İncele yayın detayını açar; kaydet ve beğen ortak veriyi günceller.

## İlgili ders konuları
1: farklı ekranlar; 2: boş akış; 3: sayfalama; 7: eski veriyi işaretleme ve başarısız beğeniyi geri alma.

### 1. hafta · ana sayfa ve devam kartı
Uygulama: Dar ekran, büyük yazı, erişilebilir etiket ve bağlantı durumunu destekle.

Doğrulama: Dar ekranda taşmayı, büyük metni ve bağlantı kesildiğinde açıklamayı kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 2. hafta · ana sayfa ve devam kartı
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · ana sayfa ve devam kartı
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · ana sayfa ve devam kartı
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-HOME-001
- İlgili gereksinimler: HOME-001, HOME-003
- Senaryo ve beklenen sonuç: Private yayın akışta görünmez.
- Durum: Çalıştırılmadı

### TEST-HOME-002
- İlgili gereksinimler: HOME-002
- Senaryo ve beklenen sonuç: Son çalışma erişimi kaldırıldıysa özel başlık gösterilmez.
- Durum: Çalıştırılmadı

### TEST-HOME-003
- İlgili gereksinimler: HOME-003
- Senaryo ve beklenen sonuç: Başarısız beğeni önceki duruma döner.
- Durum: Çalıştırılmadı
