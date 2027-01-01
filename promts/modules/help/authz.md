# help erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/help/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- HELP-001 — Profil üzerinden Yardım ekranına gidilir. Başlarken, makale ve alıntı, çalışma, AI, gizlilik ve üyelik konularında aranabilir sorular sun.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
