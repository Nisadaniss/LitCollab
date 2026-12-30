# PDD-001 - LitCollab Proje Kurulumu

## 1. Rol

Sen Flutter, Dart ve Firebase konusunda uzman bir
mobil uygulama geliştiricisisin.

LitCollab projesinin temel mimarisini kuracaksın.

Mevcut dosyaları incele, gereksinimleri oku ve yalnızca
bu dokümanda tanımlanan kapsam içinde değişiklik yap.

## 2. Önce Okunacak Dokümanlar

- docs/01-project-overview.md
- docs/02-functional-requirements.md
- docs/03-technical-architecture.md
- docs/04-database-design.md
- docs/05-ui-ux-guidelines.md
- docs/06-authentication-authorization.md

İlgili modül dokümanları varsa onları da oku.

Eksik dokümanları varmış gibi kabul etme.
Çelişkileri tespit et ve kullanıcıya bildir.
Onaylanmış kararları kendiliğinden değiştirme.

## 3. Amaç

Flutter ve Dart tabanlı LitCollab uygulamasının
modüler, test edilebilir ve sürdürülebilir temelini oluştur.

Bu aşamada tüm uygulama özelliklerini tamamlamaya çalışma.

## 4. Teknolojiler

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Firebase Cloud Messaging
- Sunucu tarafında Cloud Functions veya onaylanan servis
- Gemini API için sunucu tarafı entegrasyon sınırı

Firebase yapılandırması bulunmuyorsa gerçek bağlantı
kurulmuş gibi davranma. Eksik yapılandırmayı raporla.

API anahtarlarını ve gizli bilgileri kaynak koda yazma.

## 5. Mimari

Aşağıdaki sorumlulukları ayır.

### Models

- Veri modellerini içerir.
- Gereken modellerde toJson ve fromJson bulunur.
- Alan tipleri doğrulanır.
- Benzersiz kimlikler kullanılır.
- Tarihler UTC olarak saklanır.

### Services

- Firebase ve dış servis iletişimini yönetir.
- Ağ hatalarını anlamlı hata türlerine dönüştürür.
- Zaman aşımı ve gerekli istek kontrollerini uygular.

### Repositories

- Veriye erişim için tek doğruluk kaynağıdır.
- Yerel ve uzak veriyi ayırt eder.
- Veri kaynaklarını arayüzden gizler.
- Testlerde değiştirilebilir bağımlılıklar sunar.

### Providers / ViewModels

- Ekran durumunu yönetir.
- Repository üzerinden veri alır.
- Kullanıcı işlemlerini başlatır.
- Aynı verinin farklı ekranlarda tutarlı kalmasını sağlar.
- Gereksiz tekrar istekleri engeller.

### Screens

- Kullanıcı arayüzünü oluşturur.
- İş kurallarını doğrudan ekran içine yerleştirmez.
- Yükleniyor, başarılı, boş ve hata durumlarını gösterir.

### Widgets

- Tekrar kullanılabilir arayüz bileşenlerini içerir.

## 6. Klasör Yapısı

lib/
  core/
    config/
    constants/
    errors/
    routing/
    theme/
    utils/
  models/
  services/
  repositories/
  providers/
  screens/
    auth/
    home/
    discover/
    reader/
    workspace/
    members/
    tasks/
    ai/
    profile/
    settings/
    premium/
    help/
  widgets/

test/
  models/
  repositories/
  providers/
  widgets/

docs/
  prompts/
  modules/

Mevcut dosyaları gereksiz yere taşıma.
Boş klasörler için anlamsız Dart dosyaları üretme.

## 7. Ders Gereksinimlerinin Uygulanması

### Hafta 1

- Responsive tasarım oluştur.
- Metin ölçeklendirmesini destekle.
- Dokunma alanlarını erişilebilir tut.
- İnternet bağlantısı kesildiğinde bilgi göster.
- Yerel veri ile sunucu verisini ayırt et.

### Hafta 2

- Loading, success, empty ve error durumlarını modelle.
- Form doğrulamasını uygula.
- Tekrarlanan buton işlemlerini engelle.
- Geri alınabilir düşük riskli işlemlerde gerektiğinde
  iyimser güncelleme ve başarısızlıkta geri alma uygula.

### Hafta 3

- Asenkron işlemlerde arayüzü bloke etme.
- API yanıtlarını doğrula.
- Ağ, yetki, zaman aşımı ve veri biçimi hatalarını ayır.
- Arama isteklerinde debounce uygula.
- Eski arama yanıtlarının yeni sonuçları ezmesini engelle.
- Güvenli olmayan yazma işlemlerini kontrolsüz tekrarlama.

### Hafta 4

