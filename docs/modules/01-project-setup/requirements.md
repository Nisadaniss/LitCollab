# Proje kurulumu - Gereksinimler

## Ekran akışı
| Durum | Davranış |
|---|---|
| Giriş | Uygulama açılışı |
| Başarı | Oturuma göre giriş veya ana sayfa |
| Hata | Eksik yapılandırmayı göster |
| Geri/iptal | Kök sekmeye dön |

## Kapsam ve iş kuralları
- PROJECT_SETUP-001 — Mevcut Flutter projesini ve Android yapılandırmasını incele. lib/core, models, providers, repositories, screens, services ve widgets dizinlerini koru.
- PROJECT_SETUP-002 — Temel gezinmede oturum yokken giriş, oturum varken ana sayfa açılır. Alt menü Ana Sayfa, Bildirimler, Keşfet, Çalışmalar, AI ve Profil sekmelerinden oluşur.
- PROJECT_SETUP-003 — Firebase Auth ve Firestore yapılandırmasını tek yerde başlat. Gizli servis hesabı anahtarını Flutter'a veya Git'e koyma. PDF sunucusu adresini ortam yapılandırmasından al.
- PROJECT_SETUP-004 — Bordo-antrasit açık/koyu tema ve L simgesini hazırla. Yapılandırma eksikse açıklayıcı ekran göster; sahte bağlantı kurma.

## İlgili ders konuları
1: Ekran boyutu ve metin ölçeği; 2: yükleme/boş/hata bileşenleri; 4: oturum yönlendirmesi; 5: Repository ve ChangeNotifier ayrımı; 8: yaşam döngüsü temizliği.

## Kabul ölçütleri
## TEST-PROJECT_SETUP-001
- İlgili gereksinimler: PROJECT_SETUP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Oturum yokken giriş açılır; oturum varsa ana sayfa açılır.
- Durum: Çalıştırılmadı

## TEST-PROJECT_SETUP-002
- İlgili gereksinimler: PROJECT_SETUP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Eksik yapılandırmada hata görünür ve uygulama çökmez.
- Durum: Çalıştırılmadı

## TEST-PROJECT_SETUP-003
- İlgili gereksinimler: PROJECT_SETUP modülündeki ilgili akış
- Senaryo ve beklenen sonuç: Tema yeniden açılışta korunur; küçük ekranda taşma oluşmaz.
- Durum: Çalıştırılmadı
