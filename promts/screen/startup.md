# startup ekranı

## Düzen ve davranış
Firebase başlatma durumunu göster. Oturum yoksa girişe, varsa ana sayfaya geç. Başlatma hatasında açıklama ve yeniden deneme sun.

## Kaynaklar
`promts/modules/project-setup/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Uygulama açılışı |
| Başarı | Oturuma göre giriş veya ana sayfa |
| Hata | Eksik yapılandırmayı göster |
| Geri/iptal | Kök sekmeye dön |

İlgili modül gereksinimleri PROJECT_SETUP-001, PROJECT_SETUP-002, PROJECT_SETUP-003, PROJECT_SETUP-004. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-PROJECT_SETUP-001, TEST-PROJECT_SETUP-002, TEST-PROJECT_SETUP-003.
