# help geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/help.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Yardım |
| Başarı | İlgili rehber bağlantısını aç veya geri bildirimi kaydet |
| Hata | Boş mesajı engelle, ağ hatasında metni koru |
| Geri/iptal | Profil ekranına dön |

## Gereksinimler
- HELP-001 — Profil üzerinden Yardım ekranına gidilir. Başlarken, makale ve alıntı, çalışma, AI, gizlilik ve üyelik konularında aranabilir sorular sun.
- HELP-002 — Hızlı başlangıç adımları ilgili ekrana götürür. Bize ulaş formunda konu ve mesaj zorunludur. Başarıda onay göster; hatada mesajı koru.

## İlgili ders konuları
2: boş ve hata durumları; 4: yardım bağlantısından gezinme; 3: asenkron gönderim.

### 2. hafta · yardım ve geri bildirim
Uygulama: Başlangıç, yüklenme, başarı, boş ve hata durumlarını ayır. Form varsa doğrula ve çift gönderimi engelle.

Doğrulama: Boş ve geçersiz girdiyi, işlem sürerken ikinci dokunuşu ve hata sonrası geri dönüşü kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · yardım ve geri bildirim
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 4. hafta · yardım ve geri bildirim
Uygulama: Giriş, detay, iptal ve geri dönüşü kimliklerle yönet. Doğrudan bağlantıda oturum ve yetkiyi yeniden denetle.

Doğrulama: Detaydan geri dönmeyi, oturumsuz doğrudan bağlantıyı ve kaydedilmemiş değişiklik uyarısını uygun akışlarda dene. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-HELP-001
- İlgili gereksinimler: HELP-002
- Senaryo ve beklenen sonuç: Boş mesaj gönderilemez.
- Durum: Çalıştırılmadı

### TEST-HELP-002
- İlgili gereksinimler: HELP-002
- Senaryo ve beklenen sonuç: Başarılı geri bildirim kaydedilir.
- Durum: Çalıştırılmadı

### TEST-HELP-003
- İlgili gereksinimler: HELP-002
- Senaryo ve beklenen sonuç: Ağ hatasında mesaj korunur.
- Durum: Çalıştırılmadı
