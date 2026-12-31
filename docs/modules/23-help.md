# Yardım

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Yardım |
| Başarı | İlgili rehber bağlantısını aç veya geri bildirimi kaydet |
| Hata | Boş mesajı engelle, ağ hatasında metni koru |
| Geri/iptal | Profil ekranına dön |

## Gereksinimler
- HELP-001 — Profil üzerinden Yardım ekranına gidilir. Başlarken, makale ve alıntı, çalışma, AI, gizlilik ve üyelik konularında aranabilir sorular sun.
- HELP-002 — Hızlı başlangıç adımları ilgili ekrana götürür. Bize ulaş formunda konu ve mesaj zorunludur. Başarıda onay göster; hatada mesajı koru.

## İlgili ders konuları
2: boş ve hata durumları; 4: yardım bağlantısından gezinme; 3: asenkron gönderim.

## AI geliştirme promptu
# PDD-023 - Yardım

## Görev
Bu modülün ekran ve davranışlarını docs/core/05-ui-ux-guidelines.md ve ilgili modül gereksinimlerindeki akışa göre uygula. Ekran ayrıntıları bu doküman paketinde tanımlıdır.

## Önce oku
- docs/core/00-index.md → modül tablosu ve genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- docs/modules/23-help.md → Gereksinimler ve test senaryoları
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
## TEST-HELP-001
- İlgili gereksinimler: HELP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Boş mesaj gönderilemez.
- Durum: Çalıştırılmadı

## TEST-HELP-002
- İlgili gereksinimler: HELP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarılı geri bildirim kaydedilir.
- Durum: Çalıştırılmadı

## TEST-HELP-003
- İlgili gereksinimler: HELP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Ağ hatasında mesaj korunur.
- Durum: Çalıştırılmadı
