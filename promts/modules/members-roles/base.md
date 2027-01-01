# members-roles geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/members.md`, `promts/screen/role-management.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Ortak çalışma → Üyeler → ilgili üye veya Davet et |
| Başarı | Daveti veya rol değişikliğini üyeler listesinde göster |
| Hata | Yetki veya kapasite hatasında mevcut listeyi koru |
| Geri/iptal | Aynı çalışma alanına dön |

## Gereksinimler
- MEMBERS_ROLES-001 — Üyeler ekranında aktif ve bekleyen davetleri, rolü ve kapasiteyi göster. Owner ve Admin arkadaşlarını davet edebilir.
- MEMBERS_ROLES-002 — Free sınırı sahip dahil 3, Premium varsayılanı 10 kişidir. Bekleyen davetleri kapasite hesabına kat ve kabul sırasında tekrar kontrol et.
- MEMBERS_ROLES-003 — Yalnızca Owner rol değiştirir veya sahipliği devreder. Admin yalnızca Member ve Viewer üyeleri çıkarabilir. Rol değişikliği sunucuda doğrulanır.

## İlgili ders konuları
2: işlem sırasında tekrar basmayı önleme; 4: rol kontrollü geçiş; 5: üyelik tek kaynaktan; 7: eşzamanlı kapasite kontrolü.

### 2. hafta · üyelik ve rol yönetimi
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · üyelik ve rol yönetimi
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · üyelik ve rol yönetimi
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · üyelik ve rol yönetimi
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-MEMBERS_ROLES-001
- İlgili gereksinimler: MEMBERS_ROLES-002
- Senaryo ve beklenen sonuç: Dolu alanda davet kabulü reddedilir.
- Durum: Çalıştırılmadı

### TEST-MEMBERS_ROLES-002
- İlgili gereksinimler: MEMBERS_ROLES-003
- Senaryo ve beklenen sonuç: Admin Owner rolünü değiştiremez.
- Durum: Çalıştırılmadı

### TEST-MEMBERS_ROLES-003
- İlgili gereksinimler: MEMBERS_ROLES-001, MEMBERS_ROLES-002
- Senaryo ve beklenen sonuç: Davet iptalinde kapasite ve liste güncellenir.
- Durum: Çalıştırılmadı
