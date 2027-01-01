# saved-items erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/saved-items/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- SAVED_ITEMS-001 — Profilde Kaydedilenler ekranına erişim ver. Tümü, Makaleler ve Yayınlar filtreleri bulunur. Satırdan içerik açılır veya kaldırılır.
- SAVED_ITEMS-002 — Yayın sahibi içeriği Private yapmışsa içeriği açma; artık erişilemiyor durumunu göster.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
