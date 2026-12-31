# Görev yönetimi - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Ortak çalışma → Görevler |
| Başarı | Atama veya durum değişiminden sonra listeyi güncelle |
| Hata | Yetki veya ağ hatasında eski durumu koru |
| Geri/iptal | Görev listesinden aynı çalışmaya dön |

## Kapsam ve iş kuralları
- TASKS-001 — Ortak çalışma ekranındaki Görevler düğmesi ilgili alanın görev listesine gider. Tümü, Bana atanan ve Atadıklarım filtreleri bulunur.
- TASKS-002 — Owner ve Admin başlık, açıklama, aktif üye ve son tarih girerek görev atar. Viewer görev alamaz.
- TASKS-003 — Atanan kişi Atandı durumunu kabul veya reddeder; kabul edilen görevi tamamlar. Reddedilen görev yönetici tarafından yeniden atanabilir. Her geçişi kim ve ne zaman bilgisiyle kaydet.
- TASKS-004 — Görev detayında geçmiş ve yorumlar bulunur. Atamada alıcıya, durum değişiminde atayana uygulama içi bildirim oluştur.

## İlgili ders konuları
2: işlem sürerken çift gönderimi engelle; 4: çalışma bağlamına geri dön; 5: ortak görev durumu; 7: onaylanmayan değişikliği tamamlandı gösterme.

## Kabul ölçütleri
## TEST-TASKS-001
- İlgili gereksinimler: TASKS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Atanmayan kişi durumu değiştiremez.
- Durum: Çalıştırılmadı

## TEST-TASKS-002
- İlgili gereksinimler: TASKS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Kabul edilen görev tamamlanabilir; geçmiş ve bildirim tutarlıdır.
- Durum: Çalıştırılmadı

## TEST-TASKS-003
- İlgili gereksinimler: TASKS modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarısız değişiklikte eski durum korunur.
- Durum: Çalıştırılmadı
