# workspace geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/workspaces.md`, `promts/screen/new-workspace.md`, `promts/screen/workspace-detail.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Çalışmalar |
| Başarı | Yeni çalışma oluşturunca editörü aç |
| Hata | Formu koru, hata göster |
| Geri/iptal | Editörden çalışma listesine dön |

## Gereksinimler
- WORKSPACE-001 — Çalışmalarım ekranında Tümü, Bireysel ve Ortak filtreleri, Yeni çalışma düğmesi ve çalışma kartları bulunur.
- WORKSPACE-002 — Yeni çalışma formunda başlık en fazla 120, isteğe bağlı açıklama en fazla 500 karakterdir. Varsayılan Private seçilir; bireysel alanda Workspace Private sunulmaz.
- WORKSPACE-003 — Oluşturma başarılı olunca ilgili çalışma açılır. Alan ve sahip üyeliği tutarlı oluşturulur.
- WORKSPACE-004 — Ortak alanda Üyeler, Görevler ve AI asistanı erişimi bulunur. AI aynı ekranda açılır. Bireysel alanda üyelik ve görev yönetimi gösterilmez.
- WORKSPACE-005 — Kaynaklar kaynakçanın üzerinde bulunur. Yayın yalnızca izinli yönetici işlemiyle oluşturulur. Silmeden önce onay al, sahiplik devrini kontrol et.

## İlgili ders konuları
4: liste-detay-form ve geri dönüş; 5: ortak veri kaynağı; 2: form doğrulama; 7: sunucu onayı ve sürüm kontrolü.

### 2. hafta · çalışma oluşturma ve liste
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · çalışma oluşturma ve liste
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · çalışma oluşturma ve liste
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · çalışma oluşturma ve liste
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-WORKSPACE-001
- İlgili gereksinimler: WORKSPACE-002
- Senaryo ve beklenen sonuç: Bireysel formda Workspace Private seçilemez.
- Durum: Çalıştırılmadı

### TEST-WORKSPACE-002
- İlgili gereksinimler: WORKSPACE-003
- Senaryo ve beklenen sonuç: Başarılı oluşturma ilgili editörü açar; başarısızlık formu korur.
- Durum: Çalıştırılmadı

### TEST-WORKSPACE-003
- İlgili gereksinimler: WORKSPACE-004
- Senaryo ve beklenen sonuç: Ortak alan AI paneli aynı çalışma bağlamında kalır.
- Durum: Çalıştırılmadı
