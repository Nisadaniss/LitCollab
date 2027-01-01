# home erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/home/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- HOME-002 — Devam kartı son açılan ve erişimi süren çalışmayı açar. Çalışma yoksa İlk çalışmanı oluştur düğmesi yeni çalışma ekranına gider.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
