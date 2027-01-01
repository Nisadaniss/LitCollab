# paper-analysis ekranı

## Düzen ve davranış
Analiz et ile başlat. Sonuçta amaç, yöntem, veri kümesi, bulgular, sınırlılıklar ve anahtar kelimeleri bölümler halinde göster. Hazır analizi yeniden çağırma.

## Kaynaklar
`promts/modules/paper-analysis/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Okuyucu veya çalışma → Analiz et |
| Başarı | Hazır analizi göster ve bildirim oluştur |
| Hata | Hata durumunda kontrollü tekrar sun |
| Geri/iptal | Başlangıç ekranına dön |

İlgili modül gereksinimleri PAPER_ANALYSIS-001, PAPER_ANALYSIS-002. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-PAPER_ANALYSIS-001, TEST-PAPER_ANALYSIS-002, TEST-PAPER_ANALYSIS-003.
