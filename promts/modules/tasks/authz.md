# tasks erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/tasks/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- TASKS-002 — Owner ve Admin başlık, açıklama, aktif üye ve son tarih girerek görev atar. Viewer görev alamaz.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
