# task-detail ekranı

## Düzen ve davranış
Başlık, açıklama, son tarih, atanan kişi, durum, geçmiş ve yorumları göster. Yetkiye göre kabul, ret ve tamamlama eylemlerini sun.

## Kaynaklar
`promts/modules/tasks/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Ortak çalışma → Görevler |
| Başarı | Atama veya durum değişiminden sonra listeyi güncelle |
| Hata | Yetki veya ağ hatasında eski durumu koru |
| Geri/iptal | Görev listesinden aynı çalışmaya dön |

İlgili modül gereksinimleri TASKS-001, TASKS-002, TASKS-003, TASKS-004. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-TASKS-001, TEST-TASKS-002, TEST-TASKS-003.
