# AI asistanı - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Çalışma editöründe mesaj kutusundaki + düğmesi |
| Başarı | Dosyayı ek listesinde göster; gönderimde AI servisine ilet |
| Hata | Dosya adını ve konuşmayı koru, sebebi göster |
| Geri/iptal | Göndermeden eki listeden kaldır; çalışma içi paneli kapatınca aynı çalışmada kal |

## Kapsam ve iş kuralları
- AI_ASSISTANT-001 — Genel AI sekmesinden veya çalışma alanı içindeki AI panelinden sohbet açılır. Bağlamsız, çalışma veya makale bağlamı seçilebilir; yalnızca erişilebilir bağlamları göster.
- AI_ASSISTANT-002 — Mesaj kutusunda LitCollab AI’ya sor yer tutucusu ve dosya seçen + düğmesi bulunur. Ekleri gönderim öncesi kaldırabil. Hızlı soru çipleri ve zorunlu karşılama balonu gösterme.
- AI_ASSISTANT-003 — Yanıt beklenirken durum göster. Yanıtta Kopyala ve yetki varsa Belgeye ekle sun. Viewer sohbet edebilir, belgeyi değiştiremez.
- AI_ASSISTANT-004 — Free günlük 5, Premium günlük 50 başarılı işlem kullanır. Kota sunucuda doğrulanmalı; başarısız veya yetkisiz işlem hak düşürmez. Eşzamanlı istekler için rezervasyon ve iade tasarla.
- AI_ASSISTANT-005 — AI yanıtları gerçek Gemini API çağrısından alınır; sabit veya sahte yanıt kullanılmaz. Gemini anahtarı istemciye konmaz. Güvenilir sunucu yolu ve kota doğrulama servisi henüz kararlaştırılmadı. Bu yol belirlenene kadar entegrasyonu hazır gösterme. Ek dosya türleri, boyut sınırı ve saklama/gizlilik kuralı henüz belirlenmediği için ekleri AI servisine gönderme.

## İlgili ders konuları
3: asenkron çağrı, timeout; 5: sohbet durumu; 7: kota tutarlılığı; 8: panel kapanınca geç yanıtı kapalı ekrana yazma.

## Kabul ölçütleri
## TEST-AI_ASSISTANT-001
- İlgili gereksinimler: AI_ASSISTANT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Yetkisiz çalışma bağlamı reddedilir ve hak düşmez.
- Durum: Çalıştırılmadı

## TEST-AI_ASSISTANT-002
- İlgili gereksinimler: AI_ASSISTANT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Eşzamanlı istekler günlük kotayı aşamaz.
- Durum: Çalıştırılmadı

## TEST-AI_ASSISTANT-003
- İlgili gereksinimler: AI_ASSISTANT modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarısız yanıt taslağı korur; panelden çıkmak bağlamı kaybettirmez.
- Durum: Çalıştırılmadı
