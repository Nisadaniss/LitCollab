# settings erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/settings/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- SETTINGS-003 — Sahip olunan ortak alanlar devredilmeden hesabı silme. Kullanıcı verilerini başka hesaba gösterme.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
