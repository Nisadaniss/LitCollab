# friendship erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/friendship/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- FRIENDSHIP-003 — Takip yalnızca herkese açık içerik ilişkisi sağlar; özel çalışma erişimi sağlamaz.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
