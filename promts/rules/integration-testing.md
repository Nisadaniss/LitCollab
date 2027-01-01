# Entegrasyon ve sunum testi promptu

## Önce oku
- promts/index.md → genel okuma sırası
- promts/rules/project-overview.md → proje kapsamı
- Test edilecek modüllerin base.md, authz.md ve test senaryoları → beklenen davranış
- promts/rules/technical-architecture.md ve promts/security/authorization.md → entegrasyon sınırları ve erişim
- promts/rules/ui-ux-guidelines.md, promts/rules/mobile-development-principles.md ve promts/rules/development-rules.md → ekran, ders ve geliştirme ölçütleri
- Veri akışları değişiyorsa promts/rules/database-design.md → ilgili koleksiyonlar

## Görev
Android üzerinde kayıt, giriş, arama, çalışma oluşturma, kaynak ekleme, editör ve PDF indirme akışlarını uçtan uca doğrula. Ortak çalışma için iki ayrı kullanıcıyla davet, rol, görev ve erişim sınırlarını dene. Free PDF sınırını ve gerçek ödeme almayan Premium demo geçişini doğrula. AI isteğinin Gemini servisine ulaştığını ve gerçek yanıtın gösterildiğini kontrol et. Servis yapılandırılmamışsa açık hata bekle; sabit yanıtla başarılı gösterme. AI ve push için güvenli sunucu kararı eksikse entegrasyonu tamamlandı olarak işaretleme.

## Doğrulama
flutter analyze ve flutter test çalıştır. Firebase Emulator üzerinde yetkisiz erişim testleri yap. PDF sunucusunu açık ve kapalıyken, hatalı dosyayla ve sınır değerlerinde dene. Ağ kesintisi, taslak kurtarma, çakışma, tema ve geri dönüş davranışını kontrol et. Komut, ortam, sonuç ve çalıştırılamayan senaryoları promts/pdd-logs/development-history.md içine kaydet.
