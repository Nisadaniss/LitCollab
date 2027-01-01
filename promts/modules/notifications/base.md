# notifications geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/notifications.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Bildirimler |
| Başarı | Yetkili hedef kaydı aç |
| Hata | Silinmiş veya yetkisiz hedefi açıklayarak kapat |
| Geri/iptal | Bildirim listesine dön |

## Gereksinimler
- NOTIFICATIONS-001 — Bildirimler ekranında arkadaşlık istekleri, çalışma davetleri ve diğer olayları göster. Kabul/Reddet ilgili kayıt üzerinden işlenir. Tümünü okundu yap işlemini sun.
- NOTIFICATIONS-002 — Görev, yorum, yayın ve rol olayları ilgili kullanıcıya kayıt oluşturur. Bildirimden hedef kayda giderken erişimi tekrar kontrol et.
- NOTIFICATIONS-003 — Uygulama içi kayıt Firestore'da tutulur. Telefon push gönderimi FCM için güvenilir sunucu kimliği gerektirir; gönderici altyapısı kararı bekleniyor. İstemciye sunucu anahtarı koyma.

## İlgili ders konuları
4: bildirimden güvenli gezinme; 5: okunmamış sayısı; 3: teslim hatası; 8: abonelik temizliği.

### 3. hafta · bildirim listesi
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · bildirim listesi
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · bildirim listesi
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · bildirim listesi
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-NOTIFICATIONS-001
- İlgili gereksinimler: NOTIFICATIONS-001, NOTIFICATIONS-003
- Senaryo ve beklenen sonuç: Başka kullanıcının bildirimi okunamaz.
- Durum: Çalıştırılmadı

### TEST-NOTIFICATIONS-002
- İlgili gereksinimler: NOTIFICATIONS-002
- Senaryo ve beklenen sonuç: Hedef silinmişse güvenli açıklama gösterilir.
- Durum: Çalıştırılmadı

### TEST-NOTIFICATIONS-003
- İlgili gereksinimler: NOTIFICATIONS-003
- Senaryo ve beklenen sonuç: Push başarısız olsa da uygulama içi kayıt korunur.
- Durum: Çalıştırılmadı
