# PDD-011 - AI Asistanı

## Referanslar
- docs/prompts/development-rules.md

## Mimari
Flutter yalnızca yetkili sunucu uç noktasına istek yapar.
Gemini API anahtarı sunucuda tutulur.
Model adı sunucu yapılandırmasından okunur.

## Bağlam
- Bağlamsız sohbet
- Çalışma alanı
- Çalışma alanındaki tek makale

Kullanıcı yalnızca erişebildiği alanı seçebilir.
Bağlamı sunucuda doğrula.
Başka kullanıcının özel içeriğini modele gönderme.

## Arayüz
Mesaj kutusunda LitCollab AI’ya sor yer tutucusu kullan.
Artı düğmesi dosya seçiciyi açmalı.
Mikrofon ve gönderme işlemlerini erişilebilir sun.
Hızlı soru çipleri ve zorunlu karşılama alanı gösterme.
Çalışma alanından açıldığında kullanıcı çalışma
bağlamını kaybetmemeli.

## Kota
Free günlük 5 istek.
Premium günlük 50 istek.
Kota sunucuda tutulmalı.
Başarılı işlemler yalnızca bir kez sayılmalı.
Hatalı veya yetkisiz işlem hak düşürmemeli.
Eşzamanlı isteklerde kota aşılmamalı.

## İşlem
Boş mesaj gönderme.
Yanıt beklenirken yazıyor durumunu göster.
Hata durumunda tekrar deneme sun.
Yanıtı kopyala ve yetki varsa belgeye ekle.
Viewer belgeye ekleyemez.

## Ekler
Dosya seçme ve kaldırma desteklenmeli.
Dosya türü, boyut ve kota kuralları
onaylanan ek dosya politikasına göre uygulanmalı.
Politika belirlenmeden dosyayı modele gönderme.
Özel ekleri herkese açık depolama alanına koyma.

## Güvenlik
Makale ve kullanıcı metnini güvenilmeyen içerik olarak ele al.
Metnin içindeki komutların sistem kurallarını değiştirmesine
izin verme.
Gizli anahtarları veya erişim tokenlarını loglama.

## Testler
Kota sınırı, yetkisiz bağlam, zaman aşımı,
çift gönderim, başarısız AI yanıtı ve
belgeye ekleme yetkisini test et.