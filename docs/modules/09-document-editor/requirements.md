# Belge editörü - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Bireysel veya ortak çalışma |
| Başarı | Kaydet sonrası editörde kal, PDF indir |
| Hata | Taslağı koru, çakışmayı bildir |
| Geri/iptal | Kaydedilmemiş değişiklikte çıkış onayı iste |

## Kapsam ve iş kuralları
- DOCUMENT_EDITOR-001 — Çalışma belgesinde başlık, gövde, kalın, italik, altı çizili, başlık ve liste biçimlendirmesi sun. Viewer salt okunur görür.
- DOCUMENT_EDITOR-002 — Kaydet sunucuya gönderir; başarıda aynı ekranda kalır. Hata ve zaman aşımında yerel taslağı koru. Kaydedilmemiş değişikliklerle geri çıkarken kaydet, vazgeç veya kal seçenekleri sun.
- DOCUMENT_EDITOR-003 — Taslağı kullanıcı ve belge kimliğiyle SQLite'ta sakla; başlangıç sürümünü tut. Yazma sırasında geciktirerek, arka plana geçerken hemen kaydet.
- DOCUMENT_EDITOR-004 — Başka cihazda sürüm değişmişse uyar ve taslağı koru; sessizce üzerine yazma. Çakışma çözümünün ayrıntısı karar kaydında onaylanmalıdır.
- DOCUMENT_EDITOR-005 — İndir işlemi belgeyi ve altında Kaynakça başlığını taşıyan kaynak listesini tek PDF yapar. Türkçe karakterleri koru.
- DOCUMENT_EDITOR-006 — Premium sürüm geçmişinde önizleme ve yetkili geri yükleme bulunur. Geri yükleme eski kaydı silmeden yeni sürüm oluşturur.

## İlgili ders konuları
6: SQLite, sürüm ve bozuk veri yönetimi; 7: çevrimdışı taslak ve çakışma; 8: AppLifecycleListener, controller, timer ve abonelik temizliği.

## Kabul ölçütleri
## TEST-DOCUMENT_EDITOR-001
- İlgili gereksinimler: DOCUMENT_EDITOR modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Arka plana geçip yeniden açınca doğru kullanıcı taslağı geri gelir.
- Durum: Çalıştırılmadı

## TEST-DOCUMENT_EDITOR-002
- İlgili gereksinimler: DOCUMENT_EDITOR modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Eski sürüme dayalı kayıt güncel belgeyi sessizce ezmez.
- Durum: Çalıştırılmadı

## TEST-DOCUMENT_EDITOR-003
- İlgili gereksinimler: DOCUMENT_EDITOR modülündeki ilgili akış
- Senaryo ve beklenen sonuç: İndirilen PDF belgeyi ve Kaynakça bölümünü içerir.
- Durum: Çalıştırılmadı

## TEST-DOCUMENT_EDITOR-004
- İlgili gereksinimler: DOCUMENT_EDITOR modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarısız sunucu kaydında taslak silinmez.
- Durum: Çalıştırılmadı
