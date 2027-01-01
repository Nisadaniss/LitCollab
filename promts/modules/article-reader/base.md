# article-reader geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/article-detail.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Keşfet veya çalışma kaynağı |
| Başarı | Seçili metni çalışma seçimine veya yoruma taşı |
| Hata | Metin yüklenmezse yetkili PDF seçeneği sun |
| Geri/iptal | Kaynak listesine veya aramaya dön |

## Gereksinimler
- ARTICLE_READER-001 — Makale başlığı, yazar, yıl, kaynak bağlantısı ve metin göster. Çalışmaya ekle, Kaydet ve Analiz et eylemleri sun.
- ARTICLE_READER-002 — Metin seçilince Çalışmaya ekle, AI ile özetle ve yorum ekle seçeneklerini aç. Özet önce önizlenir; kullanıcı belgeye eklemeyi seçer.
- ARTICLE_READER-003 — Metin alınamazsa hata ve yetki varsa PDF görüntüleme alternatifi sun. Özel PDF'yi yalnızca çalışma üyeleri açabilir.

## İlgili ders konuları
3: metin yükleme ve hata; 4: seçimden çalışma akışına dönüş; 1: dokunarak metin seçimi alternatifi.

### 1. hafta · makale okuyucu
Uygulama: Dar ekran, büyük yazı, erişilebilir etiket ve bağlantı durumunu destekle.

Doğrulama: Dar ekranda taşmayı, büyük metni ve bağlantı kesildiğinde açıklamayı kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · makale okuyucu
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · makale okuyucu
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-ARTICLE_READER-001
- İlgili gereksinimler: ARTICLE_READER-002
- Senaryo ve beklenen sonuç: Aynı makaleden ikinci alıntı aynı kaynak numarasını kullanır.
- Durum: Çalıştırılmadı

### TEST-ARTICLE_READER-002
- İlgili gereksinimler: ARTICLE_READER-002
- Senaryo ve beklenen sonuç: Özet önizlemesinde vazgeç belgeyi değiştirmez.
- Durum: Çalıştırılmadı

### TEST-ARTICLE_READER-003
- İlgili gereksinimler: ARTICLE_READER-003
- Senaryo ve beklenen sonuç: Yetkisiz PDF erişimi reddedilir.
- Durum: Çalıştırılmadı
