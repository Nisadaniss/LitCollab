# Geliştirme kuralları

- Yalnızca istenen modülü geliştir. Mevcut lib yapısını koru. View arayüzü, ViewModel durumu, Repository veri erişimini, Service dış iletişimi yönetir.
- Her modülde ilgili gereksinim kimliğini, ders haftasını ve testini bağla. Kullanıcı akışında giriş noktası, başarılı sonuç, hata, iptal ve geri dönüşü tanımla.
- Firestore Rules ve PDF sunucusu yetkileri istemciden bağımsız doğrular. Gizli anahtarları Git'e veya Flutter'a koyma.
- Açık karar varsa kod üretmeden önce ilgili kararı kullanıcıya sor. Varsayılan öneriyi onaylanmış karar olarak kaydetme.
- Gerçek backend yokken mock sonucu canlı entegrasyon sayma. Eksik yapılandırmayı ve çalıştırılamayan testi açıkça raporla.
- flutter analyze ve flutter test çalıştır; güvenlik kurallarını Emulator ile, PDF API'yi yetki ve kota senaryolarıyla test et.
- Her çalıştırmada gerçek prompt sürümü, değişiklikler, test komutları ve sonuçları development-history.md dosyasına yaz.
