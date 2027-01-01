# article-detail ekranı

## Düzen ve davranış
Başlık ve kaynak bilgisi üstte, okunabilir serif metin gövdede bulunur. Metin seçimi yakınında çalışma, özet ve yorum eylemleri sun. Özet önizlemesinden vazgeçmek belgeyi değiştirmez.

## Kaynaklar
`promts/modules/article-reader/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Keşfet veya çalışma kaynağı |
| Başarı | Seçili metni çalışma seçimine veya yoruma taşı |
| Hata | Metin yüklenmezse yetkili PDF seçeneği sun |
| Geri/iptal | Kaynak listesine veya aramaya dön |

İlgili modül gereksinimleri ARTICLE_READER-001, ARTICLE_READER-002, ARTICLE_READER-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-ARTICLE_READER-001, TEST-ARTICLE_READER-002, TEST-ARTICLE_READER-003.
