# comparison ekranı

## Düzen ve davranış
Analiz edilmiş en fazla dört kaynak seçtir. İsteğe bağlı soru alanı ve amaç, yöntem, veri kümesi, bulgu, sınırlılık sütunlu matris göster. Yetkili kullanıcı belgeye ekleyebilir.

## Kaynaklar
`promts/modules/comparison/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Karşılaştırma matrisi |
| Başarı | Sonucu göster ve yetki varsa belgeye ekle |
| Hata | Geçersiz seçimde mevcut seçimi koru |
| Geri/iptal | Aynı çalışmaya dön |

İlgili modül gereksinimleri COMPARISON-001, COMPARISON-002, COMPARISON-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-COMPARISON-001, TEST-COMPARISON-002, TEST-COMPARISON-003.
