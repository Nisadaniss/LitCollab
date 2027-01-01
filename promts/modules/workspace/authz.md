# workspace erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/workspace/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- WORKSPACE-002 — Yeni çalışma formunda başlık en fazla 120, isteğe bağlı açıklama en fazla 500 karakterdir. Varsayılan Private seçilir; bireysel alanda Workspace Private sunulmaz.
- WORKSPACE-003 — Oluşturma başarılı olunca ilgili çalışma açılır. Alan ve sahip üyeliği tutarlı oluşturulur.
- WORKSPACE-004 — Ortak alanda Üyeler, Görevler ve AI asistanı erişimi bulunur. AI aynı ekranda açılır. Bireysel alanda üyelik ve görev yönetimi gösterilmez.
- WORKSPACE-005 — Kaynaklar kaynakçanın üzerinde bulunur. Yayın yalnızca izinli yönetici işlemiyle oluşturulur. Silmeden önce onay al, sahiplik devrini kontrol et.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
