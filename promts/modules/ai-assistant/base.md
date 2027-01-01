# ai-assistant geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/ai-assistant.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma editöründe mesaj kutusundaki + düğmesi |
| Başarı | Dosyayı ek listesinde göster; gönderimde AI servisine ilet |
| Hata | Dosya adını ve konuşmayı koru, sebebi göster |
| Geri/iptal | Göndermeden eki listeden kaldır; çalışma içi paneli kapatınca aynı çalışmada kal |

## Gereksinimler
- AI_ASSISTANT-001 — Genel AI sekmesinden veya çalışma alanı içindeki AI panelinden sohbet açılır. Bağlamsız, çalışma veya makale bağlamı seçilebilir; yalnızca erişilebilir bağlamları göster.
- AI_ASSISTANT-002 — Mesaj kutusunda LitCollab AI’ya sor yer tutucusu ve dosya seçen + düğmesi bulunur. Ekleri gönderim öncesi kaldırabil. Hızlı soru çipleri ve zorunlu karşılama balonu gösterme.
- AI_ASSISTANT-003 — Yanıt beklenirken durum göster. Yanıtta Kopyala ve yetki varsa Belgeye ekle sun. Viewer sohbet edebilir, belgeyi değiştiremez.
- AI_ASSISTANT-004 — Free günlük 5, Premium günlük 50 başarılı işlem kullanır. Kota sunucuda doğrulanmalı; başarısız veya yetkisiz işlem hak düşürmez. Eşzamanlı istekler için rezervasyon ve iade tasarla.
- AI_ASSISTANT-005 — AI yanıtları gerçek Gemini API çağrısından alınır; sabit veya sahte yanıt kullanılmaz. Gemini anahtarı istemciye konmaz. Gemini çağrısı ve 5/50 günlük kota denetimi Spring Boot’tan ayrı yerel Node.js servisi üzerinden yapılır. Firebase ID tokenını doğrula ve bağlam erişimini denetle. Başarısız çağrı hakkı tüketmez. Sohbet eki yalnızca PDF, en fazla 10 MB ve 15 sayfadır. Sunucuda da doğrula. Kullanıcı gönderimi onaylamadan eki iletme; kalıcı depolama yapma.

## İlgili ders konuları
3: asenkron çağrı, timeout; 5: sohbet durumu; 7: kota tutarlılığı; 8: panel kapanınca geç yanıtı kapalı ekrana yazma.

### 3. hafta · AI sohbet paneli
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 5. hafta · AI sohbet paneli
Uygulama: Ortak veriyi Repository üzerinden tek kaynaktan sun. Ekran durumunu ChangeNotifier ile yönet ve dinleyicileri temizle.

Doğrulama: Aynı veriyi iki ekranda değiştirip tutarlılığı ve ekran kapanınca dinleyicinin kaldırılmasını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · AI sohbet paneli
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · AI sohbet paneli
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-AI_ASSISTANT-001
- İlgili gereksinimler: AI_ASSISTANT-001, AI_ASSISTANT-004
- Senaryo ve beklenen sonuç: Yetkisiz çalışma bağlamı reddedilir ve hak düşmez.
- Durum: Çalıştırılmadı

### TEST-AI_ASSISTANT-002
- İlgili gereksinimler: AI_ASSISTANT-004
- Senaryo ve beklenen sonuç: Eşzamanlı istekler günlük kotayı aşamaz.
- Durum: Çalıştırılmadı

### TEST-AI_ASSISTANT-003
- İlgili gereksinimler: AI_ASSISTANT-002, AI_ASSISTANT-003, AI_ASSISTANT-005
- Senaryo ve beklenen sonuç: Başarısız yanıt taslağı korur; panelden çıkmak bağlamı kaybettirmez.
- Durum: Çalıştırılmadı

### TEST-AI_ASSISTANT-004
- İlgili gereksinimler: AI_ASSISTANT-005
- Senaryo ve beklenen sonuç: Gerçek Gemini yanıtı ekranda gösterilir. Servis yapılandırılmamışsa açık hata gösterilir; örnek veya sabit yanıt sunulmaz.
- Durum: Çalıştırılmadı
