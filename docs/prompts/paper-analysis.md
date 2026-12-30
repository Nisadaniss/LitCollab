# PDD-012 - Makale Analizi ve Karşılaştırma

## Analiz
Kullanıcı Analiz et düğmesine basınca başlat.
Makale eklendiğinde otomatik analiz yapma.

## Çıktı Alanları
- Amaç
- Yöntem
- Veri kümesi
- Temel bulgular
- Sınırlılıklar
- Anahtar kelimeler

## Önbellek
ArXiv makalelerinde kararlı makale kimliği kullan.
Hazır analiz varsa yeniden model çağırma.
Önbellekten okuma AI hakkı düşürmez.
Özel PDF analizini yalnızca ilgili çalışma
alanı kapsamında sakla.

## İşlem Durumu
Hazırlanıyor, tamamlandı ve başarısız durumlarını ayır.
Uzun işlem sunucuda sürüyorsa ekran kapandığında
sonucu kaybetme.
Tamamlanınca bildirim gönder.
Başarısız analizde hak düşme.
En fazla 3 kontrollü yeniden deneme uygula.

## Karşılaştırma
En fazla 4 analiz edilmiş makale seçilebilir.
Analiz edilmemiş makalede Önce analiz et göster.
İsteğe bağlı karşılaştırma sorusu alınabilmeli.
Matris sütunları
- Amaç
- Yöntem
- Veri kümesi
- Temel bulgu
- Sınırlılık

Matrisi oluşturma 1 AI hakkı kullanır.
Hazır analizleri kullan.
Aynı makaleleri yeniden analiz etme.
Yetkili kullanıcı matrisi belgeye tablo olarak ekleyebilir.

## Testler
Dört makale sınırı, analiz edilmemiş kaynak,
önbellek erişimi, özel PDF izolasyonu,
başarısız analiz ve kota tutarlılığını test et.