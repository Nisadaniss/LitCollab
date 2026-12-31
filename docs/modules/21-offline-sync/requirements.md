# Çevrimdışı senkronizasyon - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Belge editörü ve bağlantı geri dönüşü |
| Başarı | Onaylanan işlemi kuyruktan çıkar |
| Hata | Taslağı koru, çakışmayı bildir |
| Geri/iptal | Taslağı ilgili belgede geri yükle |

## Kapsam ve iş kuralları
- OFFLINE_SYNC-001 — SQLite taslakları kullanıcı ve kayıt kimliğiyle ayır. Önbellek ve kullanıcı taslağını ayrı tut; son alınma zamanını göster.
- OFFLINE_SYNC-002 — Çevrimdışıyken belge taslağı düzenlenebilir. Rol, üyelik, yayın ve plan değişikliği sunucu onayı olmadan tamamlandı gösterilmez.
- OFFLINE_SYNC-003 — Kalıcı kuyrukta işlem kimliği ve başlangıç sürümünü tut. Yeniden bağlantıda yetkiyi ve sürümü kontrol et. Geçici hatalarda artan bekleme, kalıcı hatalarda kullanıcıya açıklama uygula.
- OFFLINE_SYNC-004 — Yanıt kaybolduysa aynı işlemi kimliğiyle sorgula. Silinen kaydı eski taslakla yeniden oluşturma. Firestore çevrimdışı yazmaları ile özel kuyruğun aynı değişikliği iki kez göndermesini önle.

## İlgili ders konuları
6: şema sürümü ve yerel veri bütünlüğü; 7: kuyruk, idempotency ve çakışma; 8: uygulama yeniden açılışı.

## Kabul ölçütleri
## TEST-OFFLINE_SYNC-001
- İlgili gereksinimler: OFFLINE_SYNC modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Uygulama kapanınca bekleyen taslak korunur.
- Durum: Çalıştırılmadı

## TEST-OFFLINE_SYNC-002
- İlgili gereksinimler: OFFLINE_SYNC modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yanıt kaybında tekrar gönderim ikinci kayıt oluşturmaz.
- Durum: Çalıştırılmadı

## TEST-OFFLINE_SYNC-003
- İlgili gereksinimler: OFFLINE_SYNC modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yetki kaybında gönderim durur ve taslak korunur.
- Durum: Çalıştırılmadı
