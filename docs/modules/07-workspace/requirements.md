# Çalışma alanı - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Alt menü → Çalışmalar |
| Başarı | Yeni çalışma oluşturunca editörü aç |
| Hata | Formu koru, hata göster |
| Geri/iptal | Editörden çalışma listesine dön |

## Kapsam ve iş kuralları
- WORKSPACE-001 — Çalışmalarım ekranında Tümü, Bireysel ve Ortak filtreleri, Yeni çalışma düğmesi ve çalışma kartları bulunur.
- WORKSPACE-002 — Yeni çalışma formunda başlık en fazla 120, isteğe bağlı açıklama en fazla 500 karakterdir. Varsayılan Private seçilir; bireysel alanda Workspace Private sunulmaz.
- WORKSPACE-003 — Oluşturma başarılı olunca ilgili çalışma açılır. Alan ve sahip üyeliği tutarlı oluşturulur.
- WORKSPACE-004 — Ortak alanda Üyeler, Görevler ve AI asistanı erişimi bulunur. AI aynı ekranda açılır. Bireysel alanda üyelik ve görev yönetimi gösterilmez.
- WORKSPACE-005 — Kaynaklar kaynakçanın üzerinde bulunur. Yayın yalnızca izinli yönetici işlemiyle oluşturulur. Silmeden önce onay al, sahiplik devrini kontrol et.

## İlgili ders konuları
4: liste-detay-form ve geri dönüş; 5: ortak veri kaynağı; 2: form doğrulama; 7: sunucu onayı ve sürüm kontrolü.

## Kabul ölçütleri
## TEST-WORKSPACE-001
- İlgili gereksinimler: WORKSPACE modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Bireysel formda Workspace Private seçilemez.
- Durum: Çalıştırılmadı

## TEST-WORKSPACE-002
- İlgili gereksinimler: WORKSPACE modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Başarılı oluşturma ilgili editörü açar; başarısızlık formu korur.
- Durum: Çalıştırılmadı

## TEST-WORKSPACE-003
- İlgili gereksinimler: WORKSPACE modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Ortak alan AI paneli aynı çalışma bağlamında kalır.
- Durum: Çalıştırılmadı
