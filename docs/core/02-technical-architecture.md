# Teknik mimari

## İstemci
Flutter/Dart, Provider + ChangeNotifier, Repository ve Service katmanları. lib/core, models, providers, repositories, screens, services, widgets dizinlerini koru. SQLite yerel taslak ve işlem kuyruğu, SharedPreferences tema tercihi içindir.

## Çevrimiçi veri
Firebase Authentication e-posta/şifre oturumu sağlar. E-posta doğrulaması istenmez. Firestore Spark ortak veriyi ve uygulama içi bildirimleri tutar. İstemci erişimini Security Rules ile sınırla. Spark kotalarını izle.

## PDF sunucusu
Spring Boot yalnızca PDF yükleme, yetkili indirme ve PDFBox metin çıkarma için çalışır. PDF'ler özel disk dizinindedir; statik web dizinine konmaz. Firebase ID tokenı doğrulanır ve Firestore üzerinden güncel üyelik, rol, plan ve kota denetlenir. Dosya yolu istemciden kabul edilmez. Sunucu adresi yapılandırmadan alınır; gerçek cihazın erişimi ve güvenli HTTPS bağlantısı test edilir. Bilgisayar kapalıysa PDF hizmeti kullanılamaz. Geliştirme telefonuyla aynı Wi-Fi ağı ve yerel sunucu adresi gerekebilir. Ev veya okul dışından erişim, HTTPS ve sunum dağıtımı kararlaştırılmadı.

## AI ve bildirim sınırı
AI asistanı, makale analizi ve karşılaştırma gerçek Gemini API çağrısı yapar; sabit, sahte veya örnek AI yanıtları üretim akışında kullanılmaz. Gemini API anahtarı Flutter istemcisine yazılmaz. Güvenilir sunucu/servis seçimi henüz yapılmadığı için anahtarın güvenli sunulması ve 5/50 günlük kotanın atomik denetimi karara bağlıdır. Bu karar çözülene kadar AI ekranı hazır yanıt göstererek çalışıyormuş gibi davranmaz ve güvenli Gemini entegrasyonu tamamlandı sayılmaz. FCM gönderimi de güvenilir sunucu kimliği gerektirir. Spark Cloud Functions ve Firebase Storage kullanılmaz. Firebase AI Logic tek başına LitCollab kotasını garanti etmez.

## Veri akışı
View → ViewModel → Repository → Service → Firebase veya PDF API. Sonuç Repository üzerinden ekrana döner. Sunucu hatası ve çevrimdışı durum ayrı gösterilir. Firestore otomatik çevrimdışı yazmaları ile SQLite kuyruğunun aynı değişikliği iki kez göndermesini engelle.

## Sınırlar
API anahtarları ve servis hesabı sırları kaynak koda yazılmaz. Admin SDK Security Rules'u aşar; Spring Boot her işlemde kendi yetki kontrolünü yapmalıdır. Kullanıcı verisi ve belge taslağı ayrı yönetilir.
