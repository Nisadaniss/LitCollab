# publication-detail ekranı

## Düzen ve davranış
Yayın başlığı, yazar, belge, kaynakça ve varsa karşılaştırmayı göster. Özel PDF dosyası veya yolu gösterilmez. Yetkiye göre beğen, kaydet, yorum ve düzenleme eylemlerini sun.

## Kaynaklar
`promts/modules/publication/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Yayınla veya Profil → Paylaşımlarım |
| Başarı | Yayını oluştur ve başarı bildir |
| Hata | Formu koru, hata göster |
| Geri/iptal | Yayından çalışma belgesine veya yayın listesine dön |

İlgili modül gereksinimleri PUBLICATION-001, PUBLICATION-002, PUBLICATION-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-PUBLICATION-001, TEST-PUBLICATION-002, TEST-PUBLICATION-003.
