# Karşılaştırma matrisi

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Karşılaştırma matrisi |
| Başarı | Sonucu göster ve yetki varsa belgeye ekle |
| Hata | Geçersiz seçimde mevcut seçimi koru |
| Geri/iptal | Aynı çalışmaya dön |

## Gereksinimler
- COMPARISON-001 — Çalışmadaki analiz edilmiş en fazla 4 makaleyi seç. Analiz edilmemiş kaynakta Önce analiz et bağlantısı göster.
- COMPARISON-002 — İsteğe bağlı karşılaştırma sorusu al. Matris satırlarında makaleler, sütunlarda amaç, yöntem, veri kümesi, bulgu ve sınırlılık bulunur.
- COMPARISON-003 — Oluşturma bir AI hakkı kullanır; makaleleri tekrar analiz etme. Yetkili kullanıcı sonucu belgeye tablo olarak ekler.

## İlgili ders konuları
2: seçim doğrulama; 3: asenkron oluşturma; 5: sonuç durumu ve belge ilişkisi.

## AI geliştirme promptu
# PDD-015 - Karşılaştırma matrisi

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/15-comparison.md → Gereksinimler ve test senaryoları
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
## TEST-COMPARISON-001
- İlgili gereksinimler: COMPARISON modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Beşinci seçim engellenir.
- Durum: Çalıştırılmadı

## TEST-COMPARISON-002
- İlgili gereksinimler: COMPARISON modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Soru boşken ve doluyken matris oluşturulabilir.
- Durum: Çalıştırılmadı

## TEST-COMPARISON-003
- İlgili gereksinimler: COMPARISON modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yetkisiz kullanıcı belgeye ekleyemez.
- Durum: Çalıştırılmadı
