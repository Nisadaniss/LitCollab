# Teknik mimari

## İstemci
Flutter/Dart, Provider + ChangeNotifier, Repository ve Service katmanları. lib/core, models, providers, repositories, screens, services, widgets dizinlerini koru. SQLite yerel taslak ve işlem kuyruğu, SharedPreferences tema tercihi içindir.

## Çevrimiçi veri
Firebase Authentication e-posta/şifre oturumu sağlar. E-posta doğrulaması istenmez. Firestore Spark ortak veriyi ve uygulama içi bildirimleri tutar. İstemci erişimini Security Rules ile sınırla. Spark kotalarını izle.

## PDF sunucusu
Spring Boot yalnızca PDF yükleme, yetkili indirme ve PDFBox metin çıkarma için çalışır. PDF'ler özel disk dizinindedir; statik web dizinine konmaz. Firebase ID tokenı doğrulanır ve Firestore üzerinden güncel üyelik, rol, plan ve kota denetlenir. Dosya yolu istemciden kabul edilmez. Sunucu adresi yapılandırmadan alınır; gerçek cihazın erişimi ve güvenli HTTPS bağlantısı test edilir. Bilgisayar kapalıysa PDF hizmeti kullanılamaz. Geliştirme telefonuyla aynı Wi-Fi ağı ve yerel sunucu adresi gerekebilir. Ev veya okul dışından erişim, HTTPS ve sunum dağıtımı kararlaştırılmadı.

## AI ve bildirim sınırı
AI asistanı, makale analizi ve karşılaştırma gerçek Gemini API çağrısı yapar; sabit, sahte veya örnek AI yanıtları üretim akışında kullanılmaz. Gemini API anahtarı Flutter istemcisine yazılmaz. Gemini anahtarı ve 5/50 günlük kota için Spring Boot’tan ayrı yerel Node.js servisi kullanılır. Anahtar ortam değişkeninde kalır. Servis Firebase ID tokenını ve bağlam erişimini doğrular, kota rezervasyonu ve iadesini atomik yapar. AI ekleri yalnızca 10 MB ve 15 sayfaya kadar PDF olabilir. Servis yoksa açık hata göster; sahte yanıt üretme. FCM gönderimi de güvenilir sunucu kimliği gerektirir. Spark Cloud Functions ve Firebase Storage kullanılmaz. Firebase AI Logic tek başına LitCollab kotasını garanti etmez.

## Veri akışı
View → ViewModel → Repository → Service → Firebase veya PDF API. Sonuç Repository üzerinden ekrana döner. Sunucu hatası ve çevrimdışı durum ayrı gösterilir. Firestore otomatik çevrimdışı yazmaları ile SQLite kuyruğunun aynı değişikliği iki kez göndermesini engelle.

## Sınırlar
API anahtarları ve servis hesabı sırları kaynak koda yazılmaz. Admin SDK Security Rules'u aşar; Spring Boot her işlemde kendi yetki kontrolünü yapmalıdır. Kullanıcı verisi ve belge taslağı ayrı yönetilir.
