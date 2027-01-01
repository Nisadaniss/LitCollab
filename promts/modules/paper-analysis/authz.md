# paper-analysis erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/paper-analysis/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- PAPER_ANALYSIS-002 — Hazır analiz varsa yeniden çağrı ve hak tüketimi yapma. Özel PDF analizini çalışma erişimiyle sınırla. Başarısız analizde hak düşmez; en fazla 3 kontrollü tekrar sun.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
