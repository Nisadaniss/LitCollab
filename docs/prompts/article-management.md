# PDD-007 - Makale Yönetimi ve Keşfet

## Referanslar
- docs/prompts/development-rules.md

## Kapsam
arXiv araması, kaynak listeleme, makale kaydetme,
çalışmaya ekleme ve PDF yükleme.

## Arama
- Yalnızca arXiv akademik aramasını uygula.
- PubMed ve Crossref kapsam dışı.
- Free ve Premium arama yapabilir.
- Boş sorgu gönderme.
- Yazarken debounce uygula.
- Eski arama yanıtlarını yok say.
- Sonuçları sayfala.
- API yanıtını doğrula.

## Sonuç Kartı
Başlık, yazarlar, yıl, özet, bağlantı,
kaynak ve Kaydet/İncele düğmeleri.

## Çalışmaya Ekleme
- Kullanıcının yazma yetkisi olan alanları listele.
- Aynı makale eklenmişse uyar.
- Kaynak numarasını tutarlı ata.
- Çalışma yoksa yeni çalışma oluşturma bağlantısı sun.

## PDF Yükleme
- Free kullanıcı en fazla 4 PDF yükleyebilir.
- Kota kontrolünü sunucuda uygula.
- Kota kapsamını ve sıfırlama süresini
  onaylanan kota kararına göre yapılandır.
- Premium sınırı ayrıca tanımlanmalıdır.
- Yalnızca PDF kabul et.
- Şartnameye göre dosya başına en fazla 10 MB
  ve 15 sayfa sınırını doğrula.
- Dosya içeriğini sunucuda da doğrula.
- İlerleme durumunu göster.
- Yükleme başarısızsa tamamlandı gösterme.
- PDF yalnızca çalışma alanı üyelerine açılmalı.
- Herkese açık yayına PDF ekleme.
- Tekrar gönderim aynı dosyayı iki kez saymamalı.

## Kaynak Metni
Metin çıkarma işini sunucuda yürüt.
Çıkarma başarısızsa PDF görüntüleme alternatifi sun.
Makale analizi kendiliğinden başlatılmamalı.

## Ağ ve Hata
Bağlantı, zaman aşımı, geçersiz yanıt ve kota
hatalarını ayrı ele al.
Güvenli okuma isteklerinde sınırlı tekrar uygula.

## Testler
- Free arama
- 4 başarılı Free PDF yüklemesi
- 5. yüklemenin reddi
- Eşzamanlı yüklemelerde kota
- Geçersiz PDF
- Boyut ve sayfa sınırı
- Yetkisiz PDF erişimi
- Arama yanıt sırası
- Yükleme sırasında bağlantı kaybı