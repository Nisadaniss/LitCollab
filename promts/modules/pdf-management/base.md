# pdf-management geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/pdf-upload.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Kaynak ekle → Cihazdan PDF |
| Başarı | Başarıda kaynak listesine ekle |
| Hata | İlerlemeyi sonlandır, hata ve tekrar sun |
| Geri/iptal | Çalışma ekranında kal |

## Gereksinimler
- PDF_MANAGEMENT-001 — Çalışma kaynaklarına ekle penceresinde arXiv ve cihazdan PDF seçenekleri bulunur. Free kullanıcı aynı anda en fazla 4 aktif farklı PDF tutabilir. Silinen dosya yer açar; tekrar yükleme aktif sayıya dahil edilir. Premium için uygulama adet sınırı yoktur. Eşzamanlı yüklemelerde sunucu kotayı atomik denetler.
- PDF_MANAGEMENT-002 — Dosya başına en fazla 10 MB ve 15 sayfa sınırını hem istemcide hem Spring Boot üzerinde doğrula. Dosya uzantısına güvenme; PDFBox ile içeriği ve sayfa sayısını kontrol et.
- PDF_MANAGEMENT-003 — Spring Boot yalnızca PDF yükleme, indirme ve metin çıkarma işlemlerini yapar. Dosyaları bilgisayarın özel dizininde tut. Firebase ID tokenını doğrula, çalışma üyeliğini ve planı güvenilir kaynaktan kontrol et.
- PDF_MANAGEMENT-004 — Yükleme ilerlemesini göster. Başarıdan sonra çalışma kaynaklarına dön; hata veya bağlantı kesilmesinde tamamlandı gösterme. Dosya erişiminde her istekte yetkiyi doğrula.
- PDF_MANAGEMENT-005 — PDF dosyaları yayınlara eklenmez. Sunucu adresi ve dosya dizini yapılandırmadan alınır. Geliştirme bilgisayarındaki yerel sunucu sadece erişebilen test cihazlarında çalışır. Ev veya okul dışından erişim, HTTPS ve sunum dağıtımı kararlaştırılmadı.

## İlgili ders konuları
3: timeout ve belirsiz sonuç; 6: dosya bütünlüğü; 7: yinelenen yüklemeyi önleme; 8: ekran kapansa da yükleme durumunu izleme.

### 3. hafta · PDF yükleme ve indirme
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 6. hafta · PDF yükleme ve indirme
Uygulama: Kalıcı kullanıcı verisiyle önbelleği ayır. Yerel kayıt kimliğini, şema sürümünü ve veri doğrulamasını koru.

Doğrulama: Uygulamayı yeniden aç. Eksik veya bozuk kayıt ve eski şema sürümünde geçerli kullanıcı verisinin kaybolmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · PDF yükleme ve indirme
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · PDF yükleme ve indirme
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-PDF_MANAGEMENT-001
- İlgili gereksinimler: PDF_MANAGEMENT-002
- Senaryo ve beklenen sonuç: Geçersiz veya 15 sayfayı aşan PDF reddedilir.
- Durum: Çalıştırılmadı

### TEST-PDF_MANAGEMENT-002
- İlgili gereksinimler: PDF_MANAGEMENT-003, PDF_MANAGEMENT-004
- Senaryo ve beklenen sonuç: Yetkisiz kullanıcı dosyayı indiremez.
- Durum: Çalıştırılmadı

### TEST-PDF_MANAGEMENT-003
- İlgili gereksinimler: PDF_MANAGEMENT-001, PDF_MANAGEMENT-003
- Senaryo ve beklenen sonuç: Beşinci Free yükleme reddedilir; eşzamanlı istekler kotayı aşamaz.
- Durum: Çalıştırılmadı

### TEST-PDF_MANAGEMENT-004
- İlgili gereksinimler: PDF_MANAGEMENT-004
- Senaryo ve beklenen sonuç: Bağlantı kesilince kaynak tamamlandı görünmez.
- Durum: Çalıştırılmadı
