# document-editor geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/document-editor.md`, `promts/screen/version-history.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Bireysel veya ortak çalışma |
| Başarı | Kaydet sonrası editörde kal, PDF indir |
| Hata | Taslağı koru, çakışmayı bildir |
| Geri/iptal | Kaydedilmemiş değişiklikte çıkış onayı iste |

## Gereksinimler
- DOCUMENT_EDITOR-001 — Çalışma belgesinde başlık, gövde, kalın, italik, altı çizili, başlık ve liste biçimlendirmesi sun. Viewer salt okunur görür.
- DOCUMENT_EDITOR-002 — Kaydet sunucuya gönderir; başarıda aynı ekranda kalır. Hata ve zaman aşımında yerel taslağı koru. Kaydedilmemiş değişikliklerle geri çıkarken kaydet, vazgeç veya kal seçenekleri sun.
- DOCUMENT_EDITOR-003 — Taslağı kullanıcı ve belge kimliğiyle SQLite'ta sakla; başlangıç sürümünü tut. Yazma sırasında geciktirerek, arka plana geçerken hemen kaydet.
- DOCUMENT_EDITOR-004 — Başka cihazda sürüm değişmişse uyar ve taslağı koru; sessizce üzerine yazma. Çakışmada kaydı durdur, yerel taslağı koru. Kullanıcıya güncel belgeyi yeniden yükleme veya karşılaştırma seçeneklerini sun; açık seçim olmadan taslağı silme.
- DOCUMENT_EDITOR-005 — İndir işlemi belgeyi ve altında Kaynakça başlığını taşıyan kaynak listesini tek PDF yapar. Türkçe karakterleri koru.
- DOCUMENT_EDITOR-006 — Premium sürüm geçmişinde önizleme ve yetkili geri yükleme bulunur. Geri yükleme eski kaydı silmeden yeni sürüm oluşturur.

## İlgili ders konuları
6: SQLite, sürüm ve bozuk veri yönetimi; 7: çevrimdışı taslak ve çakışma; 8: AppLifecycleListener, controller, timer ve abonelik temizliği.

### 6. hafta · belge editörü
Uygulama: Kalıcı kullanıcı verisiyle önbelleği ayır. Yerel kayıt kimliğini, şema sürümünü ve veri doğrulamasını koru.

Doğrulama: Uygulamayı yeniden aç. Eksik veya bozuk kayıt ve eski şema sürümünde geçerli kullanıcı verisinin kaybolmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · belge editörü
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · belge editörü
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-DOCUMENT_EDITOR-001
- İlgili gereksinimler: DOCUMENT_EDITOR-003
- Senaryo ve beklenen sonuç: Arka plana geçip yeniden açınca doğru kullanıcı taslağı geri gelir.
- Durum: Çalıştırılmadı

### TEST-DOCUMENT_EDITOR-002
- İlgili gereksinimler: DOCUMENT_EDITOR-004
- Senaryo ve beklenen sonuç: Eski sürüme dayalı kayıt güncel belgeyi sessizce ezmez.
- Durum: Çalıştırılmadı

### TEST-DOCUMENT_EDITOR-003
- İlgili gereksinimler: DOCUMENT_EDITOR-005
- Senaryo ve beklenen sonuç: İndirilen PDF belgeyi ve Kaynakça bölümünü içerir.
- Durum: Çalıştırılmadı

### TEST-DOCUMENT_EDITOR-004
- İlgili gereksinimler: DOCUMENT_EDITOR-002, DOCUMENT_EDITOR-003
- Senaryo ve beklenen sonuç: Başarısız sunucu kaydında taslak silinmez.
- Durum: Çalıştırılmadı
