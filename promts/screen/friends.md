# friends ekranı

## Düzen ve davranış
Arkadaşları ve bekleyen istekleri göster. Arkadaş bul ile ad veya bölüm üzerinden ara; gönderilen isteğin kalan süresini göster.

## Kaynaklar
`promts/modules/friendship/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Profil → Arkadaşlarım |
| Başarı | İstek durumunu ve arkadaş listesini güncelle |
| Hata | Tekrarlanan isteği reddet |
| Geri/iptal | Profile dön |

İlgili modül gereksinimleri FRIENDSHIP-001, FRIENDSHIP-002, FRIENDSHIP-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-FRIENDSHIP-001, TEST-FRIENDSHIP-002, TEST-FRIENDSHIP-003.
