# Üye ve rol yönetimi

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Ortak çalışma → Üyeler → ilgili üye veya Davet et |
| Başarı | Daveti veya rol değişikliğini üyeler listesinde göster |
| Hata | Yetki veya kapasite hatasında mevcut listeyi koru |
| Geri/iptal | Aynı çalışma alanına dön |

## Gereksinimler
- MEMBERS_ROLES-001 — Üyeler ekranında aktif ve bekleyen davetleri, rolü ve kapasiteyi göster. Owner ve Admin arkadaşlarını davet edebilir.
- MEMBERS_ROLES-002 — Free sınırı sahip dahil 3, Premium varsayılanı 10 kişidir. Bekleyen davetleri kapasite hesabına kat ve kabul sırasında tekrar kontrol et.
- MEMBERS_ROLES-003 — Yalnızca Owner rol değiştirir veya sahipliği devreder. Admin yalnızca Member ve Viewer üyeleri çıkarabilir. Rol değişikliği sunucuda doğrulanır.

## İlgili ders konuları
2: işlem sırasında tekrar basmayı önleme; 4: rol kontrollü geçiş; 5: üyelik tek kaynaktan; 7: eşzamanlı kapasite kontrolü.

## AI geliştirme promptu
# PDD-008 - Üye ve rol yönetimi

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/08-members-roles.md → Gereksinimler ve test senaryoları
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
## TEST-MEMBERS_ROLES-001
- İlgili gereksinimler: MEMBERS_ROLES modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Dolu alanda davet kabulü reddedilir.
- Durum: Çalıştırılmadı

## TEST-MEMBERS_ROLES-002
- İlgili gereksinimler: MEMBERS_ROLES modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Admin Owner rolünü değiştiremez.
- Durum: Çalıştırılmadı

## TEST-MEMBERS_ROLES-003
- İlgili gereksinimler: MEMBERS_ROLES modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Davet iptalinde kapasite ve liste güncellenir.
- Durum: Çalıştırılmadı
