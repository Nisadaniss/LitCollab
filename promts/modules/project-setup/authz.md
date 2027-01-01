# project-setup erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/project-setup/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- PROJECT_SETUP-001 — Mevcut Flutter projesini ve Android yapılandırmasını incele. lib/core, models, providers, repositories, screens, services ve widgets dizinlerini koru.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