- Oturum durumuna uygun gezinme oluştur.
- Korumalı ekranlarda erişim kontrolü uygula.
- Bildirimlerden ilgili kayda güvenli geçişi destekle.
- Kaydedilmemiş değişikliklerde kullanıcıyı uyar.
- Aynı ekranın çift tıklamayla tekrar açılmasını engelle.

### Hafta 5

- ViewModel, Repository ve Service sorumluluklarını ayır.
- Ortak durumu tek kaynaktan yönet.
- Bağımlılıkları test edilebilir biçimde dışarıdan ver.
- Ekran kapandığında dinleyicileri temizle.

### Hafta 6

- Tema tercihini kalıcı sakla.
- Kullanıcı taslaklarını kullanıcı ve kayıt kimliğine göre ayır.
- Veriler için sürüm ve doğrulama yaklaşımı tanımla.
- Bozuk yerel verinin uygulamayı durdurmasını engelle.
- Kullanıcı verisini önbellekten ayrı yönet.

### Hafta 7

- Çevrimdışı taslak düzenlemeyi destekle.
- Bekleyen işlemleri kalıcı kuyrukta tut.
- İşlem kimlikleriyle yinelenen kayıtları önle.
- Sunucu onayı olmadan işlemi tamamlandı gösterme.
- Çakışan belge sürümlerini sessizce ezme.
- Geçici ve kalıcı hataları ayır.

### Hafta 8

- Uygulama arka plana geçtiğinde taslağı kaydet.
- Uygulama yeniden açıldığında taslağı geri yükle.
- Timer, controller ve stream aboneliklerini temizle.
- Kapanan ekranı geç gelen yanıtlarla güncelleme.
- Oturum ve erişim durumunu geri dönüşte doğrula.

Bu gereksinimlerin tamamının ilk kurulumda bitirilmesi
beklenmez. Temel mimari bunları desteklemeli ve sonraki
modüllere ait işler açıkça kaydedilmelidir.

## 8. Tasarım

- Bordo-antrasit renk sistemi kullan.
- Açık ve koyu tema tanımla.
- Tema tercihini ayarlar üzerinden yönet.
- Logo içinde L harfi kullan.
- Tekrar kullanılabilir buton, kart, form ve durum
  bileşenleri oluştur.
- Türkçe kullanıcı metinleri kullan.
- Küçük ekranlarda taşma olmamasını gözet.

## 9. Güvenlik

- Kimlik doğrulama Firebase Authentication ile yapılır.
- Şifreleri Firestore'a yazma.
- Gemini anahtarını Flutter içine koyma.
- Firestore ve Storage yetkilerini sunucuda uygula.
- Kullanıcının rolünü istemciden gelen güvenilmez
  bir değere göre belirleme.
- Özel çalışma belgelerini herkese açık hale getirme.

## 10. Yapılacak İşler

1. Mevcut Flutter projesini ve dokümanları incele.
2. Flutter ve Dart ortamını kontrol et.
3. Gerekli bağımlılıkları belirle.
4. Temel klasörleri oluştur.
5. Tema ve renk tanımlarını ekle.
6. Temel gezinme altyapısını oluştur.
7. Ortak ekran durumlarını tanımla.
8. Hata yönetimi altyapısını oluştur.
9. Firebase entegrasyonunun yapılandırma sınırlarını hazırla.
10. Temel testleri ekle.
11. Flutter analyze ve uygun testleri çalıştır.
12. Yapılan değişiklikleri raporla.

## 11. Bu Aşamada Yapılmayacaklar

- Tüm ekranların iş mantığını tamamlamak
- Gerçek kullanıcı verisi yerine kalıcı demo veri kullanmak
- Sahte Firebase bağlantısı oluşturmak
- Gizli anahtarları repoya eklemek
- Onaylanmamış yeni özellik eklemek
- Test edilmemiş işlemleri başarılı göstermek

## 12. Kabul Kriterleri

- Proje derlenebilir olmalıdır.
- Temel uygulama açılmalıdır.
- Mimari katmanlar ayrılmış olmalıdır.
- Açık ve koyu tema tanımlanmalıdır.
- Temel gezinme çalışmalıdır.
- Statik analiz hataları giderilmelidir.
- Eklenen testler çalışmalıdır.
- Eksik Firebase yapılandırmaları açıkça belirtilmelidir.

## 13. Çıktı Raporu

İşlem sonunda şunları bildir.

- Oluşturulan dosyalar
- Değiştirilen dosyalar
- Eklenen bağımlılıklar
- Çalıştırılan testler
- Test sonuçları
- Tamamlanamayan işler
- Kullanıcıdan gereken yapılandırmalar

## 14. PDD Kayıt Bilgileri

Prompt ID: PDD-001
Modül: Project Setup
Durum: Hazırlanıyor

Geliştirme tamamlandığında kullanılan promptun sürümü,
üretilen çıktı ve yapılan düzeltmeler kaydedilmelidir.