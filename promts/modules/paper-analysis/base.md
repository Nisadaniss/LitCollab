# paper-analysis geliştirme promptu

## Görev
Önce mevcut kodu ve bağımlılıkları incele, eksik yapılandırmayı bildir. Yalnızca bu modülü uygula. Mevcut Flutter katmanlarını ve çalışan Firebase/PDF kodunu koru. Ekranları aşağıdaki dosyalardan üret.

## Önce oku
`promts/index.md`, `promts/rules/project-overview.md`, `promts/rules/technical-architecture.md`, `promts/security/authorization.md`, `promts/rules/mobile-development-principles.md`, `promts/rules/development-rules.md`. Veri değişiyorsa `promts/rules/database-design.md` içindeki ilgili koleksiyonları oku.

Ekranlar `promts/screen/paper-analysis.md`.

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Okuyucu veya çalışma → Analiz et |
| Başarı | Hazır analizi göster ve bildirim oluştur |
| Hata | Hata durumunda kontrollü tekrar sun |
| Geri/iptal | Başlangıç ekranına dön |

## Gereksinimler
- PAPER_ANALYSIS-001 — Analiz et düğmesiyle başlat; kaynağı eklemek otomatik analiz başlatmaz. Amaç, yöntem, veri kümesi, temel bulgular, sınırlılıklar ve anahtar kelimeleri göster.
- PAPER_ANALYSIS-002 — Hazır analiz varsa yeniden çağrı ve hak tüketimi yapma. Özel PDF analizini çalışma erişimiyle sınırla. Başarısız analizde hak düşmez; en fazla 3 kontrollü tekrar sun.

## İlgili ders konuları
3: uzun işlem ve hata; 7: yinelenen işlemleri önleme; 8: ekrandan çıkılsa da işlem sonucunu takip et.

### 3. hafta · makale analizi
Uygulama: Ağ işlemini async/await ile yürüt. Yanıtı doğrula, zaman aşımı ve yetki hatasını ayır. Tekrarın yan etkisini kontrol et.

Doğrulama: Gecikmiş, hatalı ve zaman aşımına uğramış yanıtları dene. Eski yanıt yeni sonucu ezmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 7. hafta · makale analizi
Uygulama: Yerel taslak, bekleyen işlem ve sunucu onayını ayır. İşlem kimliği ve sürümle tekrarları ve çakışmaları yönet.

Doğrulama: Bağlantı kesilmesi, yanıt kaybı ve iki cihazda eski sürümle kayıt durumlarında yinelenen veya sessizce ezilen veri olmadığını doğrula. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

### 8. hafta · makale analizi
Uygulama: Arka plana geçerken bekleyen taslağı kaydet. Controller, timer ve abonelikleri temizle. Geç yanıtta ekranın açık olup olmadığını kontrol et.

Doğrulama: Arka plana geçip dön, ekranı tekrar açıp kapat ve geç yanıtı dene. Taslak korunmalı ve kapalı ekran güncellenmemeli. Uygun olmayan adımları gerekçesiyle kapsam dışında belirt.

## Uygulama ve doğrulama
View, ChangeNotifier/ViewModel, Repository ve Service sorumluluklarını ayır. Yüklenme, boş, hata, iptal ve geri dönüşü uygula. Ders bölümündeki her davranışı ilgili gereksinim ve testle doğrula. Açık kararlar için `promts/pdd-logs/decision-log.md` dosyasına bak; onaysız kararı tamamlandı gösterme. `flutter analyze` ve ilgili `flutter test` testlerini çalıştır. Gerektiğinde Emulator ve PDF API testlerini çalıştır. Gerçek sonuçları `promts/pdd-logs/development-history.md` içine kaydet.

## Test senaryoları

### TEST-PAPER_ANALYSIS-001
- İlgili gereksinimler: PAPER_ANALYSIS-002
- Senaryo ve beklenen sonuç: Önbellekteki analiz hakkı azaltmaz.
- Durum: Çalıştırılmadı

### TEST-PAPER_ANALYSIS-002
- İlgili gereksinimler: PAPER_ANALYSIS-002
- Senaryo ve beklenen sonuç: Özel PDF analizi başka alana sızmaz.
- Durum: Çalıştırılmadı

### TEST-PAPER_ANALYSIS-003
- İlgili gereksinimler: PAPER_ANALYSIS-002
- Senaryo ve beklenen sonuç: Başarısız analiz hak düşürmez.
- Durum: Çalıştırılmadı
