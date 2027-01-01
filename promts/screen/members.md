# members ekranı

## Düzen ve davranış
Aktif üyeleri, rolleri, bekleyen davetleri ve kapasiteyi göster. Yetkili kullanıcı Davet et eylemiyle arkadaş seçer. İptalde aynı çalışma alanına dön.

## Kaynaklar
`promts/modules/members-roles/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Ortak çalışma → Üyeler → ilgili üye veya Davet et |
| Başarı | Daveti veya rol değişikliğini üyeler listesinde göster |
| Hata | Yetki veya kapasite hatasında mevcut listeyi koru |
| Geri/iptal | Aynı çalışma alanına dön |

İlgili modül gereksinimleri MEMBERS_ROLES-001, MEMBERS_ROLES-002, MEMBERS_ROLES-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-MEMBERS_ROLES-001, TEST-MEMBERS_ROLES-002, TEST-MEMBERS_ROLES-003.
