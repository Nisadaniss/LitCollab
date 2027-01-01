# authentication erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/authentication/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- AUTHENTICATION-005 — Yetki için uid kullan; doğrulanmamış e-posta adresini kimlik kanıtı sayma.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
