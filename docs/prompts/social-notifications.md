# PDD-014 - Arkadaşlık ve Bildirimler

## Arkadaşlık
Kullanıcılar ad, üniversite veya bölüm üzerinden aranabilir.
Kendi kendine istek gönderilemez.
Aynı kişiye ikinci bekleyen istek gönderilemez.
Zaten arkadaş olan kişiler tekrar eklenemez.

## İstek
Gönder, kabul et, reddet ve geri al işlemlerini uygula.
İstekler 5 gün geçerlidir.
Süreyi sunucu zamanından hesapla.
Süresi dolan istekler kabul edilemez.
Zamanlanmış sunucu işi eski istekleri temizler.

## Takip
Takip ve bırakma işlemlerini destekle.
Takip ilişkisi özel çalışma erişimi sağlamaz.

## Bildirimler
- Arkadaşlık isteği
- Arkadaşlık kabulü
- Çalışma daveti
- Görev ataması
- Görev durumu
- Yorum
- Makale ekleme
- Analiz tamamlanması
- Beğeni
- Rol değişikliği

## Ekran
Okunmamış sayısını ortak durumdan hesapla.
Tümünü okundu yap işlemi sun.
Bildirime dokununca ilgili kaydı aç.
Oturum ve erişim iznini tekrar doğrula.

## FCM
Bildirim içeriğinde özel belge metni veya
özel PDF bağlantısı taşıma.
FCM teslimi başarısız olsa bile uygulama içi
bildirim kaydı korunmalı.

## Testler
İstek tekrarı, süre dolması, kabul,
yetkisiz bildirim erişimi, okundu durumu
ve geçersiz doğrudan bağlantıyı test et.