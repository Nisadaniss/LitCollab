# saved-items ekranı

## Düzen ve davranış
Tümü, Makaleler ve Yayınlar filtrelerini göster. Satırdan detayı aç veya kaydı kaldır. Erişim kalkmışsa içeriği gizle.

## Kaynaklar
`promts/modules/saved-items/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Profil → Kaydedilenler |
| Başarı | Makale veya yayın detayını aç |
| Hata | Erişim kalktıysa içeriği gizle |
| Geri/iptal | Aynı filtreyle listeye dön |

İlgili modül gereksinimleri SAVED_ITEMS-001, SAVED_ITEMS-002. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-SAVED_ITEMS-001, TEST-SAVED_ITEMS-002, TEST-SAVED_ITEMS-003.
