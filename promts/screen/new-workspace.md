# new-workspace ekranı

## Düzen ve davranış
Başlık, isteğe bağlı açıklama, tür ve görünürlük alanlarını göster. Bireysel türde Workspace Private seçilemez. Başarıda ilgili çalışmayı aç, iptalde listeye dön.

## Kaynaklar
`promts/modules/workspace/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Çalışmalar |
| Başarı | Yeni çalışma oluşturunca editörü aç |
| Hata | Formu koru, hata göster |
| Geri/iptal | Editörden çalışma listesine dön |

İlgili modül gereksinimleri WORKSPACE-001, WORKSPACE-002, WORKSPACE-003, WORKSPACE-004, WORKSPACE-005. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-WORKSPACE-001, TEST-WORKSPACE-002, TEST-WORKSPACE-003.
