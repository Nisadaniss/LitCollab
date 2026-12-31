# Keşfet

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Keşfet |
| Başarı | İncele ile makale okuyucuyu aç |
| Hata | Boş sonuç ve arXiv hatasını ayır |
| Geri/iptal | Okuyucudan aynı sorguya dön |

## Gereksinimler
- DISCOVER-001 — Arama kutusu arXiv makalelerini arar. Paylaşılan taramalar için ayrı Keşfet alanı gösterme; açık yayınlar ana sayfadadır.
- DISCOVER-002 — Boş sorguda konu yaz uyarısı göster. Sonuç kartında başlık, yazarlar, yıl, özet ve kaynak ile Kaydet ve İncele bulunur.
- DISCOVER-003 — Aramayı geciktirerek gönder, sayfaları yükle ve eski yanıtın yeni sorguyu ezmesini engelle. Kaynak erişilemezse Tekrar dene sun.

## İlgili ders konuları
3: debounce, timeout, yanıt doğrulama; 2: boş sonuç ile hata ayrımı; 1: erişilebilir arama.

## AI geliştirme promptu
# PDD-005 - Keşfet

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/05-discover.md → Gereksinimler ve test senaryoları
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
## TEST-DISCOVER-001
- İlgili gereksinimler: DISCOVER modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Boş sorgu API çağrısı başlatmaz.
- Durum: Çalıştırılmadı

## TEST-DISCOVER-002
- İlgili gereksinimler: DISCOVER modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Geç gelen eski sorgu sonucu ekrana yazılmaz.
- Durum: Çalıştırılmadı

## TEST-DISCOVER-003
- İlgili gereksinimler: DISCOVER modülündeki ilgili akış
- Senaryo ve beklenen sonuç: arXiv hatasında tekrar deneme ve boş sonuçta açıklama gösterilir.
- Durum: Çalıştırılmadı
