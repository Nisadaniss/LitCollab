# offline-sync geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/offline-status.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Belge editörü ve bağlantı geri dönüşü |
| Başarı | Onaylanan işlemi kuyruktan çıkar |
| Hata | Taslağı koru, çakışmayı bildir |
| Geri/iptal | Taslağı ilgili belgede geri yükle |

## Gereksinimler
- OFFLINE_SYNC-001 — SQLite taslakları kullanıcı ve kayıt kimliğiyle ayır. Önbellek ve kullanıcı taslağını ayrı tut; son alınma zamanını göster.
- OFFLINE_SYNC-002 — Çevrimdışıyken belge taslağı düzenlenebilir. Rol, üyelik, yayın ve plan değişikliği sunucu onayı olmadan tamamlandı gösterilmez.
- OFFLINE_SYNC-003 — Kalıcı kuyrukta işlem kimliği ve başlangıç sürümünü tut. Yeniden bağlantıda yetkiyi ve sürümü kontrol et. Geçici hatalarda artan bekleme, kalıcı hatalarda kullanıcıya açıklama uygula.
- OFFLINE_SYNC-004 — Yanıt kaybolduysa aynı işlemi kimliğiyle sorgula. Silinen kaydı eski taslakla yeniden oluşturma. Firestore çevrimdışı yazmaları ile özel kuyruğun aynı değişikliği iki kez göndermesini önle.

## İlgili ders konuları
6: şema sürümü ve yerel veri bütünlüğü; 7: kuyruk, idempotency ve çakışma; 8: uygulama yeniden açılışı.

### 6. hafta · çevrimdışı kuyruk ve taslak
Uygulama: Kalıcı kullanıcı verisiyle önbelleği ayır. Yerel kayıt kimliğini, şema sürümünü ve veri doğrulamasını koru.

Doğrulama: Uygulamayı yeniden aç. Eksik veya bozuk kayıt ve eski şema sürümünde geçerli kullanıcı verisinin kaybolmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · çevrimdışı kuyruk ve taslak
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · çevrimdışı kuyruk ve taslak
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-OFFLINE_SYNC-001
- İlgili gereksinimler: OFFLINE_SYNC-001, OFFLINE_SYNC-003
- Senaryo ve beklenen sonuç: Uygulama kapanınca bekleyen taslak korunur.
- Durum: Çalıştırılmadı

### TEST-OFFLINE_SYNC-002
- İlgili gereksinimler: OFFLINE_SYNC-003, OFFLINE_SYNC-004
- Senaryo ve beklenen sonuç: Yanıt kaybında tekrar gönderim ikinci kayıt oluşturmaz.
- Durum: Çalıştırılmadı

### TEST-OFFLINE_SYNC-003
- İlgili gereksinimler: OFFLINE_SYNC-002, OFFLINE_SYNC-003
- Senaryo ve beklenen sonuç: Yetki kaybında gönderim durur ve taslak korunur.
- Durum: Çalıştırılmadı
