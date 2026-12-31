# Free ve Premium

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Üyelik ve Premium veya Free sınırı bildirimi → Premium |
| Başarı | Demo planını güncelle; sonucu Premium ekranında göster |
| Hata | Planı değiştirme, ekranda kal ve hata göster |
| Geri/iptal | Önceki ekrana dön |

## Gereksinimler
- PREMIUM-001 — Mevcut planı, günlük AI kullanımını ve plan karşılaştırmasını göster. Free arama açık, PDF 4 farklı dosya ve AI 5/gündür. Premium AI 50/gün ve PDF adet sınırı yoktur.
- PREMIUM-002 — Premium geçişi yalnızca simülasyondur; kart veya gerçek ödeme alınmaz. Demo onayı planı güvenilir bir ortamda günceller. Güvenilir servis kararı verilene kadar yalnızca ekranda simüle edilir ve Firestore planı değiştirilmez. Başarı ekranında yeni plan ve Premium özelliklerinin etkin olduğu belirtilir. Vazgeç değişiklik yapmadan önceki ekrana döner.
- PREMIUM-003 — Free'ye dönüşte mevcut üyeleri ve belgeleri silme; limit üstündeki alana yeni üye ekleme. İstemci doğrudan plan yazamaz. Simülasyonun güvenli sunucu yetkisi kararı bekleniyor.

## İlgili ders konuları
2: onay ve işlem durumu; 3: belirsiz sonuç; 5: ortak plan durumu; 7: sunucu onayı.

## AI geliştirme promptu
# PDD-020 - Free ve Premium

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/20-premium.md → Gereksinimler ve test senaryoları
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
## TEST-PREMIUM-001
- İlgili gereksinimler: PREMIUM modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Vazgeç planı değiştirmez.
- Durum: Çalıştırılmadı

## TEST-PREMIUM-002
- İlgili gereksinimler: PREMIUM modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarılı geçiş planı günceller; onaylanan dönüş akışı izlenir.
- Durum: Çalıştırılmadı

## TEST-PREMIUM-003
- İlgili gereksinimler: PREMIUM modülündeki ilgili akış
- Senaryo ve beklenen sonuç: İzinsiz doğrudan plan yazımı reddedilir.
- Durum: Çalıştırılmadı
