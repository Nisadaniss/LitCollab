# Ana sayfa

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Ana Sayfa |
| Başarı | Devam kartından çalışmayı aç; İncele ile yayını aç |
| Hata | Akış hatasında tekrar sun |
| Geri/iptal | Detaydan ana sayfaya dön |

## Gereksinimler
- HOME-001 — Üstte Kaldığın yerden devam et kartı, altında en yeni herkese açık taramalar bulunur. Akışın üstüne Paylaşılanlar başlığı, hızlı işlem kartları veya Keşfet sekmeleri ekleme.
- HOME-002 — Devam kartı son açılan ve erişimi süren çalışmayı açar. Çalışma yoksa İlk çalışmanı oluştur düğmesi yeni çalışma ekranına gider.
- HOME-003 — Yayın kartında yazar, bölüm, tarih, başlık, açıklama ve etkileşimler gösterilir. İncele yayın detayını açar; kaydet ve beğen ortak veriyi günceller.

## İlgili ders konuları
1: farklı ekranlar; 2: boş akış; 3: sayfalama; 7: eski veriyi işaretleme ve başarısız beğeniyi geri alma.

## AI geliştirme promptu
# PDD-004 - Ana sayfa

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/04-home.md → Gereksinimler ve test senaryoları
- docs/core/02-technical-architecture.md ve docs/core/04-security-and-roles.md → mimari ve yetki
- docs/core/05-ui-ux-guidelines.md ve docs/core/06-mobile-development-principles.md → ekranlar ve ders konuları
- docs/core/07-development-rules.md → değişiklik ve kod kuralları
- Veri modeli veya sorgu değişiyorsa docs/core/03-database-design.md → ilgili koleksiyonlar

## Uygulama
1. Mevcut kodu ve bağımlılıkları incele. Eksik yapılandırmayı raporla.
2. Gereksinim kimliklerine göre View, ViewModel, Repository ve Service sorumluluklarını ayır.
3. Başarılı, boş, yükleniyor, hata, iptal ve geri dönüş davranışlarını uygula.
4. Yetkiyi güvenilir veri kaynağı ve Rules/sunucu ile doğrula. İlgili ders maddelerini test et.
5. Açık karar gerektiren davranışı varsayarak uygulama. Karar kaydıyla çelişki varsa durumu bildir.

## Doğrulama
flutter analyze ve ilgili flutter test senaryolarını çalıştır. Gerekirse Firestore Emulator ve PDF API testlerini ekle. Çalıştırılamayan testleri gerekçesiyle bildir.

## Rapor
Değişen dosyaları, gereksinim/test kimliklerini, komutları, sonuçları ve kalan işleri docs/pdd-logs/development-history.md içine kaydet.

## Test senaryoları
## TEST-HOME-001
- İlgili gereksinimler: HOME modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Private yayın akışta görünmez.
- Durum: Çalıştırılmadı

## TEST-HOME-002
- İlgili gereksinimler: HOME modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Son çalışma erişimi kaldırıldıysa özel başlık gösterilmez.
- Durum: Çalıştırılmadı

## TEST-HOME-003
- İlgili gereksinimler: HOME modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarısız beğeni önceki duruma döner.
- Durum: Çalıştırılmadı
