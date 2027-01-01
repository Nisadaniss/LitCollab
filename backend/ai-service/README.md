# LitCollab yerel AI servisi

Node.js 20 veya üzeri gerekir. Servis Firebase ID tokenını doğrular, çalışma üyeliğini kontrol eder ve Gemini çağrısını yapar. Spring Boot yalnızca PDF işlemlerini yürütür. Kota UTC gününe göre Firestore üzerinde işlem içinde ayrılır. Başarısız istekler hakkı tüketmez. Aynı analiz için önbellek ve eşzamanlı işlem kilidi kullanılır.

## Çalıştırma

Bu klasörde PowerShell açın. Önce `npm ci` çalıştırın. Hizmet hesabı JSON dosyanızı depo dışında tutun ve aşağıdaki yolu kendi dosyanıza göre değiştirin.

```powershell
$env:GOOGLE_APPLICATION_CREDENTIALS = "C:\Users\nisad\Desktop\key\HIZMET_HESABI.json"
.\run-local.ps1
```

Komut Gemini API anahtarını görünmeden ister. Anahtar dosyaya yazılmaz. Anahtarı Git'e veya Flutter koduna eklemeyin. API anahtarını Google AI Studio üzerinden oluşturun. Varsayılan model `gemini-3.5-flash-lite` olarak ayarlıdır. Gerekirse `GEMINI_MODEL` ortam değişkeniyle değiştirin.

Yerel sağlık adresi `http://127.0.0.1:8787/health`. PDF analizi için Spring Boot servisi de 8080 portunda çalışmalıdır. `PDF_API_BASE_URL` varsayılanı `http://127.0.0.1:8080/api` değeridir. Servis varsayılan olarak yalnızca bilgisayarda dinler. Android emülatörü 10.0.2.2 üzerinden erişir. Fiziksel cihazda USB ile 8787 ve 8080 portlarını adb reverse ile yönlendirin ve Flutter'ı 127.0.0.1 adresleriyle başlatın.

Yerel demo dışındaki kullanım için HTTPS ve uygun sunucu dağıtımı gerekir. Özel PDF içerikleri analiz sırasında Gemini hizmetine gönderilir. Ücretsiz katmanda veri kullanımı koşullarını kontrol edin.
