# pdf-upload ekranı

## Düzen ve davranış
Kaynak ekle penceresinde arXiv ve Cihazdan PDF seçeneklerini göster. Dosya seçimi, doğrulama hatası ve yükleme ilerlemesini sun. Başarıda aynı çalışmanın kaynaklarına dön.

## Kaynaklar
`promts/modules/pdf-management/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Kaynak ekle → Cihazdan PDF |
| Başarı | Başarıda kaynak listesine ekle |
| Hata | İlerlemeyi sonlandır, hata ve tekrar sun |
| Geri/iptal | Çalışma ekranında kal |

İlgili modül gereksinimleri PDF_MANAGEMENT-001, PDF_MANAGEMENT-002, PDF_MANAGEMENT-003, PDF_MANAGEMENT-004, PDF_MANAGEMENT-005. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-PDF_MANAGEMENT-001, TEST-PDF_MANAGEMENT-002, TEST-PDF_MANAGEMENT-003, TEST-PDF_MANAGEMENT-004.
