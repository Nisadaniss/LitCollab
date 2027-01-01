# Firestore uygulama promptu

## Önce oku
- promts/index.md → genel okuma sırası
- promts/rules/project-overview.md → ürün amacı ve sınırlar
- Uygulanacak modülün base.md ve authz.md dosyaları → kapsam ve kabul ölçütleri
- promts/rules/technical-architecture.md → Firebase ve istemci/sunucu sınırları
- promts/security/authorization.md → erişim ve rol kuralları
- promts/rules/database-design.md → koleksiyon ve alan modeli
- promts/rules/development-rules.md → kodlama kuralları

## Görev
Firestore koleksiyonları ve veri erişimini modül sırasıyla uygula. Mevcut lib/repositories ve lib/services ayrımını koru. Alan türlerini, zorunlu alanları, sunucu zamanını ve kimlik ilişkilerini doğrula. Sorgular için gerekli bileşik indeksleri tanımla.

Security Rules ile oturum, sahiplik, üyelik ve rol koşullarını uygula. Kullanıcının kendi planını veya rolünü doğrudan yükseltmesine izin verme. Admin SDK kullanılan PDF uçlarında sunucuda ayrıca yetki doğrula. Güvenilir sunucu gerektiren işlemleri karar verilmeden istemciye taşıma.

## Doğrulama
Firestore Emulator ile izinli ve reddedilen okumaları/yazmaları, başkasının belgesine erişimi, rol yükseltmeyi ve eşzamanlı kapasite değişimini test et. İndeks gerektiren sorguları kaydet. Firebase yapılandırma sırlarını ve servis hesabını Git'e ekleme. Sonuçları promts/pdd-logs/development-history.md içine yaz.
