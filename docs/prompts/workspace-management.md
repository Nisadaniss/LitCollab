# PDD-008 - Çalışma Alanları

## Referanslar
- docs/prompts/development-rules.md
- docs/06-authentication-authorization.md

## Çalışma Türleri
- Bireysel
- Ortak

## Oluşturma
- Başlık zorunlu, en fazla 120 karakter.
- Açıklama isteğe bağlı, en fazla 500 karakter.
- Varsayılan görünürlük Private.
- Bireysel alanda Workspace Private seçilemez.
- Oluşturan kullanıcı Owner olur.
- Alan ve sahip üyeliği atomik oluşturulur.

## Liste
Tümü, Bireysel ve Ortak filtreleri sun.
Başlık, tür, kaynak sayısı, son güncelleme,
rol ve görünürlük göster.

## Bireysel Alan
Belge düzenleme, kaynaklar, kaynakça,
AI desteği ve yayınlama sun.
Ortak alan üye ve davet yönetimini gösterme.

## Ortak Alan
- Üyeler
- AI asistanı
- Belge editörü
- Kaynaklar
- Kaynakça
- Görevler
- Yorumlar
- Sürüm geçmişi
- PDF dışa aktarma

Görevler alanından görev ekranına gidilebilmeli.
AI asistanı çalışma bağlamını koruyarak kullanılmalı.

## Üyeler
Owner ve Admin davet gönderebilir.
Free sınırı sahip dahil 3 kişidir.
Premium için şartname varsayılanı 10 kişidir.
Bekleyen davetleri de kapasite hesabına kat.
Davet oluşturma ve kabul etmede sınırı doğrula.
Aynı üyeye ikinci aktif davet gönderme.

## Gizlilik
Private alan yalnızca sahibine açık.
Workspace Private alan yalnızca üyelere açık.
Public içerik yalnızca yayınlama süreciyle açılır.
PDF dosyaları hiçbir zaman herkese açık olmaz.

## Silme
Yalnızca Owner alanı silebilir.
Onay iste.
Bağlı kayıtların temizliğini sunucuda yönet.
Yayımlanmış bağımsız kopyaların davranışını
yayınlama kurallarına göre koru.

## Testler
Alan oluşturma, rol kontrolü, kapasite,
davet kabulü, sahiplik devri ve silmeyi test et.