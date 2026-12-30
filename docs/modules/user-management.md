# PDD-005 - Kullanıcı ve Profil Yönetimi

## Referanslar
- docs/prompts/development-rules.md
- docs/modules/user-management.md

## Amaç
Kullanıcıların kendi profillerini ve hesap
tercihlerini güvenli biçimde yönetmesini sağla.

## Profil
- Profil fotoğrafı
- Ad soyad
- Üniversite
- Bölüm
- Biyografi
- Plan bilgisi
- Bağlantı sayısı
- Paylaşımlarım
- Kaydedilenler
- Arkadaşlarım
- Hesap ayarları
- Üyelik ve Premium
- Yardım

Profilde ayrı Görevlerim satırı gösterme.
Arkadaşlarım satırının altında avatar önizlemesi gösterme.
Bağlantı sayısını kullanıcı adının yanında göster.

## Düzenleme
- Yalnızca kullanıcı kendi profilini düzenleyebilir.
- Ad soyad boş olamaz.
- Fotoğraf seçimi için galeri ve kamera sun.
- İzin reddedilirse galeri veya fotoğrafsız devam
  gibi uygun alternatif sun.
- Fotoğraf yükleme ilerlemesini göster.
- Başarısız yüklemede eski fotoğrafı koru.

## Ayarlar
- Açık ve koyu tema
- Profil görünürlüğü
- Arkadaşlık isteği tercihi
- E-posta değiştirme
- Şifre değiştirme
- Hesabı silme
- Oturumu kapatma

E-posta, şifre ve hesap silme işlemlerinde
gereken yeniden kimlik doğrulamayı uygula.

## Yerel Saklama
Tema tercihini kalıcı sakla.
Profil düzenleme taslağını kullanıcı kimliğine göre ayır.
Parola veya erişim tokenlarını düz metin saklama.

## Hesap Silme
Onay ve yeniden kimlik doğrulama iste.
Sahip olunan ortak alanlar devredilmeden
hesap silmeyi tamamlamama.
Sunucuda ilişkili kişisel verileri temizle.

## Testler
Profil güncelleme, fotoğraf yükleme, yetkisiz düzenleme,
tema geri yükleme, ağ hatası ve hesap silmeyi test et.