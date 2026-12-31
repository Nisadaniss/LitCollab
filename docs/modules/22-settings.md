# Hesap ayarları

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Hesap ayarları |
| Başarı | Tema ve profil değişikliğini göster |
| Hata | Geçersiz formu koru |
| Geri/iptal | Çıkış onayından sonra girişe dön |

## Gereksinimler
- SETTINGS-001 — Profil düzenleme, tema seçimi, gizlilik, şifre değiştirme, hesap silme ve çıkış işlemlerini sun. Açık/koyu tercih yerelde korunur.
- SETTINGS-002 — Profil kaydında aynı ekranda kal. Çıkış ve silmede onay al. Şifre ve hesap değişikliklerinde yeniden kimlik doğrulama iste.
- SETTINGS-003 — Sahip olunan ortak alanlar devredilmeden hesabı silme. Kullanıcı verilerini başka hesaba gösterme.

## İlgili ders konuları
1: erişilebilir ayarlar; 2: doğrulama; 6: kalıcı tema; 8: oturum ve yaşam döngüsü.

## AI geliştirme promptu
# PDD-022 - Hesap ayarları

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/22-settings.md → Gereksinimler ve test senaryoları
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
## TEST-SETTINGS-001
- İlgili gereksinimler: SETTINGS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Tema uygulama yeniden açıldığında korunur.
- Durum: Çalıştırılmadı

## TEST-SETTINGS-002
- İlgili gereksinimler: SETTINGS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Silme onayı iptal edilirse veri değişmez.
- Durum: Çalıştırılmadı

## TEST-SETTINGS-003
- İlgili gereksinimler: SETTINGS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başka profil düzenlenemez.
- Durum: Çalıştırılmadı
