# Firestore veri modeli

## Temel ilkeler
Kimlikler kararlı olmalı. Oluşturma ve güncelleme zamanlarını sunucu zamanıyla tut. Tablodaki bağlantı alanları Firestore'da belge kimliği veya doğrulanan referanstır. Koleksiyonlar arası bütünlük için atomik işlemler ve Rules kullan.

| Koleksiyon | Temel alanlar | İlişki ve kural |
|---|---|---|
| users | uid, email, platformRole, createdAt | Auth uid; rol istemciden değiştirilemez |
| user_profiles | uid, displayName, university, department, bio, photoUrl, visibility | users ile bire bir; sahibi düzenler |
| friend_requests | fromUid, toUid, status, createdAt, expiresAt | iki kullanıcı; 5 gün |
| friendships | uidA, uidB, createdAt | sıralı kullanıcı çifti benzersiz |
| follows | followerUid, followedUid, createdAt | yönlü çift benzersiz |
| workspaces | title, description, type, visibility, ownerUid, createdAt | sahip ve üyelikle ilişkili |
| workspace_members | workspaceId, uid, role, joinedAt | alan/kullanıcı çifti benzersiz |
| workspace_invitations | workspaceId, fromUid, toUid, status, createdAt | üyelik ve kapasite kontrolü |
| workspace_documents | workspaceId, title, content, updatedBy, updatedAt, revision | alana bağlı; sürüm kontrolü |
| document_versions | documentId, versionNo, content, authorUid, createdAt | Premium sürüm geçmişi |
| articles | source, externalId, title, authors, year, doi, url | arXiv kimliği benzersiz; özel PDF ayrı erişim |
| workspace_articles | workspaceId, articleId veya privatePdfRef, addedBy, sourceNo | aynı kaynak aynı alanda tek kayıt |
| citations | documentId, articleId veya privatePdfRef, sourceNo, text, page | aynı belge/kaynak aynı numara |
| comments | targetType, targetId, authorUid, anchorText, parentId, body, createdAt | hedefin erişim kurallarını izle |
| tasks | workspaceId, title, description, dueDate, createdBy, status | ortak çalışma alanına bağlı |
| task_assignments | taskId, assigneeUid, status, changedAt, changedBy | görev geçmişi |
| notifications | uid, type, targetId, read, createdAt | yalnızca alıcı okuyabilir |
| publications | workspaceId, title, description, visibility, authorUid, publishedAt | yayımlanan kopya; özel PDF yolu yok |
| saved_items | uid, itemType, itemId, savedAt | kullanıcı ve içerik benzersiz |
| likes | uid, publicationId, createdAt | kullanıcı ve yayın benzersiz |
| subscriptions | uid, plan, startedAt | plan yalnızca güvenilir işlemle değişir |
| ai_usage | uid, date, count, reservedCount | sunucu kota ve eşzamanlılık denetimi |
| paper_analyses | articleId veya pdfHash, workspaceId, summary, method, findings, model, createdAt | özel PDF analizi alanla sınırlı |
| feedback | uid, topic, message, createdAt | kullanıcı kendi geri bildirimini oluşturur |

## Uygulama notları
- PDF dosyası özel disktedir; Firestore yalnızca güvenli dosya kimliği, hash, boyut, sayfa, alan ve yükleyen metadata tutar. PDF erişim yollarını yayın kopyasına koyma.
- PDF kota ve işlem kimliği kayıtları ile cihaz tokenları için gerekli ek operasyon verisini ayrı ve erişim kısıtlı olarak modelle. Koleksiyon eklemeyi ilgili modülün veri modeliyle belgele.
- Liste sorguları için gerekli indeksleri tanımla. Tekrarlanan ilişkiler için deterministik belge kimliği veya transaction kullan.
- İstemci rol, plan, kota ve sahiplik alanlarını doğrudan değiştiremez. İlişkili silme ve sahiplik devri güvenilir işlem gerektirir.
