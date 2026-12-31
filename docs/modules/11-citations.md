# Alıntılar ve kaynakça

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Okuyucuda metin seçimi veya editör |
| Başarı | Alıntıyı numarasıyla belgeye ekle |
| Hata | Geçersiz kaynakta belgeyi değiştirme |
| Geri/iptal | Seçimden önceki ekrana dön |

## Gereksinimler
- CITATIONS-001 — Metin seçiminden Çalışmaya ekle ile alıntı oluştur. Aynı makale aynı belge içinde aynı kaynak numarasını kullanır.
- CITATIONS-002 — Kaynaklar bölümünü Kaynakça üstünde göster. Kaynakçada numara, başlık, yazar, yıl ve varsa DOI veya bağlantı bulunur.
- CITATIONS-003 — Kaynağa bağlı alıntı varsa kaynak kaldırma işlemini engelle ve nedenini açıkla.

## İlgili ders konuları
5: kaynak numarası tek kaynaktan; 6: kimlik ve tutarlılık; 7: eşzamanlı değişiklik denetimi.

## AI geliştirme promptu
# PDD-011 - Alıntılar ve kaynakça

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/11-citations.md → Gereksinimler ve test senaryoları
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
## TEST-CITATIONS-001
- İlgili gereksinimler: CITATIONS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Aynı makaleden iki alıntı aynı numarayı kullanır.
- Durum: Çalıştırılmadı

## TEST-CITATIONS-002
- İlgili gereksinimler: CITATIONS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Alıntılanan kaynak izinsiz kaldırılmaz.
- Durum: Çalıştırılmadı

## TEST-CITATIONS-003
- İlgili gereksinimler: CITATIONS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Kaynakça PDF çıktısında başlık altında yer alır.
- Durum: Çalıştırılmadı
