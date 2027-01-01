# citations ekranı

## Düzen ve davranış
Kaynaklar bölümünü Kaynakça üstünde göster. Kaynakçada numara, başlık, yazar, yıl ve varsa DOI veya bağlantı bulunur.

## Kaynaklar
`promts/modules/citations/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Okuyucuda metin seçimi veya editör |
| Başarı | Alıntıyı numarasıyla belgeye ekle |
| Hata | Geçersiz kaynakta belgeyi değiştirme |
| Geri/iptal | Seçimden önceki ekrana dön |

İlgili modül gereksinimleri CITATIONS-001, CITATIONS-002, CITATIONS-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-CITATIONS-001, TEST-CITATIONS-002, TEST-CITATIONS-003.
