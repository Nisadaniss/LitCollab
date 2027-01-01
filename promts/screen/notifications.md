# notifications ekranı

## Düzen ve davranış
İstek, davet ve olayları okunma durumuyla listele. Uygun kayıtta Kabul/Reddet ve Tümünü okundu yap sun. Hedef erişimini yeniden kontrol et.

## Kaynaklar
`promts/modules/notifications/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Bildirimler |
| Başarı | Yetkili hedef kaydı aç |
| Hata | Silinmiş veya yetkisiz hedefi açıklayarak kapat |
| Geri/iptal | Bildirim listesine dön |

İlgili modül gereksinimleri NOTIFICATIONS-001, NOTIFICATIONS-002, NOTIFICATIONS-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-NOTIFICATIONS-001, TEST-NOTIFICATIONS-002, TEST-NOTIFICATIONS-003.
