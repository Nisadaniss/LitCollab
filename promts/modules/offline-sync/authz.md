# offline-sync erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/offline-sync/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- OFFLINE_SYNC-002 — Çevrimdışıyken belge taslağı düzenlenebilir. Rol, üyelik, yayın ve plan değişikliği sunucu onayı olmadan tamamlandı gösterilmez.
- OFFLINE_SYNC-003 — Kalıcı kuyrukta işlem kimliği ve başlangıç sürümünü tut. Yeniden bağlantıda yetkiyi ve sürümü kontrol et. Geçici hatalarda artan bekleme, kalıcı hatalarda kullanıcıya açıklama uygula.
- OFFLINE_SYNC-004 — Yanıt kaybolduysa aynı işlemi kimliğiyle sorgula. Silinen kaydı eski taslakla yeniden oluşturma. Firestore çevrimdışı yazmaları ile özel kuyruğun aynı değişikliği iki kez göndermesini önle.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
