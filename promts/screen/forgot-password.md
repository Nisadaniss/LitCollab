# forgot-password ekranı

## Düzen ve davranış
E-posta alanı ve sıfırlama bağlantısı gönderme düğmesi göster. Sonuçta hesabın varlığını açıklamayan mesaj ve girişe dönüş sun.

## Kaynaklar
`promts/modules/authentication/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Giriş veya Profil → Çıkış |
| Başarı | Başarılı girişte ana sayfa |
| Hata | Formu koru, hata göster |
| Geri/iptal | Kayıt ve sıfırlamadan girişe dön |

İlgili modül gereksinimleri AUTHENTICATION-001, AUTHENTICATION-002, AUTHENTICATION-003, AUTHENTICATION-004, AUTHENTICATION-005. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-AUTHENTICATION-001, TEST-AUTHENTICATION-002, TEST-AUTHENTICATION-003.
