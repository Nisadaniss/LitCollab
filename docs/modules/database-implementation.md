# Firestore uygulama promptu

## Önce oku
- docs/core/00-index.md → genel okuma sırası
- docs/core/01-project-overview.md → ürün amacı ve sınırlar
- Uygulanacak modülün requirements.md ve prompt.md dosyaları → kapsam ve kabul ölçütleri
- docs/core/02-technical-architecture.md → Firebase ve istemci/sunucu sınırları
- docs/core/04-security-and-roles.md → erişim ve rol kuralları
- docs/core/03-database-design.md → koleksiyon ve alan modeli
- docs/core/07-development-rules.md → kodlama kuralları

## Görev
Firestore koleksiyonları ve veri erişimini modül sırasıyla uygula. Mevcut lib/repositories ve lib/services ayrımını koru. Alan türlerini, zorunlu alanları, sunucu zamanını ve kimlik ilişkilerini doğrula. Sorgular için gerekli bileşik indeksleri tanımla.

Security Rules ile oturum, sahiplik, üyelik ve rol koşullarını uygula. Kullanıcının kendi planını veya rolünü doğrudan yükseltmesine izin verme. Admin SDK kullanılan PDF uçlarında sunucuda ayrıca yetki doğrula. Güvenilir sunucu gerektiren işlemleri karar verilmeden istemciye taşıma.

## Doğrulama
Firestore Emulator ile izinli ve reddedilen okumaları/yazmaları, başkasının belgesine erişimi, rol yükseltmeyi ve eşzamanlı kapasite değişimini test et. İndeks gerektiren sorguları kaydet. Firebase yapılandırma sırlarını ve servis hesabını Git'e ekleme. Sonuçları docs/pdd-logs/development-history.md içine yaz.
