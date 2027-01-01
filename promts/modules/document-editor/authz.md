# document-editor erişim kuralları

`promts/security/authorization.md` içindeki rol matrisini ve `promts/modules/document-editor/base.md` gereksinimlerini uygula. Oturum, sahiplik ve çalışma üyeliğini veri erişiminde doğrula. İstemci görünürlüğü güvenlik denetiminin yerini tutmaz. Firestore Rules ve PDF sunucusu kendi sınırlarında yetkiyi denetler.

## Modüle özgü kurallar
- DOCUMENT_EDITOR-001 — Çalışma belgesinde başlık, gövde, kalın, italik, altı çizili, başlık ve liste biçimlendirmesi sun. Viewer salt okunur görür.
- DOCUMENT_EDITOR-003 — Taslağı kullanıcı ve belge kimliğiyle SQLite'ta sakla; başlangıç sürümünü tut. Yazma sırasında geciktirerek, arka plana geçerken hemen kaydet.
- DOCUMENT_EDITOR-006 — Premium sürüm geçmişinde önizleme ve yetkili geri yükleme bulunur. Geri yükleme eski kaydı silmeden yeni sürüm oluşturur.

## Test
İzinli ve izinsiz kullanıcıyla ilgili base.md testlerini çalıştır. Yetkisiz işlem veri değiştirmemelidir.
