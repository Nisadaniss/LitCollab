# help ekranı

## Düzen ve davranış
Konu başlıkları altında aranabilir sorular ve ilgili ekrana giden başlangıç adımları sun. Bize ulaş formunda konu ve mesaj alanları bulunur.

## Kaynaklar
`promts/modules/help/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Profil → Yardım |
| Başarı | İlgili rehber bağlantısını aç veya geri bildirimi kaydet |
| Hata | Boş mesajı engelle, ağ hatasında metni koru |
| Geri/iptal | Profil ekranına dön |

İlgili modül gereksinimleri HELP-001, HELP-002. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-HELP-001, TEST-HELP-002, TEST-HELP-003.
