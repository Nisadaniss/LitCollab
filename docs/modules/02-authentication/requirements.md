# Kimlik doğrulama - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Giriş veya Profil → Çıkış |
| Başarı | Başarılı girişte ana sayfa |
| Hata | Formu koru, hata göster |
| Geri/iptal | Kayıt ve sıfırlamadan girişe dön |

## Kapsam ve iş kuralları
- AUTHENTICATION-001 — Giriş, kayıt ve şifre sıfırlama ekranlarını oluştur. Kayıtta ad soyad, e-posta, üniversite, bölüm, şifre, tekrar ve koşul onayı alınır; fotoğraf isteğe bağlıdır.
- AUTHENTICATION-002 — E-posta biçimini, boş alanları, en az 8 karakter ve harf/rakam içeren şifreyi doğrula. Şifre göster/gizle sun.
- AUTHENTICATION-003 — E-posta doğrulaması istenmez. Başarılı kayıt Free profilini oluşturur ve ana sayfayı açar. Profil oluşturma başarısızsa oturumu koruyup güvenli yeniden deneme sun.
- AUTHENTICATION-004 — Hatalı girişte ortak mesaj göster. Şifre sıfırlama Firebase e-posta bağlantısı kullanır; hesabın varlığını açıklama. Çıkışta onay al ve oturumu kapat.
- AUTHENTICATION-005 — Yetki için uid kullan; doğrulanmamış e-posta adresini kimlik kanıtı sayma.

## İlgili ders konuları
2: Form doğrulama ve çift gönderim engeli; 3: ağ ve kimlik hatalarını ayırma; 4: oturum yönlendirmesi; 8: oturum bitince taslağı koruma.

## Kabul ölçütleri
## TEST-AUTHENTICATION-001
- İlgili gereksinimler: AUTHENTICATION modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Geçerli kayıt doğrulama e-postası beklemeden ana sayfaya gider.
- Durum: Çalıştırılmadı

## TEST-AUTHENTICATION-002
- İlgili gereksinimler: AUTHENTICATION modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Geçersiz şifre ve eşleşmeyen tekrar alan altında gösterilir.
- Durum: Çalıştırılmadı

## TEST-AUTHENTICATION-003
- İlgili gereksinimler: AUTHENTICATION modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Ağ hatasında form korunur; çıkışta korumalı ekran açılamaz.
- Durum: Çalıştırılmadı
