# Arkadaşlık ve takip

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Arkadaşlarım |
| Başarı | İstek durumunu ve arkadaş listesini güncelle |
| Hata | Tekrarlanan isteği reddet |
| Geri/iptal | Profile dön |

## Gereksinimler
- FRIENDSHIP-001 — Arkadaşlarım ekranında ad veya bölümle ara, Arkadaş bul üzerinden istek gönder, gönderilen istekleri ve kalan süreyi göster.
- FRIENDSHIP-002 — Kendine, mevcut arkadaşa veya bekleyen isteğin sahibine ikinci istek gönderilemez. İstek 5 gün geçerlidir. Kabul iki tarafın arkadaşlığını oluşturur; reddetme veya geri alma isteği kapatır.
- FRIENDSHIP-003 — Takip yalnızca herkese açık içerik ilişkisi sağlar; özel çalışma erişimi sağlamaz.

## İlgili ders konuları
3: arama sırası; 6: sunucu zamanı; 7: atomik kabul ve tekrar önleme.

## AI geliştirme promptu
# PDD-017 - Arkadaşlık ve takip

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/17-friendship.md → Gereksinimler ve test senaryoları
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
## TEST-FRIENDSHIP-001
- İlgili gereksinimler: FRIENDSHIP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Aynı kişiye ikinci bekleyen istek oluşturulmaz.
- Durum: Çalıştırılmadı

## TEST-FRIENDSHIP-002
- İlgili gereksinimler: FRIENDSHIP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Süresi dolan istek kabul edilemez.
- Durum: Çalıştırılmadı

## TEST-FRIENDSHIP-003
- İlgili gereksinimler: FRIENDSHIP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Kabul sonrası iki taraf arkadaş listesini görür.
- Durum: Çalıştırılmadı
