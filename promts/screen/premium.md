# premium ekranı

## Düzen ve davranış
Mevcut planı, günlük AI kullanımını ve Free/Premium farklarını göster. Demo geçişini onayla veya vazgeç. Kart alanı yoktur; başarı Premium ekranında kalır.

## Kaynaklar
`promts/modules/premium/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Profil → Üyelik ve Premium veya Free sınırı bildirimi → Premium |
| Başarı | Demo planını güncelle; sonucu Premium ekranında göster |
| Hata | Planı değiştirme, ekranda kal ve hata göster |
| Geri/iptal | Önceki ekrana dön |

İlgili modül gereksinimleri PREMIUM-001, PREMIUM-002, PREMIUM-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-PREMIUM-001, TEST-PREMIUM-002, TEST-PREMIUM-003.
