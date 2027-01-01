# project-setup geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/startup.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Uygulama açılışı |
| Başarı | Oturuma göre giriş veya ana sayfa |
| Hata | Eksik yapılandırmayı göster |
| Geri/iptal | Kök sekmeye dön |

## Gereksinimler
- PROJECT_SETUP-001 — Mevcut Flutter projesini ve Android yapılandırmasını incele. lib/core, models, providers, repositories, screens, services ve widgets dizinlerini koru.
- PROJECT_SETUP-002 — Temel gezinmede oturum yokken giriş, oturum varken ana sayfa açılır. Alt menü Ana Sayfa, Bildirimler, Keşfet, Çalışmalar, AI ve Profil sekmelerinden oluşur.
- PROJECT_SETUP-003 — Firebase Auth ve Firestore yapılandırmasını tek yerde başlat. Gizli servis hesabı anahtarını Flutter'a veya Git'e koyma. PDF sunucusu adresini ortam yapılandırmasından al.
- PROJECT_SETUP-004 — Bordo-antrasit açık/koyu tema ve L simgesini hazırla. Yapılandırma eksikse açıklayıcı ekran göster; sahte bağlantı kurma.

## İlgili ders konuları
1: Ekran boyutu ve metin ölçeği; 2: yükleme/boş/hata bileşenleri; 4: oturum yönlendirmesi; 5: Repository ve ChangeNotifier ayrımı; 8: yaşam döngüsü temizliği.

### 1. hafta · uygulama başlangıcı ve alt gezinme
Uygulama: Dar ekran, büyük yazı, erişilebilir etiket ve bağlantı durumunu destekle.

Doğrulama: Dar ekranda taşmayı, büyük metni ve bağlantı kesildiğinde açıklamayı kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 2. hafta · uygulama başlangıcı ve alt gezinme
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · uygulama başlangıcı ve alt gezinme
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · uygulama başlangıcı ve alt gezinme
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · uygulama başlangıcı ve alt gezinme
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-PROJECT_SETUP-001
- İlgili gereksinimler: PROJECT_SETUP-002
- Senaryo ve beklenen sonuç: Oturum yokken giriş açılır; oturum varsa ana sayfa açılır.
- Durum: Çalıştırılmadı

### TEST-PROJECT_SETUP-002
- İlgili gereksinimler: PROJECT_SETUP-003
- Senaryo ve beklenen sonuç: Eksik yapılandırmada hata görünür ve uygulama çökmez.
- Durum: Çalıştırılmadı

### TEST-PROJECT_SETUP-003
- İlgili gereksinimler: PROJECT_SETUP-004
- Senaryo ve beklenen sonuç: Tema yeniden açılışta korunur; küçük ekranda taşma oluşmaz.
- Durum: Çalıştırılmadı
