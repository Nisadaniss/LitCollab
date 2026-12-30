# PDD-003 - Authentication

## Referanslar
- docs/prompts/development-rules.md
- docs/06-authentication-authorization.md

## Kapsam
Giriş, kayıt, şifre sıfırlama, oturum yönetimi ve çıkış.

## Kayıt
Alanlar sırasıyla
1. İsteğe bağlı profil fotoğrafı
2. Ad soyad
3. E-posta
4. Üniversite
5. Bölüm
6. Şifre
7. Şifre tekrarı
8. Kullanım koşulları onayı

Kurallar
- Ad, üniversite ve bölüm boş olamaz.
- E-posta biçimi doğrulanır.
- Şifre en az 8 karakter olmalı.
- Şifre en az bir harf ve bir rakam içermeli.
- Şifre tekrarı eşleşmeli.
- Kullanım koşulları onaylanmalı.
- Yeni kullanıcı Free plan ile oluşturulmalı.
- Kayıt tamamlanınca ana sayfaya gidilmeli.

## Giriş
- Firebase Authentication kullan.
- Şifreyi göster/gizle seçeneği sun.
- Hatalı girişte ortak hata mesajı göster.
- İşlem sürerken giriş düğmesini devre dışı bırak.
- Ağ hatasını yanlış şifre hatasından ayır.
- Oturum açıksa kullanıcıyı ana sayfaya yönlendir.

## Şifre Sıfırlama
Kayıtlı e-posta olup olmadığını açıklamayan
ortak bir onay mesajı göster.

## Oturum
- Oturum durumunu tek bir AuthRepository üzerinden yönet.
- Korumalı ekranları oturum durumuna göre aç.
- Oturum geçersizse yeniden giriş iste.
- Çıkışta kullanıcıya ait geçici veriyi temizle.
- Gönderilmemiş taslaklar için güvenli saklama
  ve kullanıcıya göre erişim ayrımını koru.

## Ekran Durumları
Başlangıç, işlem sürüyor, başarılı, doğrulama hatası,
ağ hatası ve oturum süresi doldu durumlarını ele al.

## Testler
- Geçerli kayıt
- Geçersiz e-posta
- Zayıf şifre
- Şifre uyuşmazlığı
- Aynı e-posta
- Hatalı giriş
- Başarılı çıkış
- Oturum geri yükleme
- Ağ kesintisi
- Çift gönderim

## Çıktı
AuthService, AuthRepository, AuthViewModel,
giriş/kayıt/sıfırlama ekranları ve testleri oluştur.