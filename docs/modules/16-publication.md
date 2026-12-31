# Yayınlama

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Yayınla veya Profil → Paylaşımlarım |
| Başarı | Yayını oluştur ve başarı bildir |
| Hata | Formu koru, hata göster |
| Geri/iptal | Yayından çalışma belgesine veya yayın listesine dön |

## Gereksinimler
- PUBLICATION-001 — Owner ve Admin başlık, açıklama ve Public/Private görünürlük seçerek yayına alır. Yayın belge, kaynakça ve matrisi içerir; PDF dosyası veya özel dosya yolu içermez.
- PUBLICATION-002 — Public yayın ana sayfada görünür. Private yalnızca sahibine açıktır. Görünürlük değişikliğinde onay al ve erişimi yeniden denetle.
- PUBLICATION-003 — Yayın sahibi başlık ve açıklamayı düzenleyebilir, yayından kaldırabilir. Kaynak çalışma silinmez. Diğer kullanıcılar beğenir, kaydeder ve yorum yapar.

## İlgili ders konuları
2: iyimser beğeniyi geri alma; 4: erişilemeyen bağlantı; 5: ortak yayın durumu; 7: güvenli tekrar.

## AI geliştirme promptu
# PDD-016 - Yayınlama

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/16-publication.md → Gereksinimler ve test senaryoları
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
## TEST-PUBLICATION-001
- İlgili gereksinimler: PUBLICATION modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Private yapılan yayın akıştan kaldırılır.
- Durum: Çalıştırılmadı

## TEST-PUBLICATION-002
- İlgili gereksinimler: PUBLICATION modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yayın içeriğinde PDF dosyası bulunmaz.
- Durum: Çalıştırılmadı

## TEST-PUBLICATION-003
- İlgili gereksinimler: PUBLICATION modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yayından kaldırma çalışma belgesini silmez.
- Durum: Çalıştırılmadı
