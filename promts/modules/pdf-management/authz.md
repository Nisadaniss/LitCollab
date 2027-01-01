# pdf-management erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/pdf-management/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- PDF_MANAGEMENT-002 — Dosya başına en fazla 10 MB ve 15 sayfa sınırını hem istemcide hem Spring Boot üzerinde doğrula. Dosya uzantısına güvenme; PDFBox ile içeriği ve sayfa sayısını kontrol et.
- PDF_MANAGEMENT-003 — Spring Boot yalnızca PDF yükleme, indirme ve metin çıkarma işlemlerini yapar. Dosyaları bilgisayarın özel dizininde tut. Firebase ID tokenını doğrula, çalışma üyeliğini ve planı güvenilir kaynaktan kontrol et.
- PDF_MANAGEMENT-004 — Yükleme ilerlemesini göster. Başarıdan sonra çalışma kaynaklarına dön; hata veya bağlantı kesilmesinde tamamlandı gösterme. Dosya erişiminde her istekte yetkiyi doğrula.
- PDF_MANAGEMENT-005 — PDF dosyaları yayınlara eklenmez. Sunucu adresi ve dosya dizini yapılandırmadan alınır. Geliştirme bilgisayarındaki yerel sunucu sadece erişebilen test cihazlarında çalışır. Ev veya okul dışından erişim, HTTPS ve sunum dağıtımı kararlaştırılmadı.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
