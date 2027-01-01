# version-history ekranı

## Düzen ve davranış
Premium sürümlerini tarih ve yazarla listele. Önizleme ve yetkili geri yükleme eylemlerini sun. Geri yükleme yeni sürüm oluşturur.

## Kaynaklar
`promts/modules/document-editor/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Bireysel veya ortak çalışma |
| Başarı | Kaydet sonrası editörde kal, PDF indir |
| Hata | Taslağı koru, çakışmayı bildir |
| Geri/iptal | Kaydedilmemiş değişiklikte çıkış onayı iste |

İlgili modül gereksinimleri DOCUMENT_EDITOR-001, DOCUMENT_EDITOR-002, DOCUMENT_EDITOR-003, DOCUMENT_EDITOR-004, DOCUMENT_EDITOR-005, DOCUMENT_EDITOR-006. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-DOCUMENT_EDITOR-001, TEST-DOCUMENT_EDITOR-002, TEST-DOCUMENT_EDITOR-003, TEST-DOCUMENT_EDITOR-004.
