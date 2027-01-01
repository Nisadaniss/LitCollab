# members-roles erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/members-roles/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- MEMBERS_ROLES-001 — Üyeler ekranında aktif ve bekleyen davetleri, rolü ve kapasiteyi göster. Owner ve Admin arkadaşlarını davet edebilir.
- MEMBERS_ROLES-002 — Free sınırı sahip dahil 3, Premium varsayılanı 10 kişidir. Bekleyen davetleri kapasite hesabına kat ve kabul sırasında tekrar kontrol et.
- MEMBERS_ROLES-003 — Yalnızca Owner rol değiştirir veya sahipliği devreder. Admin yalnızca Member ve Viewer üyeleri çıkarabilir. Rol değişikliği sunucuda doğrulanır.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
