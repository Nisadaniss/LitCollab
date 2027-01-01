# Karar kaydı

## Kesinleşen tercihler
- Mimari — Flutter, Firebase Spark Authentication ve Firestore; bilgisayarda yalnızca PDF için Spring Boot/PDFBox. Amaç kart gerektirmeyen geliştirme. Firebase Storage ve Cloud Functions Spark üzerinde kullanılmaz.
- Tasarım — Bordo-antrasit, L simgesi, koyu mod ayarlarda, görevler çalışma alanında, ana sayfada devam kartı ve açık taramalar, çalışma içi AI.
- Üyelik — Gerçek ödeme yok. Free arama açık, 4 farklı PDF; Premium uygulama düzeyinde sınırsız PDF. Dosya başına 10 MB ve 15 sayfa.
- Kimlik — Kayıtta e-posta doğrulaması istenmez. Şifre sıfırlama bağlantısı ayrı bir akıştır.

## Önceki kararlar ve kalan dağıtım konuları
- PDF sayımı kararı aşağıda kesinleştirildi. Aynı anda 4 aktif PDF tutulur, silme yer açar.
- Premium demo planının güvenli etkinleştirilmesi ve FCM gönderimi için canlı dağıtım kararı henüz verilmedi. Spring Boot yalnızca PDF kapsamındadır.
- PDF sunucusuna internet üzerinden güvenli erişim ve sunum dağıtımı belirlenmedi.
- Premium ekranında planı demo olarak etkinleştirme onayından sonra sonuç Premium ekranında gösterilir; vazgeç önceki ekrana döner. Gerçek ödeme yapılmaz.

## Yeni kayıt biçimi
Tarih, karar, gerekçe, onay durumu ve etkilenen modülleri ekle.

## 2027-01-01 — Kullanıcı tarafından onaylanan kararlar
- Gemini için Spring Boot’tan ayrı yerel Node.js servisi kullanılacak. Firebase kimliği ve bağlam yetkisi doğrulanacak, 5/50 kota atomik yönetilecek.
- Free sınırı aynı anda 4 aktif PDF. Silme yer açar, yeniden yükleme aktif sayıya dahil edilir.
- Belge çakışmasında kayıt durur. Taslak korunur, kullanıcı güncel belgeyi yeniden yükleme veya karşılaştırma seçeneği görür.
- AI sohbet eki yalnızca PDF, en fazla 10 MB ve 15 sayfa. Kullanıcı gönderimi onaylamadan iletilmez; kalıcı saklanmaz.
