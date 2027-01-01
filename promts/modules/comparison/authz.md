# comparison erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/comparison/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- COMPARISON-003 — Oluşturma bir AI hakkı kullanır; makaleleri tekrar analiz etme. Yetkili kullanıcı sonucu belgeye tablo olarak ekler.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
