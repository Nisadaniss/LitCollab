# authentication geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/login.md`, `promts/screen/register.md`, `promts/screen/forgot-password.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Giriş veya Profil → Çıkış |
| Başarı | Başarılı girişte ana sayfa |
| Hata | Formu koru, hata göster |
| Geri/iptal | Kayıt ve sıfırlamadan girişe dön |

## Gereksinimler
- AUTHENTICATION-001 — Giriş, kayıt ve şifre sıfırlama ekranlarını oluştur. Kayıtta ad soyad, e-posta, üniversite, bölüm, şifre, tekrar ve koşul onayı alınır; fotoğraf isteğe bağlıdır.
- AUTHENTICATION-002 — E-posta biçimini, boş alanları, en az 8 karakter ve harf/rakam içeren şifreyi doğrula. Şifre göster/gizle sun.
- AUTHENTICATION-003 — E-posta doğrulaması istenmez. Başarılı kayıt Free profilini oluşturur ve ana sayfayı açar. Profil oluşturma başarısızsa oturumu koruyup güvenli yeniden deneme sun.
- AUTHENTICATION-004 — Hatalı girişte ortak mesaj göster. Şifre sıfırlama Firebase e-posta bağlantısı kullanır; hesabın varlığını açıklama. Çıkışta onay al ve oturumu kapat.
- AUTHENTICATION-005 — Yetki için uid kullan; doğrulanmamış e-posta adresini kimlik kanıtı sayma.

## İlgili ders konuları
2: Form doğrulama ve çift gönderim engeli; 3: ağ ve kimlik hatalarını ayırma; 4: oturum yönlendirmesi; 8: oturum bitince taslağı koruma.

### 2. hafta · giriş ve kayıt formları
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · giriş ve kayıt formları
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · giriş ve kayıt formları
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · giriş ve kayıt formları
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-AUTHENTICATION-001
- İlgili gereksinimler: AUTHENTICATION-003
- Senaryo ve beklenen sonuç: Geçerli kayıt doğrulama e-postası beklemeden ana sayfaya gider.
- Durum: Çalıştırılmadı

### TEST-AUTHENTICATION-002
- İlgili gereksinimler: AUTHENTICATION-002
- Senaryo ve beklenen sonuç: Geçersiz şifre ve eşleşmeyen tekrar alan altında gösterilir.
- Durum: Çalıştırılmadı

### TEST-AUTHENTICATION-003
- İlgili gereksinimler: AUTHENTICATION-003, AUTHENTICATION-004
- Senaryo ve beklenen sonuç: Ağ hatasında form korunur; çıkışta korumalı ekran açılamaz.
- Durum: Çalıştırılmadı
