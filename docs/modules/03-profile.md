# Profil

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Profil |
| Başarı | Özet sayıdan ilgili listeyi aç |
| Hata | Profil yüklenemezse tekrar sun |
| Geri/iptal | Profil kökünde kal |

## Gereksinimler
- PROFILE-001 — Profilde fotoğraf, adın yanında bağlantı sayısı, üniversite, bölüm, biyografi ve plan göster.
- PROFILE-002 — Aktif çalışma, kaydedilen ve bekleyen görev sayılarını profil özetinde göster; sayıya dokununca ilgili liste açılır. Ayrı Görevlerim menü satırı bulunmaz.
- PROFILE-003 — Arkadaşlarım, Kaydedilenler, Paylaşımlarım, Hesap ayarları, Üyelik ve Premium, Yardım bağlantıları gösterilir. Arkadaşlarım altında avatar önizlemesi bulunmaz.

## İlgili ders konuları
1: erişilebilir kartlar; 5: sayılar ortak Repository verisinden; 3: yükleme ve hata durumları.

## AI geliştirme promptu
# PDD-003 - Profil

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/03-profile.md → Gereksinimler ve test senaryoları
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
## TEST-PROFILE-001
- İlgili gereksinimler: PROFILE modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Bağlantı sayısı adın yanında görünür.
- Durum: Çalıştırılmadı

## TEST-PROFILE-002
- İlgili gereksinimler: PROFILE modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Görevlerim satırı ve arkadaş avatar önizlemesi görünmez.
- Durum: Çalıştırılmadı

## TEST-PROFILE-003
- İlgili gereksinimler: PROFILE modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Özet sayıları ilgili listelerle tutarlıdır.
- Durum: Çalıştırılmadı
