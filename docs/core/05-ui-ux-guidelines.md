# UI ve kullanıcı akışları

## Kaynak ve kapsam
Bu doküman, LitCollab ekranlarını üretmek için tek başına kullanılabilir. Her ekranın işlevi, alanları ve geçişleri aşağıdaki ortak kurallar ile ilgili modül dosyalarında tanımlanır. Modül gereksinimleri belirli bir davranışı açıkça değiştirmişse o gereksinimi uygula. Eksik ayrıntı varsa bu kuralları izle ve kararı etkileyen varsayımı raporla.

## Görsel kimlik
Uygulama mobil önceliklidir. İçerik dar ekranda tek sütun akar. Ana uygulama alanı büyük telefonlarda yaklaşık 520 mantıksal pikseli aşmaz. Dış boşluklar 16–20, kart iç boşluğu 16, kart köşeleri yaklaşık 16–18 mantıksal piksel olur. Kartlar beyaz veya tema yüzeyinde, ince kenarlıklı ve hafif gölgeli görünür. Bölümler arasında açık dikey boşluk bırakılır. Ekran başlığı yaklaşık 24, bölüm başlığı 18, gövde metni 14–15 piksel düzeyindedir. Uzun başlıklar ve Türkçe karakterler taşmadan sarılır.

### Renk değerleri
| Kullanım | Açık tema | Koyu tema |
|---|---|---|
| Ana vurgu | #B83A4B | #EF7887 |
| Koyu vurgu ve seçili metin | #A12C3E | #FF94A1 |
| Vurgu arka planı | #FAEDF0 | #39262D |
| Uygulama arka planı | #F7F6F7 | #171719 |
| Kart ve giriş yüzeyi | #FFFFFF | #252528 |
| İkincil yüzey | #F0EDF0 | #2D2B30 |
| Ana metin | #28252B | #F3EFF2 |
| İkincil metin | #696571 | #B5AFB7 |
| Kenarlık | #E9E4E7 | #38363B |
| Başarı | #21745E | #83CBB3 |

Renkleri tek bir tema tanımından üret. Sayfa, kart, metin, alan, tab, bottom navigation, sheet ve ikon renklerini tema durumuna bağla. Koyu modu Profilim → Hesap ayarları alanındaki seçeneğe bağla ve uygulama yeniden açıldığında tercihi koru.

## Ortak bileşenler ve ölçüler
- Üst çubuk yaklaşık 64–66 px yüksekliğinde, sabit başlık ve gerektiğinde geri/işlem simgeleri içerir. Logo bordo zemin üzerindeki beyaz L harfidir.
- Ana içerik yatayda yaklaşık 16–20 px boşlukla çizilir. Kartlar 16 px iç boşluk, 12–13 px alt aralık ve yuvarlatılmış kenar kullanır.
- Birincil düğme bordo dolu, ikincil düğme açık bordo zeminli, üçüncül eylem ince kenarlıklı veya metin düğmesidir. Düğme ve giriş alanlarının dokunma yüksekliği en az 44 px olur.
- Form alanı etiketi alanın üstünde, doğrulama hatası alanın hemen altında gösterilir. Beklerken ilgili eylem devre dışı bırakılır.
- Sekme seçimi yumuşak gri yüzeyde, seçili sekme beyaz kart ve bordo metinle belirtilir. Yatay sekme taşarsa kaydırılabilir olur.
- Liste satırlarında solda 42 px simge/avatarlı kutu, ortada başlık ve kısa açıklama, sağda durum veya yön oku kullanılır. Profil avatarı daireseldir.
- Bottom navigation girişten sonra ekran altına sabitlenir ve Ana Sayfa, Bildirimler, Keşfet, Çalışmalar, AI, Profil sekmelerini gösterir. Seçili sekme bordo metin ve açık bordo zemin alır.
- Onay ve kısa işlem pencereleri alt taraftan açılan, yuvarlatılmış köşeli sheet biçimindedir. Telefon yatay kullanıldığında erişilebilir merkez sheet olabilir.
- AI mesajları kullanıcının sağında açık bordo balon, asistanın solunda ikincil yüzey balonu olarak görünür. Mesaj listesi ile kompozisyon alanı ayrı kalır.

