# ai-assistant ekranı

## Düzen ve davranış
Mesajlar ve giriş alanı ayrı kalır. Girişte solda dosya seçen +, ortada LitCollab AI’ya sor metni, sağda uygun ses/gönder eylemi bulunur. Hızlı soru çipleri gösterilmez. Çalışma içindeki panel aynı çalışmada kalır.

## Kaynaklar
`promts/modules/ai-assistant/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Çalışma editöründe mesaj kutusundaki + düğmesi |
| Başarı | Dosyayı ek listesinde göster; gönderimde AI servisine ilet |
| Hata | Dosya adını ve konuşmayı koru, sebebi göster |
| Geri/iptal | Göndermeden eki listeden kaldır; çalışma içi paneli kapatınca aynı çalışmada kal |

İlgili modül gereksinimleri AI_ASSISTANT-001, AI_ASSISTANT-002, AI_ASSISTANT-003, AI_ASSISTANT-004, AI_ASSISTANT-005. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-AI_ASSISTANT-001, TEST-AI_ASSISTANT-002, TEST-AI_ASSISTANT-003, TEST-AI_ASSISTANT-004.
