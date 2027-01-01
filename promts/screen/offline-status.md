# offline-status ekranı

## Düzen ve davranış
Bağlantı durumunu, yerel taslağı ve bekleyen işlemleri ilgili belge bağlamında göster. Çakışmada taslağı koru ve kullanıcıya bildir.

## Kaynaklar
`promts/modules/offline-sync/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Belge editörü ve bağlantı geri dönüşü |
| Başarı | Onaylanan işlemi kuyruktan çıkar |
| Hata | Taslağı koru, çakışmayı bildir |
| Geri/iptal | Taslağı ilgili belgede geri yükle |

İlgili modül gereksinimleri OFFLINE_SYNC-001, OFFLINE_SYNC-002, OFFLINE_SYNC-003, OFFLINE_SYNC-004. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-OFFLINE_SYNC-001, TEST-OFFLINE_SYNC-002, TEST-OFFLINE_SYNC-003.
