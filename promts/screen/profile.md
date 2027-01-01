# profile ekranı

## Düzen ve davranış
Fotoğraf, ad ve yanında bağlantı sayısını göster. Altında üniversite, bölüm, biyografi ve plan bulunur. Aktif çalışma, kaydedilen ve bekleyen görev özetlerini ilgili listelere bağla. Arkadaşlarım altında avatar önizlemesi ve ayrı Görevlerim satırı gösterme.

## Kaynaklar
`promts/modules/profile/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Profil |
| Başarı | Özet sayıdan ilgili listeyi aç |
| Hata | Profil yüklenemezse tekrar sun |
| Geri/iptal | Profil kökünde kal |

İlgili modül gereksinimleri PROFILE-001, PROFILE-002, PROFILE-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-PROFILE-001, TEST-PROFILE-002, TEST-PROFILE-003.
