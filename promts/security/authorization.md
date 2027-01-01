# Güvenlik ve roller

| İşlem | Owner | Admin | Member | Viewer |
|---|---|---|---|---|
| Belge ve kaynak okuma | Evet | Evet | Evet | Evet |
| Belge düzenleme, kaynak ekleme | Evet | Evet | Evet | Hayır |
| Yorum ve AI sohbeti | Evet | Evet | Evet | Evet |
| Kendine atanan görevi yürütme | Evet | Evet | Evet | Hayır |
| Görev atama, davet | Evet | Evet | Hayır | Hayır |
| Üye çıkarma | Evet | Member/Viewer | Hayır | Hayır |
| Rol değiştirme, sahiplik devri | Evet | Hayır | Hayır | Hayır |
| Yayınlama, sürüm geri yükleme | Evet | Evet | Hayır | Hayır |
| Alan silme | Evet | Hayır | Hayır | Hayır |

Viewer belgeye AI yanıtı ekleyemez. Sürüm geçmişi Premium planında görüntülenir. Sistem yöneticisi platform rolüdür ve mobil çalışma rolünden ayrıdır.

## Denetim
- Firestore Rules her okuma ve yazmada oturum, sahiplik, üyelik ve alan değişikliklerini denetler. Private içerik yalnızca sahibine, Workspace Private üyeye, Public yayın giriş yapmış kullanıcılara açıktır.
- PDF API her istekte Firebase token imzasını, hedef projeyi ve süreyi doğrular. Firestore Admin SDK kuralları atladığından üyelik ve plan ayrıca sunucuda denetlenir.
- Free alan kapasitesi sahip dahil 3, Premium varsayılanı 10 kişidir. Bekleyen davetleri dahil et; kabulde tekrar kontrol et.
- Free PDF 4 farklı dosya, Premium uygulama düzeyinde adet sınırı olmadan çalışır. Sınır aynı anda aktif dosyalar içindir; silme yer açar.
- AI yanıtı gerçek Gemini servisi üzerinden alınır. 5/50 günlük başarılı işlem kotası ve bağlam erişimi güvenilir servis tarafından doğrulanır. Ayrı yerel Node.js servisi Firebase tokenı ve bağlam yetkisini denetler. Sahte AI yanıtı gösterilmez.
- Firebase e-posta adresi doğrulanmadığı için yetkiyi e-posta adresine değil uid'ye bağla.
- Premium demo geçişinde istemciye plan alanını doğrudan değiştirme izni verme. Güvenilir plan güncelleme yetkisi ayrıca kararlaştırılana kadar demo sonucu canlı Firestore planını yükseltmez.
