# article-reader erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/article-reader/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- ARTICLE_READER-003 — Metin alınamazsa hata ve yetki varsa PDF görüntüleme alternatifi sun. Özel PDF'yi yalnızca çalışma üyeleri açabilir.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
