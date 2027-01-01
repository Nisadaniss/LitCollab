# tasks geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/tasks.md`, `promts/screen/task-detail.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Ortak çalışma → Görevler |
| Başarı | Atama veya durum değişiminden sonra listeyi güncelle |
| Hata | Yetki veya ağ hatasında eski durumu koru |
| Geri/iptal | Görev listesinden aynı çalışmaya dön |

## Gereksinimler
- TASKS-001 — Ortak çalışma ekranındaki Görevler düğmesi ilgili alanın görev listesine gider. Tümü, Bana atanan ve Atadıklarım filtreleri bulunur.
- TASKS-002 — Owner ve Admin başlık, açıklama, aktif üye ve son tarih girerek görev atar. Viewer görev alamaz.
- TASKS-003 — Atanan kişi Atandı durumunu kabul veya reddeder; kabul edilen görevi tamamlar. Reddedilen görev yönetici tarafından yeniden atanabilir. Her geçişi kim ve ne zaman bilgisiyle kaydet.
- TASKS-004 — Görev detayında geçmiş ve yorumlar bulunur. Atamada alıcıya, durum değişiminde atayana uygulama içi bildirim oluştur.

## İlgili ders konuları
2: işlem sürerken çift gönderimi engelle; 4: çalışma bağlamına geri dön; 5: ortak görev durumu; 7: onaylanmayan değişikliği tamamlandı gösterme.

### 2. hafta · görev atama ve durum geçişleri
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · görev atama ve durum geçişleri
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · görev atama ve durum geçişleri
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · görev atama ve durum geçişleri
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-TASKS-001
- İlgili gereksinimler: TASKS-002, TASKS-003
- Senaryo ve beklenen sonuç: Atanmayan kişi durumu değiştiremez.
- Durum: Çalıştırılmadı

### TEST-TASKS-002
- İlgili gereksinimler: TASKS-003, TASKS-004
- Senaryo ve beklenen sonuç: Kabul edilen görev tamamlanabilir; geçmiş ve bildirim tutarlıdır.
- Durum: Çalıştırılmadı

### TEST-TASKS-003
- İlgili gereksinimler: TASKS-003
- Senaryo ve beklenen sonuç: Başarısız değişiklikte eski durum korunur.
- Durum: Çalıştırılmadı
