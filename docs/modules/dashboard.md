# PDD-006 - Ana Sayfa

## Referanslar
- docs/prompts/development-rules.md
- docs/modules/dashboard.md

## Tasarım
Bordo-antrasit tema ve L harfli LitCollab logosunu kullan.
Ana sayfa sade olmalı.

## İçerik Sırası
1. Kaldığın yerden devam et kartı
2. Paylaşılan literatür taramalarının akışı

Ana sayfada ayrı hızlı işlem kartları gösterme.
Aktif çalışma, kaydedilenler ve bekleyen görevler
özet kutularını ana sayfada gösterme.
Akışın üstüne "Paylaşılanlar" başlığı koyma.
Keşfet sekmesini ana sayfada tekrar etme.

## Devam Kartı
- Kullanıcının son açtığı yetkili çalışmayı göster.
- Başlık ve çalışma türü görünmeli.
- Dokununca ilgili çalışma açılmalı.
- Erişim kaldırılmışsa özel bilgileri gösterme.
- Çalışma yoksa İlk çalışmanı oluştur düğmesi sun.

## Yayın Akışı
- Yalnızca Public yayınları getir.
- En yeni yayınlar üstte olmalı.
- Yazar adı, avatar, bölüm, tarih göster.
- Başlık, açıklama, etiketler ve etkileşim sayılarını göster.
- Beğen, kaydet ve incele işlemlerini sun.
- Özel PDF dosyalarına bağlantı verme.
- Sayfalama uygula.

## Durum Yönetimi
Loading, success, empty ve error durumlarını ayır.
Önbellekten gösterilen verinin güncellik zamanını belirt.
İnternet yoksa bağlantı bandı göster.
Yeniden bağlanınca akışı yenile.

## Etkileşim
Beğenmede iyimser güncelleme kullanılabilir.
Sunucu reddederse eski duruma dön.
Kaydetme durumu profil ve yayın detayında tutarlı olmalı.
Private yapılan yayınları akıştan kaldır.

## Testler
Boş hesap, son çalışmaya dönüş, özel yayın erişimi,
sayfalama, çevrimdışı akış ve başarısız beğeni.