## Ekranların içerik yerleşimi
Her modülün requirements bölümündeki işlevi koruyarak şu düzenleri uygula:
- Giriş, kayıt ve şifre sıfırlamada ortalanmış marka başlığı, açıklama, kart içinde dikey form ve geniş ana eylem kullan. Kayıtta alanları tek sütun sırala.
- Ana sayfada üst başlıktan sonra Kaldığın yerden devam et kartı, ardından herkese açık tarama kartlarının dikey akışı gelir. Keşfet sekmesi veya ayrıca Paylaşılanlar başlığı eklenmez.
- Keşfet ekranında arama alanı ve makale sonuç kartları bulunur. Sonuçta başlık, yazar/yıl, kısa özet ve eylemler görünür.
- Makale okuyucuda kaynak bilgisi üstte, okunabilir serif gövdeli makale metni ortada, seçili metne bağlı eylemler yakında yer alır.
- Çalışmalar ekranında tür filtreleri, yeni çalışma eylemi ve kart listesi bulunur. Editörde biçimlendirme araçları gövdenin üstünde, kaynak listesi Kaynakça bölümünün üstünde olur. PDF çıktısı belgeyi ve altındaki Kaynakça bölümünü birlikte içerir.
- Ortak çalışma görünümünde üyeler, görevler, kaynakça ve belgeye giden eylemler çalışma bağlamında kalır. Görevler ortak çalışma ekranından açılır. AI paneli açıldığında aynı çalışma ekranında kalır.
- AI mesaj alanında sol başta + ile cihazdan dosya seçimi, mesaj metni ortada, mikrofon ve bordo gönder/ses eylemi sağdadır. Hızlı soru çipleri ve zorunlu karşılama balonu gösterilmez.
- Profilde ad ve bağlantı sayısı aynı başlık satırında yer alır. Özet kartında aktif çalışma, kaydedilen ve bekleyen görev sayıları bulunur. Arkadaşlarım satırının altında avatar önizlemesi yoktur.
- Premium ekranı plan farklarını ve demo geçiş eylemini gösterir. Gerçek ödeme veya kart bilgisi alanı bulunmaz.

## Ekran dizini
1 Giriş; 2 Kayıt; 3 Şifre sıfırlama; 4 Ana sayfa; 5 Yayın detayı; 6 Bildirimler; 7 Keşfet; 8 Makale okuyucu; 9 Çalışmalar; 10 Yeni çalışma; 11 Bireysel çalışma; 12 Ortak çalışma; 13 Üyeler; 14 Görevler; 15 Sürüm geçmişi; 16 Profil; 17 Paylaşımlarım; 18 Kendi yayın detayı; 19 Kaydedilenler; 20 Arkadaşlarım; 21 Ayarlar; 22 Premium; 23 AI; 24 Yardım; 25 Makale analizi; 26 Karşılaştırma; 27 Rol yönetimi.

## Gezinme ve geri dönüş
- Alt menü Ana Sayfa, Bildirimler, Keşfet, Çalışmalar, AI, Profil. Oturumsuzken gizli.
- Ana sayfada devam kartı ve açık yayın akışı bulunur. Keşfet yalnızca makale arar. Profil özetleri aktif çalışma, kaydedilen ve bekleyen görevleri gösterir; ayrı Görevlerim menü satırı yoktur.
- Ortak çalışma Görevler düğmesi ilgili alanın görev listesini açar. Çalışma içi AI aynı çalışma ekranında kalır. Kaynaklar Kaynakça bölümünün üzerinde yer alır.
- Başarılı işlemden sonra modülün ekran akışındaki hedefe git. İptalde önceki ekrana dön. Kaydedilmemiş içeriği kaybetmeden önce seçim sun.
- Premium ekranında ödeme alınmaz. Demo plan geçişi onaylanırsa sonuç Premium ekranında görünür; vazgeçince önceki ekrana dönülür.
- Yükleniyor, boş, hata, yetkisiz erişim ve çevrimdışı durumlar ayrı gösterilir. Yetkisiz doğrudan bağlantı özel veriyi açmaz.

## Erişilebilirlik ve küçük ekranlar
Metin büyütmeyi destekle. Dokunma hedeflerini en az 44 mantıksal piksel tut. Dar ekranlarda yatay taşma çıkarma, uzun içeriği sar veya gerektiğinde kaydır. Bilgi yalnızca renkle aktarılmasın. Odak sırası, görünür odak çerçevesi ve anlamlı erişilebilir etiketler kullan. Hareket azaltma tercihine saygı göster.
