# profile geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/profile.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Profil |
| Başarı | Özet sayıdan ilgili listeyi aç |
| Hata | Profil yüklenemezse tekrar sun |
| Geri/iptal | Profil kökünde kal |

## Gereksinimler
- PROFILE-001 — Profilde fotoğraf, adın yanında bağlantı sayısı, üniversite, bölüm, biyografi ve plan göster.
- PROFILE-002 — Aktif çalışma, kaydedilen ve bekleyen görev sayılarını profil özetinde göster; sayıya dokununca ilgili liste açılır. Ayrı Görevlerim menü satırı bulunmaz.
- PROFILE-003 — Arkadaşlarım, Kaydedilenler, Paylaşımlarım, Hesap ayarları, Üyelik ve Premium, Yardım bağlantıları gösterilir. Arkadaşlarım altında avatar önizlemesi bulunmaz.

## İlgili ders konuları
1: erişilebilir kartlar; 5: sayılar ortak Repository verisinden; 3: yükleme ve hata durumları.

### 1. hafta · profil özeti
Uygulama: Dar ekran, büyük yazı, erişilebilir etiket ve bağlantı durumunu destekle.

Doğrulama: Dar ekranda taşmayı, büyük metni ve bağlantı kesildiğinde açıklamayı kontrol et. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 3. hafta · profil özeti
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · profil özeti
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-PROFILE-001
- İlgili gereksinimler: PROFILE-001
- Senaryo ve beklenen sonuç: Bağlantı sayısı adın yanında görünür.
- Durum: Çalıştırılmadı

### TEST-PROFILE-002
- İlgili gereksinimler: PROFILE-002, PROFILE-003
- Senaryo ve beklenen sonuç: Görevlerim satırı ve arkadaş avatar önizlemesi görünmez.
- Durum: Çalıştırılmadı

### TEST-PROFILE-003
- İlgili gereksinimler: PROFILE-002
- Senaryo ve beklenen sonuç: Özet sayıları ilgili listelerle tutarlıdır.
- Durum: Çalıştırılmadı
