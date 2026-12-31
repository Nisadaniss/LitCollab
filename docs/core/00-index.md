# LitCollab - PDD dizini

## Okuma sırası
1. `docs/core/00-index.md` dosyasını aç; ilgili modülü ve dosyalarını bul.
2. `docs/core/01-project-overview.md` dosyasını oku. Bu adım proje bağlamını verir.
3. İlgili modülün `requirements.md` dosyasını oku; tek dosyalı modülde ilgili gereksinimler başlığını kullan.
4. Aynı modülün `prompt.md` dosyasını oku; tek dosyalı modülde AI geliştirme promptu başlığını kullan.
5. Promptta adı geçen ortak core dosyalarının ilgili bölümlerini oku. Mimari ve güvenlik dosyaları, UI/ders/kurallar dosyaları, gerekliyse veri modeli dosyası bu sırayla gelir.
6. Modülün test senaryolarını, kodlamaya başlamadan önce oku. Büyük modülde `test-cases.md`, tek dosyalıda Test senaryoları başlığını kullan.
7. Tek modülü uygula, ilgili testleri çalıştır ve gerçek sonucu `docs/pdd-logs/development-history.md` içine kaydet. Karar gerekiyorsa `docs/pdd-logs/decision-log.md` dosyasına bak.

## Ortak dosyalar
- docs/core/01-project-overview.md — Proje amacı, kapsamı ve başarı ölçütleri.
- docs/core/02-technical-architecture.md — Flutter, Firebase, PDF sunucusu ve servis sınırları.
- docs/core/03-database-design.md — Firestore koleksiyonları, alanlar ve ilişkiler.
- docs/core/04-security-and-roles.md — Roller, ekran yetkileri ve sunucu/Rules denetimi.
- docs/core/05-ui-ux-guidelines.md — Ekran yerleşimleri, tema renkleri, bileşenler ve gezinme.
- docs/core/06-mobile-development-principles.md — Derste işlenen 1–8. haftaların uygulama ilkeleri.
- docs/core/07-development-rules.md — Kod düzeni, kapsam ve geliştirme kuralları.
- Modül tablosundaki ortak referanslar, bu dosyalardaki tam yolları gösterir. Modül promptu yalnızca ilgili bölümleri seçer.
- PDD logları normal görevde topluca okunmaz. Karar veya geçmiş çıktı gerektiğinde ilgili kaydı aç.
- Yeni modülde ilgili dosya yollarını, gereksinim kimliklerini, testleri ve ders haftalarını belirt. Dizin tablosunu güncelle.

## Modül tablosu
| Modül | Biçim | Ortak referanslar | Durum |
|---|---|---|---|
| 01-project-setup | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 02-authentication | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 03-profile | 03-profile.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 04-home | 04-home.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 05-discover | 05-discover.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 06-article-reader | 06-article-reader.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 07-workspace | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 08-members-roles | 08-members-roles.md (üye ve rol yönetimi) | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 09-document-editor | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 10-pdf-management | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 11-citations | 11-citations.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 12-tasks | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 13-ai-assistant | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 14-paper-analysis | 14-paper-analysis.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 15-comparison | 15-comparison.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 16-publication | 16-publication.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 17-friendship | 17-friendship.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 18-notifications | 18-notifications.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 19-saved-items | 19-saved-items.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 20-premium | 20-premium.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 21-offline-sync | requirements.md, prompt.md, test-cases.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 22-settings | 22-settings.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |
| 23-help | 23-help.md | İlgili yollar yukarıda | Dokümante edildi; kod doğrulanmadı |

## Ortak teknik görevler
- modules/database-implementation.md — Firestore kurulumu, Rules ve indeksler.
- modules/integration-testing.md — Modüller arası doğrulama ve sunum testleri.
