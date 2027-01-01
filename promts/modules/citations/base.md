# citations geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/citations.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Okuyucuda metin seçimi veya editör |
| Başarı | Alıntıyı numarasıyla belgeye ekle |
| Hata | Geçersiz kaynakta belgeyi değiştirme |
| Geri/iptal | Seçimden önceki ekrana dön |

## Gereksinimler
- CITATIONS-001 — Metin seçiminden Çalışmaya ekle ile alıntı oluştur. Aynı makale aynı belge içinde aynı kaynak numarasını kullanır.
- CITATIONS-002 — Kaynaklar bölümünü Kaynakça üstünde göster. Kaynakçada numara, başlık, yazar, yıl ve varsa DOI veya bağlantı bulunur.
- CITATIONS-003 — Kaynağa bağlı alıntı varsa kaynak kaldırma işlemini engelle ve nedenini açıkla.

## İlgili ders konuları
5: kaynak numarası tek kaynaktan; 6: kimlik ve tutarlılık; 7: eşzamanlı değişiklik denetimi.

### 5. hafta · alıntı ve kaynakça
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 6. hafta · alıntı ve kaynakça
Uygulama: Kalıcı kullanıcı verisiyle önbelleği ayır. Yerel kayıt kimliğini, şema sürümünü ve veri doğrulamasını koru.

Doğrulama: Uygulamayı yeniden aç. Eksik veya bozuk kayıt ve eski şema sürümünde geçerli kullanıcı verisinin kaybolmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · alıntı ve kaynakça
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-CITATIONS-001
- İlgili gereksinimler: CITATIONS-001
- Senaryo ve beklenen sonuç: Aynı makaleden iki alıntı aynı numarayı kullanır.
- Durum: Çalıştırılmadı

### TEST-CITATIONS-002
- İlgili gereksinimler: CITATIONS-003
- Senaryo ve beklenen sonuç: Alıntılanan kaynak izinsiz kaldırılmaz.
- Durum: Çalıştırılmadı

### TEST-CITATIONS-003
- İlgili gereksinimler: CITATIONS-002
- Senaryo ve beklenen sonuç: Kaynakça PDF çıktısında başlık altında yer alır.
- Durum: Çalıştırılmadı
