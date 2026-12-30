# PDD-002 - Veritabanı Tasarımı ve Uygulaması

## Referanslar
- docs/prompts/development-rules.md
- docs/04-database-design.md
- docs/06-authentication-authorization.md

## Amaç
LitCollab için Cloud Firestore veri modelini,
Repository katmanını ve gerekli sunucu işlemlerini kur.

## Koleksiyonlar
1. users
2. user_profiles
3. friend_requests
4. friendships
5. follows
6. workspaces
7. workspace_members
8. workspace_invitations
9. workspace_documents
10. document_versions
11. articles
12. workspace_articles
13. citations
14. comments
15. tasks
16. task_assignments
17. notifications
18. publications
19. saved_items
20. likes
21. subscriptions
22. ai_usage
23. paper_analyses
24. feedback

## Modelleme
Her koleksiyon için şunları tanımla.
- Belge kimliği
- Zorunlu ve isteğe bağlı alanlar
- Alan türleri
- İlişkiler
- Oluşturma ve güncelleme zamanları
- Erişim kuralları
- CRUD işlemleri
- Gerekli indeksler
- Silme davranışı

Firestore tarih alanlarında Timestamp kullan.
Sunucu tarafından oluşturulan zamanlarda server timestamp kullan.
Dart modellerinde UTC dönüşümlerini test et.

## Veri Bütünlüğü
- Bir çalışma alanında tek sahip bulunur.
- Aynı kullanıcı aynı alana iki kez üye olamaz.
- Aynı arkadaşlık ilişkisi tekrarlanamaz.
- Aynı makale çalışma alanına iki kez eklenemez.
- Bir belgedeki aynı makale aynı kaynak numarasını kullanır.
- Beğeni ve kaydetme kayıtları kullanıcı ve içerik
  kimliği üzerinden benzersiz olmalıdır.
- Birlikte değişmesi gereken kayıtları transaction
  veya uygun atomik işlemle güncelle.
- Rol, kota ve sahiplik değişikliklerini sunucuda doğrula.

## PDF
PDF içeriğini Firestore'a yazma.
Firebase Storage içinde sakla.
Firestore'da alan kimliği, dosya yolu ve metadata tut.
Yayınlara özel PDF dosya yolu veya indirme bağlantısı ekleme.

## Yerel Veri
Taslaklar, önbellek ve bekleyen işlemler ayrı tutulmalıdır.
Yerel kayıtlar kullanıcı kimliği ve şema sürümü taşımalıdır.
Yeni operasyon kayıtları gerekiyorsa veri modelinde
amaçlarını ve güvenlik kurallarını ayrıca belgele.

## Testler
- Geçersiz alanlar reddedilir.
- Yetkisiz okumalar ve yazmalar reddedilir.
- Tekrarlanan üyelik oluşturulmaz.
- Eşzamanlı kota işlemleri limiti aşamaz.
- Silinen kayda eski işlemle yeniden hayat verilmez.
- Başarısız transaction kısmi veri bırakmaz.

## Çıktı
Modelleri, Repository sınıflarını, gerekli indeksleri,
güvenlik kurallarını ve testleri oluştur.
Veri modeli dokümanını uygulamayla eşleştir.