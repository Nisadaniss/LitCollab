# PDD-004 - Rol ve Yetki Yönetimi

## Referanslar
- docs/prompts/development-rules.md
- docs/06-authentication-authorization.md

## Roller
Platform
- System Admin

Çalışma alanı
- Owner
- Admin
- Member
- Viewer

## Yetki Matrisi
Owner
- Alanı düzenler ve siler.
- Üye davet eder ve çıkarır.
- Rol değiştirir ve sahipliği devreder.
- Görev atar.
- Yayın yapar.
- Belgeyi düzenler.

Admin
- Üye davet eder.
- Member ve Viewer üyeleri çıkarır.
- Görev atar.
- Yayın yapar.
- Belgeyi düzenler.
- Owner rolünü değiştiremez.
- Alanı silemez.

Member
- Belgeyi okur ve düzenler.
- Kaynak ekler.
- Yorum yazar.
- Kendisine atanan görevi yönetir.
- Başkasına görev atayamaz.

Viewer
- Belgeyi ve kaynakları okur.
- Yorum yazabilir.
- AI sohbetini kullanabilir.
- Belgeyi düzenleyemez.
- Görev atayamaz.

## Güvenlik
- Yetkiyi yalnızca arayüzde kontrol etme.
- Firestore Security Rules içinde erişimi doğrula.
- Storage kurallarında çalışma üyeliğini doğrula.
- Sunucu fonksiyonlarında kimliği ve rolü doğrula.
- İstemcinin gönderdiği role güvenme.
- Kullanıcı kendi rolünü yükseltemez.
- Üye olmayan kullanıcı özel alan verisini okuyamaz.
- Sahipliği devretmeden alan sahibi ayrılamaz.

## Plan Kontrolü
Free makale araması açık.
Free PDF yüklemesi en fazla 4.
Premium özellikleri sunucuda doğrulanır.
Plan değişiklikleri yalnızca kontrollü sunucu
işlemi üzerinden uygulanır.

## Ekran
Üye listesinde role uygun işlemler göster.
Owner rol değişikliği ekranına erişebilir.
Yetkisiz doğrudan bağlantılarda erişimi reddet.

## Testler
Her rol için okuma, oluşturma, güncelleme ve silme
izinlerini ayrı ayrı test et.
İstemciyi atlayarak yapılan yetkisiz istekleri test et.
Başka kullanıcının profiline yazma girişimini reddet.