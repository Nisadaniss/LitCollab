# home ekranı

## Düzen ve davranış
Üstte Kaldığın yerden devam et kartı, altında herkese açık taramaların dikey kart akışı bulunur. Paylaşılanlar başlığı ve hızlı işlem kartları gösterilmez. Kartta yazar, bölüm, tarih, başlık ve etkileşimler yer alır.

## Kaynaklar
`promts/modules/home/base.md` içindeki ekran akışını ve gereksinimleri uygula. `promts/rules/ui-ux-guidelines.md` renk, ölçü, erişilebilirlik ve ortak bileşen kurallarını kullan. Bordo-antrasit açık/koyu temayı koru.

## Durumlar ve doğrulama
Yükleniyor, boş, hata, yetkisiz ve çevrimdışı durumları ilgili işleme göre göster. İşlem sürerken çift gönderimi engelle. İptal ve geri dönüşte mevcut bağlamı koru. Dar ekran, büyük metin ve koyu temada taşmayı kontrol et. Modülün test kimlikleriyle doğrula.

## Modül akışı ve izlenebilirlik
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Ana Sayfa |
| Başarı | Devam kartından çalışmayı aç; İncele ile yayını aç |
| Hata | Akış hatasında tekrar sun |
| Geri/iptal | Detaydan ana sayfaya dön |

İlgili modül gereksinimleri HOME-001, HOME-002, HOME-003. Ekrana uygulanabilir olanları base.md içinde izle.

Doğrulama senaryoları TEST-HOME-001, TEST-HOME-002, TEST-HOME-003.
