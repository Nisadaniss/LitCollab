# PDD-017 - Test ve Doğrulama

## Referanslar
- docs/prompts/development-rules.md
- İlgili modül promptları
- docs/06-authentication-authorization.md

## Birim Testleri
- Model JSON dönüşümleri
- Form doğrulama
- Rol ve plan kuralları
- PDF kota hesaplama
- Kaynak numaralandırma
- Görev durum geçişleri
- Taslak ve senkronizasyon mantığı

## Widget Testleri
- Giriş ve kayıt
- Ana sayfa
- Makale arama
- Çalışma alanı
- Görevler
- Profil ayarları
- AI mesaj kutusu
- Loading, empty ve error durumları
- Açık ve koyu tema

## Backend Testleri
Firebase Emulator üzerinde
- Oturumsuz erişim reddi
- Üye olmayan kişinin özel belgeye erişim reddi
- Viewer yazma girişimi reddi
- Owner rol değiştirme izni
- Admin'in Owner rolünü değiştirememesi
- Free 4 PDF sınırı
- Eşzamanlı kota kontrolü
- Private yayına erişim reddi
- Özel PDF erişim kuralları

## Entegrasyon Testleri
1. Kayıt ol ve çalışma oluştur.
2. Makale ara ve çalışmaya ekle.
3. Alıntı oluştur ve kaynakçayı doğrula.
4. Ortak alana üye davet et.
5. Görev ata ve tamamla.
6. AI analizi ve matris oluştur.
7. Belgeyi PDF olarak indir.
8. Yayınla ve başka kullanıcıyla kaydet.
9. İnterneti kes, taslak yaz, yeniden bağlan.
10. Çakışma ve erişim kaybı senaryosunu çalıştır.

## Komutlar
flutter analyze
flutter test

Entegrasyon ve Firebase Emulator testlerini
ortam yapılandırmasına uygun çalıştır.

## Rapor
Her test için çalıştırıldı, geçti, başarısız veya
çalıştırılamadı durumunu belirt.
Başarısız testin nedenini ve ilgili dosyayı yaz.
Test edilmemiş özelliği tamamlandı olarak işaretleme.