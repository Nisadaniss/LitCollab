# notifications erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/notifications/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- NOTIFICATIONS-002 — Görev, yorum, yayın ve rol olayları ilgili kullanıcıya kayıt oluşturur. Bildirimden hedef kayda giderken erişimi tekrar kontrol et.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
