# Tarımsal Kooperatif Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi

## Sistemin Kısa Tanımı
Bu proje, **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** için Prof. Dr. Oya H. Yüregir'in *Yönetim Bilişim Sistemleri Analiz ve Tasarım* kitabındaki sistem geliştirme yaşam döngüsü (Aşama 1–4) doğrultusunda tasarlanmış bir **Ürün Kabul, Kalite Kontrol, Soğuk Oda Stok İzleme ve Sevkiyat Yönetim Sistemi** projesidir.

Sistem; kağıt kantar defterleri ve birbirinden kopuk Excel tabloları yerine **SQLite** tabanlı 3NF uyumlu ilişkisel veritabanı (6 tablo), kural tabanlı kalite/kapasite denetimleri, 3 kullanıcı rolü (**Üretici**, **Depo ve Kalite Sorumlusu**, **Kooperatif Yöneticisi**) ve rol bazlı web ekranları (`E-01`–`E-06`, `R-01`) ile uçtan uca izlenebilirlik sağlamayı hedefler.

---

## Künye ve Teslim Bilgileri

| Bilgi Alanı | Değer |
| :--- | :--- |
| **Ders / Konu** | Yönetim Bilişim Sistemleri Analiz ve Tasarım – Bireysel Dönem Projesi |
| **Hazırlayan** | `Mehmet Berke Tokgöz` |
| **Öğrenci No** | `2501022013` |
| **Teslim Tarihi** | `25.12.2026` |
| **Çalışma Dönemi** | `18.12.2026 – 25.12.2026` |
| **Kullanılan Araçlar** | SQLite, Mermaid, draw.io, Google Stitch, Markdown / HTML-PDF |

---

## Klasör Yapısı

```text
2501022013-soguk-hava-depo/
├── SPEC.md                          # Projenin Tek Kaynak Hakikat (SSOT) spesifikasyonu
├── README.md                        # Proje özeti, künye ve klasör rehberi
├── VERIFICATION.md                  # 16 maddelik teslim öncesi doğrulama raporu
├── docs/
│   ├── 01-planlama.md               # Aşama 1: Kurum tanımı, sistem teklifi, SWOT, KBF, ağırlıklı sıralama, takvim, başabaş
│   ├── 02-simulasyon-ihtiyac.md     # Aşama 2.1: Simüle görüşmeler, anket, belge inceleme ve İhtiyaç Listesi (İ-01..İ-10)
│   ├── 03-analiz-diyagramlar.md     # Aşama 2.2: İFAD, Bağlam/Düzey-1 VAD, Akış Çizelgesi, Karar Tablosu, Yapısal İngilizce
│   ├── 04-veri-ve-veritabani.md     # Aşama 2.3 & 4: VİD, Veri Sözlüğü, 1NF->3NF, Test Spesifikasyonu, Geçiş Stratejisi
│   ├── 05-tasarim.md                # Aşama 3: Ekran hiyerarşisi, Stitch ekranları, Rapor tasarımı, Çapraz listeler
│   ├── 06-rapor-tamamlama.md        # Yönetici özeti, Değerlendirme, Kaynakça, Yapay Zekâ Kullanım Beyanı
│   └── stitch-prompts.md            # E-01..E-06 ve R-01 Ekran Tanım Kartları ve Google Stitch istemleri
├── diyagramlar/
│   ├── 01-gantt.mmd                 # Proje takvimi Gantt diyagramı (18.12.2026 - 25.12.2026)
│   ├── 02-ifad.mmd                  # İş Fonksiyonları Ayrıştırma Diyagramı (İFAD)
│   ├── 03-vad-baglam.mmd            # 0. Düzey Bağlam VAD
│   ├── 04-vad-duzey1.mmd            # 1. Düzey VAD
│   ├── 05-er-diyagrami.mmd          # Varlık-İlişki Diyagramı (VİD)
│   ├── 06-akis-cizelgesi.mmd        # Ürün Kabul, Kalite Kontrol ve Odaya Yerleştirme Akış Çizelgesi
│   ├── 07-ekran-hiyerarsisi.mmd     # Ekran Hiyerarşisi (E-01..E-06, R-01)
│   ├── 08-karar-agaci.mmd           # Karar Ağacı (Yönetici/Sevkiyat Karar Analizi)
│   ├── 09-uml-sinif.mmd             # UML Sınıf Diyagramı
│   └── *.png                        # Diyagramların render edilmiş görselleri
├── drawio/
│   ├── belge-akis-diyagrami.drawio  # Belge Akış Diyagramı (draw.io XML)
│   └── rad-diyagrami.drawio         # Rol Aktivite Diyagramı - RAD (draw.io XML)
├── ekranlar/                        # Google Stitch ile üretilen ekran tasarımları (.png)
├── veritabani/
│   ├── 01-tablolar.sql              # SQLite DDL betikleri (6 tablo, PK/FK/CHECK/UNIQUE)
│   ├── 02-ornek-veri.sql            # Gerçekçi kooperatif örnek verileri (her tabloda >= 5 kayıt)
│   ├── 03-sorgular.sql              # JOIN, GROUP BY/HAVING ve R-01 rapor sorguları
│   ├── testler.sql                  # T-01..T-06 doğrulama ve kısıt ihlali test senaryoları
│   ├── calistir_ve_dogrula.py       # Sıfır veritabanı üzerinde otomatik SQLite doğrulama betiği
│   └── test-ciktilari.txt           # Gerçek SQLite çalıştırma ve test sonuç çıktıları
└── rapor/
    └── sistem-tasarim-dosyasi.pdf   # A4 boyutunda nihai Sistem Tasarım Dosyası
```
