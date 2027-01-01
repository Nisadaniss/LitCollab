# premium erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/premium/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- PREMIUM-001 — Mevcut planı, günlük AI kullanımını ve plan karşılaştırmasını göster. Free arama açık, PDF 4 farklı dosya ve AI 5/gündür. Premium AI 50/gün ve PDF adet sınırı yoktur.
- PREMIUM-002 — Premium geçişi yalnızca simülasyondur; kart veya gerçek ödeme alınmaz. Demo onayı planı güvenilir bir ortamda günceller. Güvenilir servis kararı verilene kadar yalnızca ekranda simüle edilir ve Firestore planı değiştirilmez. Başarı ekranında yeni plan ve Premium özelliklerinin etkin olduğu belirtilir. Vazgeç değişiklik yapmadan önceki ekrana döner.
- PREMIUM-003 — Free'ye dönüşte mevcut üyeleri ve belgeleri silme; limit üstündeki alana yeni üye ekleme. İstemci doğrudan plan yazamaz. Simülasyonun güvenli sunucu yetkisi kararı bekleniyor.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
