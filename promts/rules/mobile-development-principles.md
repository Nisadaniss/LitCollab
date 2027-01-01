# Mobil geliştirme ders ilkeleri

Bu rehber haftaları özetler. Uygulanacak davranışlar ilgili modülün gereksinim, prompt ve test bölümünde yazılır.

1. hafta — Ekran uyumu, erişilebilirlik, bağlantı bildirimi, yerel ve uzak veriyi ayırma.
2. hafta — Başlangıç, yükleme, başarı, boş ve hata durumları; form doğrulama, çift işlem engeli, düşük riskli iyimser güncellemeyi geri alma.
3. hafta — Future/async/await, yanıt doğrulama, timeout, hata türleri, debounce, eski yanıtı yok sayma ve güvenli tekrar.
4. hafta — Oturum ve yetki kontrollü gezinme, sonuç döndürme, doğrudan bağlantı, kaydedilmemiş değişiklik uyarısı.
5. hafta — Tek doğruluk kaynağı, ViewModel, Repository, Service, bağımlılıkların dışarıdan verilmesi ve dinleyici temizliği.
6. hafta — SQLite ve tercihler, JSON doğrulama, kimlik ve şema sürümü, bozuk veriyi güvenli ele alma, önbellek ile kullanıcı verisini ayırma.
7. hafta — Yerel taslak, kalıcı kuyruk, işlem kimliği, sunucu onayı, sürüm çakışması, silme işareti ve geçici/kalıcı hata ayrımı.
8. hafta — Arka plana geçişte taslak kaydı, ekran ve veri geri yükleme, controller/timer/abonelik temizliği, kapalı ekrana geç yanıt yazmama.

## LitCollab uygulama ve test rehberi

### 1. hafta
Ana sayfa, profil ve editörde dar ekran, yazı ölçeği, dokunma hedefleri ve erişilebilir etiketleri kontrol et. Bağlantı durumunu göster. Yerel taslak ile uzak veriyi ayır. Dosya seçimi yapılamıyorsa anlaşılır açıklama ve geri dönüş sun. Küçük ekran ve bağlantısız açılış testleri ekle.

### 2. hafta
Giriş, kayıt ve çalışma formunda alan doğrulaması uygula. Bekleyen gönderimi ikinci kez başlatma. Listelerde yükleniyor, boş, başarı ve hata durumlarını ayır. Beğeni gibi geri alınabilir işlemlerde hata olursa önceki durumu geri yükle. Geçersiz form ve reddedilen beğeni testlerini çalıştır.

### 3. hafta
arXiv aramasında geciktirme ve eski yanıtı yok sayma uygula. PDF ve Gemini çağrılarında zaman aşımı, yetki, bağlantı ve biçim hatalarını ayır. JSON alanlarını ve türlerini doğrula. Sonucu belirsiz yazma işlemini körlemesine tekrarlama. Gecikmiş yanıt ve hatalı veri testlerini ekle.

### 4. hafta
Liste, detay ve editör geçişinde kayıt kimliğini taşı. İptal ve başarılı sonucu ayrı işle. Oturum açma sonrası korumalı ekrana dönmeden önce yetkiyi doğrula. Kaydedilmemiş editörden çıkışta kullanıcıya seçim sun. Doğrudan bağlantı, çift dokunuş ve geri dönüşü test et.

### 5. hafta
Profil sayıları, görevler ve kaydedilenler için ortak Repository kullan. Ekrana özgü seçimleri yerel tut, paylaşılan veriyi ChangeNotifier üzerinden bildir. Servis ve repository bağımlılıklarını kurucu üzerinden vererek sahte servisle birim testi yap. İki ekranda aynı değişikliğin tutarlı görünmesini doğrula.

### 6. hafta
Editör taslaklarını SQLite içinde kullanıcı ve belge kimliğiyle sakla. Tema tercihini SharedPreferences ile koru. JSON dönüşümünde türleri ve şema sürümünü doğrula. SQLite geçişlerinde eski kayıtları koru, daha yeni uyumsuz şemaya yazma. Taslak geri yükleme, bozuk kayıt ve işlem geri alma testlerini ekle. Zamanları UTC sakla, gösterimde yerel saate dönüştür. Gerçek ödeme alınmadığından parasal işlem ekleme.

### 7. hafta
Çevrimdışı taslağı, gönderim kuyruğunu ve sunucu onayını ayır. İşlem kimliğiyle tekrarı önle, bağımlı işlemleri sırala ve geçici hatalarda artan bekleme uygula. Eski sürümü sessizce yazma, silinen kaydı yeniden oluşturma. Önbellek güncelliğini ve sınırlarını takip et. Yanıt kaybı, iki cihazda çakışma ve kalıcı yetki hatasını test et. Çakışma çözümü için karar kaydını izle.

### 8. hafta
Editör arka plana geçerken taslağı hemen kaydet. Kullanıcı ve belge kimliğine göre geri yükle. Ekran kapanınca controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olduğunu kontrol et. Yükleme gibi devam etmesi gereken işlemlerin durumunu ekrandan bağımsız izle. Arka plana geçiş, yeniden açılış ve kapanmış ekrana geç yanıt testlerini yap.
