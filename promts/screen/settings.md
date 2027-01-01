# settings ekranı

## Düzen ve davranış
Profil düzenleme, açık/koyu tema, gizlilik, şifre değiştirme, hesap silme ve çıkış seçeneklerini göster. Silme ve çıkışta onay al.

## Kaynaklar
`promts/modules/settings/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Profil → Hesap ayarları |
| Başarı | Tema ve profil değişikliğini göster |
| Hata | Geçersiz formu koru |
| Geri/iptal | Çıkış onayından sonra girişe dön |

İlgili modül gereksinimleri SETTINGS-001, SETTINGS-002, SETTINGS-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-SETTINGS-001, TEST-SETTINGS-002, TEST-SETTINGS-003.
