# PDF yönetimi - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma → Kaynak ekle → Cihazdan PDF |
| Başarı | Başarıda kaynak listesine ekle |
| Hata | İlerlemeyi sonlandır, hata ve tekrar sun |
| Geri/iptal | Çalışma ekranında kal |

## Kapsam ve iş kuralları
- PDF_MANAGEMENT-001 — Çalışma kaynaklarına ekle penceresinde arXiv ve cihazdan PDF seçenekleri bulunur. Free kullanıcı 4 farklı PDF yükleyebilir; Premium için uygulama adet sınırı yoktur. Sayım dönemi, silme ve tekrar yükleme davranışı karar kaydında kesinleştirilmelidir.
- PDF_MANAGEMENT-002 — Dosya başına en fazla 10 MB ve 15 sayfa sınırını hem istemcide hem Spring Boot üzerinde doğrula. Dosya uzantısına güvenme; PDFBox ile içeriği ve sayfa sayısını kontrol et.
- PDF_MANAGEMENT-003 — Spring Boot yalnızca PDF yükleme, indirme ve metin çıkarma işlemlerini yapar. Dosyaları bilgisayarın özel dizininde tut. Firebase ID tokenını doğrula, çalışma üyeliğini ve planı güvenilir kaynaktan kontrol et.
- PDF_MANAGEMENT-004 — Yükleme ilerlemesini göster. Başarıdan sonra çalışma kaynaklarına dön; hata veya bağlantı kesilmesinde tamamlandı gösterme. Dosya erişiminde her istekte yetkiyi doğrula.
- PDF_MANAGEMENT-005 — PDF dosyaları yayınlara eklenmez. Sunucu adresi ve dosya dizini yapılandırmadan alınır. Geliştirme bilgisayarındaki yerel sunucu sadece erişebilen test cihazlarında çalışır. Ev veya okul dışından erişim, HTTPS ve sunum dağıtımı kararlaştırılmadı.

## İlgili ders konuları
3: timeout ve belirsiz sonuç; 6: dosya bütünlüğü; 7: yinelenen yüklemeyi önleme; 8: ekran kapansa da yükleme durumunu izleme.

## Kabul ölçütleri
## TEST-PDF_MANAGEMENT-001
- İlgili gereksinimler: PDF_MANAGEMENT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Geçersiz veya 15 sayfayı aşan PDF reddedilir.
- Durum: Çalıştırılmadı

## TEST-PDF_MANAGEMENT-002
- İlgili gereksinimler: PDF_MANAGEMENT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yetkisiz kullanıcı dosyayı indiremez.
- Durum: Çalıştırılmadı

## TEST-PDF_MANAGEMENT-003
- İlgili gereksinimler: PDF_MANAGEMENT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Beşinci Free yükleme reddedilir; eşzamanlı istekler kotayı aşamaz.
- Durum: Çalıştırılmadı

## TEST-PDF_MANAGEMENT-004
- İlgili gereksinimler: PDF_MANAGEMENT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Bağlantı kesilince kaynak tamamlandı görünmez.
- Durum: Çalıştırılmadı
