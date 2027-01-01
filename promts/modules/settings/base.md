# settings geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/settings.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Hesap ayarları |
| Başarı | Tema ve profil değişikliğini göster |
| Hata | Geçersiz formu koru |
| Geri/iptal | Çıkış onayından sonra girişe dön |

## Gereksinimler
- SETTINGS-001 — Profil düzenleme, tema seçimi, gizlilik, şifre değiştirme, hesap silme ve çıkış işlemlerini sun. Açık/koyu tercih yerelde korunur.
- SETTINGS-002 — Profil kaydında aynı ekranda kal. Çıkış ve silmede onay al. Şifre ve hesap değişikliklerinde yeniden kimlik doğrulama iste.
- SETTINGS-003 — Sahip olunan ortak alanlar devredilmeden hesabı silme. Kullanıcı verilerini başka hesaba gösterme.

## İlgili ders konuları
1: erişilebilir ayarlar; 2: doğrulama; 6: kalıcı tema; 8: oturum ve yaşam döngüsü.

### 1. hafta · hesap ve tema ayarları
Uygulama: Dar ekran, büyük yazı, erişilebilir etiket ve bağlantı durumunu destekle.

Doğrulama: Dar ekranda taşmayı, büyük metni ve bağlantı kesildiğinde açıklamayı kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 2. hafta · hesap ve tema ayarları
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 6. hafta · hesap ve tema ayarları
Uygulama: Kalıcı kullanıcı verisiyle önbelleği ayır. Yerel kayıt kimliğini, şema sürümünü ve veri doğrulamasını koru.

Doğrulama: Uygulamayı yeniden aç. Eksik veya bozuk kayıt ve eski şema sürümünde geçerli kullanıcı verisinin kaybolmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · hesap ve tema ayarları
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-SETTINGS-001
- İlgili gereksinimler: SETTINGS-001
- Senaryo ve beklenen sonuç: Tema uygulama yeniden açıldığında korunur.
- Durum: Çalıştırılmadı

### TEST-SETTINGS-002
- İlgili gereksinimler: SETTINGS-002
- Senaryo ve beklenen sonuç: Silme onayı iptal edilirse veri değişmez.
- Durum: Çalıştırılmadı

### TEST-SETTINGS-003
- İlgili gereksinimler: SETTINGS-003
- Senaryo ve beklenen sonuç: Başka profil düzenlenemez.
- Durum: Çalıştırılmadı
