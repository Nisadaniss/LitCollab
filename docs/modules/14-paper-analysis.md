# Makale analizi

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Okuyucu veya çalışma → Analiz et |
| Başarı | Hazır analizi göster ve bildirim oluştur |
| Hata | Hata durumunda kontrollü tekrar sun |
| Geri/iptal | Başlangıç ekranına dön |

## Gereksinimler
- PAPER_ANALYSIS-001 — Analiz et düğmesiyle başlat; kaynağı eklemek otomatik analiz başlatmaz. Amaç, yöntem, veri kümesi, temel bulgular, sınırlılıklar ve anahtar kelimeleri göster.
- PAPER_ANALYSIS-002 — Hazır analiz varsa yeniden çağrı ve hak tüketimi yapma. Özel PDF analizini çalışma erişimiyle sınırla. Başarısız analizde hak düşmez; en fazla 3 kontrollü tekrar sun.

## İlgili ders konuları
3: uzun işlem ve hata; 7: yinelenen işlemleri önleme; 8: ekrandan çıkılsa da işlem sonucunu takip et.

## AI geliştirme promptu
# PDD-014 - Makale analizi

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/14-paper-analysis.md → Gereksinimler ve test senaryoları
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
## TEST-PAPER_ANALYSIS-001
- İlgili gereksinimler: PAPER_ANALYSIS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Önbellekteki analiz hakkı azaltmaz.
- Durum: Çalıştırılmadı

## TEST-PAPER_ANALYSIS-002
- İlgili gereksinimler: PAPER_ANALYSIS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Özel PDF analizi başka alana sızmaz.
- Durum: Çalıştırılmadı

## TEST-PAPER_ANALYSIS-003
- İlgili gereksinimler: PAPER_ANALYSIS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarısız analiz hak düşürmez.
- Durum: Çalıştırılmadı
