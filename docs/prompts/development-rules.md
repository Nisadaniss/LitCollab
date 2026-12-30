# LitCollab - Ortak Geliştirme Kuralları

## 1. Amaç
LitCollab'ın bütün modülleri aynı mimari, güvenlik,
tasarım ve test standartlarıyla geliştirilecektir.

## 2. Önce Oku
- docs/01-project-overview.md
- docs/02-functional-requirements.md
- docs/03-technical-architecture.md
- docs/04-database-design.md
- docs/05-ui-ux-guidelines.md
- docs/06-authentication-authorization.md
- İlgili modülün gereksinim dokümanı
- Bu promptta belirtilen diğer bağımlı modüller

Bir dosya eksikse içeriğini uydurma.
Gereksinimler çelişiyorsa uygulamadan önce bildir.

## 3. Teknoloji
- Flutter ve Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Firebase Cloud Messaging
- Gemini API için sunucu tarafı servis
- arXiv API
- Android hedef platform

Provider, Cloud Functions ve SQLite seçimleri
onaylandığında tüm modüllerde aynı şekilde kullanılacaktır.

## 4. Mimari
- UI yalnızca arayüzü yönetir.
- ViewModel ekran durumunu yönetir.
- Repository veri erişimini yönetir.
- Service dış servis iletişimini yönetir.
- İş kuralları test edilebilir bileşenlerde tutulur.
- Bağımlılıklar dışarıdan verilebilir olmalıdır.
- Aynı veri farklı ekranlarda bağımsız kopyalarla
  yönetilmemelidir.

## 5. Ders Gereksinimleri
1. hafta
- Responsive tasarım ve erişilebilirlik.
- Bağlantı durumunu kullanıcıya göster.
- Yerel veri ile uzak veriyi ayır.

2. hafta
- Loading, success, empty ve error durumlarını modelle.
- Formları doğrula.
- Tekrarlanan işlemleri engelle.
- Düşük riskli iyimser güncellemelerde geri alma uygula.

3. hafta
- Ağ işlemlerini asenkron yürüt.
- API yanıtlarının biçimini ve anlamını doğrula.
- Timeout ve hata türlerini ayır.
- Aramada debounce kullan.
- Eski yanıtların yeni sonuçları ezmesini önle.
- Yazma işlemlerini kontrolsüz tekrar etme.

4. hafta
- Oturum ve yetki kontrollü gezinme uygula.
- Bildirim ve doğrudan bağlantılarda erişimi doğrula.
- Kaydedilmemiş değişiklikleri koru.
- Çift ekran açılmasını engelle.

5. hafta
- Ortak durumu tek kaynaktan yönet.
- ViewModel, Repository ve Service sorumluluklarını ayır.
- Dinleyicileri ve bağımlılıkları test edilebilir yönet.

6. hafta
- Tercihleri ve taslakları uygun yerel depoda sakla.
- JSON dönüşümlerini doğrula.
- Veri kimlikleri ve şema sürümleri kullan.
- Bozuk veriyi uygulamayı durdurmadan ele al.
- Kullanıcı verisi ile önbelleği ayrı yönet.

7. hafta
- Çevrimdışı taslakları ve bekleyen işlemleri koru.
- İşlem kimliğiyle yinelenen kayıtları önle.
- Sunucu onayı gelmeden gönderildi gösterme.
- Sürüm çakışmalarında veriyi sessizce ezme.
- Geçici ve kalıcı hataları ayır.

8. hafta
- Arka plana geçerken taslakları kaydet.
- Yeniden açılışta uygun taslağı geri yükle.
- Controller, Timer ve abonelikleri temizle.
- Kapanmış ekranları güncelleme.
- Uygulamaya dönüşte oturum ve veriyi yeniden doğrula.

## 6. Tasarım
- Türkçe arayüz.
- Bordo-antrasit tema.
- Açık ve koyu tema seçeneği.
- LitCollab logosunda L harfi.
- Küçük ekranlarda taşma olmamalı.
- Dokunma alanları en az 44 mantıksal piksel olmalı.
- Metin ölçeklendirmesi desteklenmeli.
- Her işlem anlaşılır geri bildirim vermeli.

## 7. Güvenlik
- Şifreleri Firestore'a yazma.
- Gemini anahtarını mobil uygulamaya koyma.
- Rol ve planı istemciden gelen değere göre belirleme.
- Firestore ve Storage kurallarını uygula.
- Sunucu işlemlerinde kimlik ve yetkiyi doğrula.
- Özel PDF dosyalarını herkese açık yayımlama.
- Free kullanıcının PDF yükleme sınırını sunucuda denetle.

## 8. Test
- Birim testleri ekle.
- Uygun ekranlar için widget testleri ekle.
- Yetki kurallarını Firebase Emulator ile test et.
- Ağ kesintisi ve zaman aşımını test et.
- Başarısız işlemlerde veri kaybı olmadığını doğrula.
- Test çalıştırılamadıysa başarılı olarak raporlama.

## 9. PDD Kaydı
Her geliştirme sonunda şunları kaydet.
- Prompt ID ve sürümü
- Kullanılan prompt
- Oluşturulan ve değiştirilen dosyalar
- Alınan teknik kararlar
- Test komutları ve sonuçları
- Düzeltmeler
- Tamamlanmayan işler

## 10. Çalışma Sınırı
Yalnızca istenen modülü geliştir.
Mevcut çalışan özellikleri bozma.
Onaylanmamış iş kurallarını kendiliğinden değiştirme.
Eksik yapılandırmaları açıkça raporla.