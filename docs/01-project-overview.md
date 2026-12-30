# LitCollab - Proje Genel Bakış

## 1. Proje Tanımı

LitCollab, öğrencilerin, araştırmacıların ve akademisyenlerin
literatür taramalarını bireysel veya ortak çalışma alanlarında
yürütebildiği, yapay zekâ destekli bir mobil uygulamadır.

Kullanıcılar akademik makale arayabilir, makaleleri okuyabilir,
alıntı oluşturabilir, ortak belge düzenleyebilir, görev atayabilir,
makaleleri karşılaştırabilir ve hazırladıkları taramaları paylaşabilir.

## 2. Hedef Kullanıcılar

- Üniversite öğrencileri
- Lisansüstü öğrenciler
- Akademisyenler
- Araştırma ekipleri

## 3. Proje Amaçları

- Literatür taraması sürecini tek uygulamada toplamak.
- Akademik kaynaklara erişimi kolaylaştırmak.
- Kaynakça ve alıntıları düzenli yönetmek.
- Ortak çalışmaların koordinasyonunu sağlamak.
- AI destekli analiz ve karşılaştırma sunmak.
- Akademik çalışmaların paylaşılmasını sağlamak.

## 4. Teknoloji Yığını

- Mobil uygulama: Flutter ve Dart
- Hedef platform: Android
- Kimlik doğrulama: Firebase Authentication
- Veritabanı: Cloud Firestore
- Dosya depolama: Firebase Storage
- Bildirim: Firebase Cloud Messaging
- Sunucu işlemleri: Cloud Functions veya Cloud Run
- Yapay zekâ: Sunucu üzerinden Gemini API
- Akademik kaynak: arXiv API
- Yerel saklama: Taslaklar, tercihler ve gerekli önbellek
- Dokümantasyon: Markdown
- Geliştirme yaklaşımı: Prompt Driven Development

## 5. Fonksiyonel Kapsam

1. Kullanıcı kayıt, giriş ve oturum yönetimi
2. Profil ve hesap ayarları
3. Arkadaşlık ve takip ilişkileri
4. Ana sayfa ve paylaşılan çalışmalar
5. Makale arama ve filtreleme
6. Makale okuyucu
7. Bireysel çalışma alanları
8. Ortak çalışma alanları
9. Üye ve rol yönetimi
10. Belge düzenleme
11. Alıntı ve kaynakça yönetimi
12. PDF dışa aktarma
13. Görev atama ve durum takibi
14. Yorumlar ve bildirimler
15. AI asistanı
16. Makale analizi
17. Karşılaştırma matrisi
18. Yayınlama ve kaydetme
19. Free ve Premium planları
20. Çevrimdışı taslak ve senkronizasyon
21. Yardım ve geri bildirim

## 6. Kullanıcı Rolleri

Platform düzeyi:
- Sistem yöneticisi

Çalışma alanı düzeyi:
- Owner
- Admin
- Member
- Viewer

Her rolün erişim hakları güvenlik dokümanında tanımlanır.
Yetkiler sunucu tarafında da doğrulanır.

## 7. Tasarım Kararları

- Arayüz dili Türkçedir.
- Ana tema bordo-antrasittir.
- Açık ve koyu tema desteklenir.
- LitCollab logosunda L harfi bulunur.
- Tasarım farklı mobil ekran boyutlarına uyum sağlar.
- Etkileşim alanları erişilebilir olmalıdır.
- Ana sayfada son çalışmaya devam etme kartı ve paylaşılan
  taramalar gösterilir.
- Çalışma alanındaki AI asistanı kullanıcıyı bağlamından
  koparmadan kullanılabilir.
- Görevler çalışma alanından açılır.
- Profilde ayrı bir Görevlerim menü satırı bulunmaz.

## 8. Gizlilik ve Güvenlik

- Kullanıcı yalnızca yetkili olduğu çalışma alanlarına erişir.
- PDF dosyaları herkese açık yayımlanmaz.
- Kullanıcı şifreleri Firestore içinde saklanmaz.
- Gemini API anahtarı mobil uygulamaya konulmaz.
- Premium geçişi gerçek ödeme almadan simüle edilir.
- Yetkilendirme Firestore ve Storage kurallarıyla korunur.

## 9. Ders Gereksinimleri

- Responsive ve erişilebilir mobil arayüz
- Loading, success, empty ve error durumları
- Repository ve ViewModel mimarisi
- Asenkron API işlemleri
- Form doğrulama
- Güvenli yeniden deneme
- Yerel veri saklama
- Çevrimdışı çalışma
- Veri senkronizasyonu
- Çakışma yönetimi
- Uygulama yaşam döngüsü
- Kaynakların temizlenmesi
- Otomatik testler

## 10. Başarı Ölçütleri

- Flutter uygulaması Android üzerinde çalışmalıdır.
- En az 15 anlamlı ekran bulunmalıdır.
- En az 15 anlamlı veri koleksiyonu kullanılmalıdır.
- Gerçek Firebase bağlantısı bulunmalıdır.
- Kimlik doğrulama ve rol kontrolleri çalışmalıdır.
- Temel CRUD işlemleri backend üzerinden yürütülmelidir.
- PDD dokümanları geliştirme süreciyle tutarlı olmalıdır.
- Kritik kullanıcı akışları test edilmelidir.

## 11. Kaynak Belgeler

- LitCollab uygulama şartnamesi
- MobilYazılım_Gereksinimler.pdf
- Proje duyurusu
- Onaylanan LitCollab tasarım kararları