# Makale okuyucu

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Keşfet veya çalışma kaynağı |
| Başarı | Seçili metni çalışma seçimine veya yoruma taşı |
| Hata | Metin yüklenmezse yetkili PDF seçeneği sun |
| Geri/iptal | Kaynak listesine veya aramaya dön |

## Gereksinimler
- ARTICLE_READER-001 — Makale başlığı, yazar, yıl, kaynak bağlantısı ve metin göster. Çalışmaya ekle, Kaydet ve Analiz et eylemleri sun.
- ARTICLE_READER-002 — Metin seçilince Çalışmaya ekle, AI ile özetle ve yorum ekle seçeneklerini aç. Özet önce önizlenir; kullanıcı belgeye eklemeyi seçer.
- ARTICLE_READER-003 — Metin alınamazsa hata ve yetki varsa PDF görüntüleme alternatifi sun. Özel PDF'yi yalnızca çalışma üyeleri açabilir.

## İlgili ders konuları
3: metin yükleme ve hata; 4: seçimden çalışma akışına dönüş; 1: dokunarak metin seçimi alternatifi.

## AI geliştirme promptu
# PDD-006 - Makale okuyucu

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/06-article-reader.md → Gereksinimler ve test senaryoları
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
## TEST-ARTICLE_READER-001
- İlgili gereksinimler: ARTICLE_READER modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Aynı makaleden ikinci alıntı aynı kaynak numarasını kullanır.
- Durum: Çalıştırılmadı

## TEST-ARTICLE_READER-002
- İlgili gereksinimler: ARTICLE_READER modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Özet önizlemesinde vazgeç belgeyi değiştirmez.
- Durum: Çalıştırılmadı

## TEST-ARTICLE_READER-003
- İlgili gereksinimler: ARTICLE_READER modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yetkisiz PDF erişimi reddedilir.
- Durum: Çalıştırılmadı
