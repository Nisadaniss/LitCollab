# PDD-009 - Belge Editörü ve Kaynakça

## Referanslar
- docs/prompts/development-rules.md

## Editör
Başlık, gövde, kalın, italik, altı çizili,
başlık biçimi ve madde listesi desteklenmeli.
Biçimlendirme düğmelerinde anlaşılır simgeler kullan.
Viewer rolünde editör salt okunur olmalı.

## Düzenleme
Owner, Admin ve Member düzenleyebilir.
Belgeyi 30 saniyelik aralıklarla yerel taslak
olarak kaydet.
Arka plana geçişte bekleyen taslağı hemen yaz.
Taslak kullanıcı ve belge kimliğiyle ayrılmalı.

## Sunucu Kaydı
Kaydet düğmesi belgeyi sunucuya gönderir.
Gönderim sürerken düğmeye tekrar basılamaz.
Sunucu onayından sonra kaydedildi göster.
Başarısızlıkta taslağı koru.

## Çakışma
Taslak başlangıç sürümünü sakla.
Sunucuda daha yeni sürüm varsa uyarı göster.
Kullanıcıya güncel belgeyi görme ve kendi
taslağını koruma seçenekleri sun.
Sessiz veri kaybına izin verme.

## Kaynakça
Kaynaklar bölümünü kaynakçanın üzerinde göster.
Aynı makaleye tekrar alıntıda aynı numarayı kullan.
Yeni makale için sıradaki numarayı ata.
Yazar, yıl, başlık ve varsa DOI veya URL göster.

## PDF
İndir işleminde belge içeriğini ve kaynakçayı birleştir.
Kaynakça PDF içinde Kaynakça başlığı altında olmalı.
Biçimlendirme ve Türkçe karakterleri koru.
Başarısız dışa aktarmada belgeyi değiştirme.

## Sürüm Geçmişi
Şartname varsayılanına göre Premium sürüm geçmişi açılır.
Her onaylı kayıtta sunucu yeni sürüm oluşturur.
Geri yükleme Owner veya Admin tarafından yapılabilir.
Eski sürümü silmeden yeni sürüm oluştur.

## Testler
Taslak geri yükleme, biçimlendirme, kaynak numarası,
PDF içeriği, çevrimdışı düzenleme, çakışma,
yetkisiz düzenleme ve sürüm geri yükleme.