# citations erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/citations/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
Bu modüle özgü ek rol tanımlanmamıştır. Ortak oturum ve erişim kurallarını uygula.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
