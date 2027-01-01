# discover ekranı

## Düzen ve davranış
Arama alanı ve arXiv sonuç kartlarını göster. Kartlarda başlık, yazar, yıl, özet, kaynak, Kaydet ve İncele bulunur. Paylaşılan taramalar burada gösterilmez.

## Kaynaklar
`promts/modules/discover/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Keşfet |
| Başarı | İncele ile makale okuyucuyu aç |
| Hata | Boş sonuç ve arXiv hatasını ayır |
| Geri/iptal | Okuyucudan aynı sorguya dön |

İlgili modül gereksinimleri DISCOVER-001, DISCOVER-002, DISCOVER-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-DISCOVER-001, TEST-DISCOVER-002, TEST-DISCOVER-003.
