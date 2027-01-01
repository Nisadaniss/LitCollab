# profile erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/profile/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- PROFILE-001 — Profilde fotoğraf, adın yanında bağlantı sayısı, üniversite, bölüm, biyografi ve plan göster.
- PROFILE-003 — Arkadaşlarım, Kaydedilenler, Paylaşımlarım, Hesap ayarları, Üyelik ve Premium, Yardım bağlantıları gösterilir. Arkadaşlarım altında avatar önizlemesi bulunmaz.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
