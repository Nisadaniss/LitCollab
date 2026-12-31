# Karar kaydı

## Kesinleşen tercihler
- Mimari — Flutter, Firebase Spark Authentication ve Firestore; bilgisayarda yalnızca PDF için Spring Boot/PDFBox. Amaç kart gerektirmeyen geliştirme. Firebase Storage ve Cloud Functions Spark üzerinde kullanılmaz.
- Tasarım — Bordo-antrasit, L simgesi, koyu mod ayarlarda, görevler çalışma alanında, ana sayfada devam kartı ve açık taramalar, çalışma içi AI.
- Üyelik — Gerçek ödeme yok. Free arama açık, 4 farklı PDF; Premium uygulama düzeyinde sınırsız PDF. Dosya başına 10 MB ve 15 sayfa.
- Kimlik — Kayıtta e-posta doğrulaması istenmez. Şifre sıfırlama bağlantısı ayrı bir akıştır.

## Açık kararlar
- PDF silme ve tekrar yükleme 4 farklı dosya sayacını nasıl etkiler? Öneri kullanıcı başına toplam farklı hash, silme sayacı sıfırlamaz.
- AI sohbet eklerinde hangi dosya türleri ve boyutlar kabul edilecek? Karardan önce sunucuya veya modele gönderme.
- Belge çakışmasında eski sürümü reddetme ve taslağı koruma önerisi onay bekler.
- AI kota/bağlam doğrulama, Premium simülasyon yetkisi ve FCM gönderimi için güvenilir uzak servis seçimi bekliyor. Spring Boot yalnızca PDF kapsamındadır.
- PDF sunucusuna internet üzerinden güvenli erişim ve sunum dağıtımı belirlenmedi.
- Premium ekranında planı demo olarak etkinleştirme onayından sonra sonuç Premium ekranında gösterilir; vazgeç önceki ekrana döner. Gerçek ödeme yapılmaz.

## Yeni kayıt biçimi
Tarih, karar, gerekçe, onay durumu ve etkilenen modülleri ekle.
