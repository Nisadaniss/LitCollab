# friendship geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/friends.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Profil → Arkadaşlarım |
| Başarı | İstek durumunu ve arkadaş listesini güncelle |
| Hata | Tekrarlanan isteği reddet |
| Geri/iptal | Profile dön |

## Gereksinimler
- FRIENDSHIP-001 — Arkadaşlarım ekranında ad veya bölümle ara, Arkadaş bul üzerinden istek gönder, gönderilen istekleri ve kalan süreyi göster.
- FRIENDSHIP-002 — Kendine, mevcut arkadaşa veya bekleyen isteğin sahibine ikinci istek gönderilemez. İstek 5 gün geçerlidir. Kabul iki tarafın arkadaşlığını oluşturur; reddetme veya geri alma isteği kapatır.
- FRIENDSHIP-003 — Takip yalnızca herkese açık içerik ilişkisi sağlar; özel çalışma erişimi sağlamaz.

## İlgili ders konuları
3: arama sırası; 6: sunucu zamanı; 7: atomik kabul ve tekrar önleme.

### 3. hafta · arkadaşlık istekleri
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 6. hafta · arkadaşlık istekleri
Uygulama: Kalıcı kullanıcı verisiyle önbelleği ayır. Yerel kayıt kimliğini, şema sürümünü ve veri doğrulamasını koru.

Doğrulama: Uygulamayı yeniden aç. Eksik veya bozuk kayıt ve eski şema sürümünde geçerli kullanıcı verisinin kaybolmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · arkadaşlık istekleri
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-FRIENDSHIP-001
- İlgili gereksinimler: FRIENDSHIP-002
- Senaryo ve beklenen sonuç: Aynı kişiye ikinci bekleyen istek oluşturulmaz.
- Durum: Çalıştırılmadı

### TEST-FRIENDSHIP-002
- İlgili gereksinimler: FRIENDSHIP-002
- Senaryo ve beklenen sonuç: Süresi dolan istek kabul edilemez.
- Durum: Çalıştırılmadı

### TEST-FRIENDSHIP-003
- İlgili gereksinimler: FRIENDSHIP-002
- Senaryo ve beklenen sonuç: Kabul sonrası iki taraf arkadaş listesini görür.
- Durum: Çalıştırılmadı
