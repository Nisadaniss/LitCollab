# publication erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/publication/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- PUBLICATION-001 — Owner ve Admin başlık, açıklama ve Public/Private görünürlük seçerek yayına alır. Yayın belge, kaynakça ve matrisi içerir; PDF dosyası veya özel dosya yolu içermez.
- PUBLICATION-002 — Public yayın ana sayfada görünür. Private yalnızca sahibine açıktır. Görünürlük değişikliğinde onay al ve erişimi yeniden denetle.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
