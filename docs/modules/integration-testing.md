# Entegrasyon ve sunum testi promptu

## Önce oku
- docs/core/00-index.md → genel okuma sırası
- docs/core/01-project-overview.md → proje kapsamı
- Test edilecek modüllerin requirements.md, prompt.md ve test senaryoları → beklenen davranış
- docs/core/02-technical-architecture.md ve docs/core/04-security-and-roles.md → entegrasyon sınırları ve erişim
- docs/core/05-ui-ux-guidelines.md, docs/core/06-mobile-development-principles.md ve docs/core/07-development-rules.md → ekran, ders ve geliştirme ölçütleri
- Veri akışları değişiyorsa docs/core/03-database-design.md → ilgili koleksiyonlar

## Görev
Android üzerinde kayıt, giriş, arama, çalışma oluşturma, kaynak ekleme, editör ve PDF indirme akışlarını uçtan uca doğrula. Ortak çalışma için iki ayrı kullanıcıyla davet, rol, görev ve erişim sınırlarını dene. Free PDF sınırını ve gerçek ödeme almayan Premium demo geçişini doğrula. AI isteğinin Gemini servisine ulaştığını ve gerçek yanıtın gösterildiğini kontrol et. Servis yapılandırılmamışsa açık hata bekle; sabit yanıtla başarılı gösterme. AI ve push için güvenli sunucu kararı eksikse entegrasyonu tamamlandı olarak işaretleme.

## Doğrulama
flutter analyze ve flutter test çalıştır. Firebase Emulator üzerinde yetkisiz erişim testleri yap. PDF sunucusunu açık ve kapalıyken, hatalı dosyayla ve sınır değerlerinde dene. Ağ kesintisi, taslak kurtarma, çakışma, tema ve geri dönüş davranışını kontrol et. Komut, ortam, sonuç ve çalıştırılamayan senaryoları docs/pdd-logs/development-history.md içine kaydet.
