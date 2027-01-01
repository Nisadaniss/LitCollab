# ai-assistant erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/ai-assistant/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- AI_ASSISTANT-003 — Yanıt beklenirken durum göster. Yanıtta Kopyala ve yetki varsa Belgeye ekle sun. Viewer sohbet edebilir, belgeyi değiştiremez.
- AI_ASSISTANT-004 — Free günlük 5, Premium günlük 50 başarılı işlem kullanır. Kota sunucuda doğrulanmalı; başarısız veya yetkisiz işlem hak düşürmez. Eşzamanlı istekler için rezervasyon ve iade tasarla.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
