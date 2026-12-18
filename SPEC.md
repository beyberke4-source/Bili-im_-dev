# SPEC.md — Tek Kaynak Hakikat (Single Source of Truth)

**Proje Adı:** Tarımsal Kooperatif Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi  
**Hazırlayan:** Mehmet Berke Tokgöz (`2501022013`)  
**Proje Klasörü:** `2501022013-soguk-hava-depo/`  
**Tarih:** 18.12.2026 – 25.12.2026  
**Yöntem Referansı:** Prof. Dr. Oya H. Yüregir – *Yönetim Bilişim Sistemleri Analiz ve Tasarım* (Aşama 1–4 tam kapsam)  
**Hedef Teknoloji:** SQLite veritabanı, Mermaid & draw.io diyagramları, Google Stitch masaüstü web arayüzü tasarımı, A4 PDF Sistem Tasarım Dosyası

---

## 1. Kurgusal Kurum Profili ve Mevcut Durum

* **Kurum Adı:** Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi (Adana – Seyhan/Yüreğir)
* **Kayıtlı Ortak Sayısı:** 142 aktif üretici (çiftçi) ortağı
* **Tesis Personel Sayısı:** 14 kişi
  * 1 Kooperatif Yöneticisi (Tesis Müdürü)
  * 3 Depo ve Kalite Kontrol Sorumlusu
  * 2 Kantar ve Sevkiyat Operatörü
  * 4 Soğutma ve İstif Teknisyeni
  * 4 İdari, Muhasebe ve Destek Personeli
* **Fiziksel Kapasite:** 8 bağımsız soğuk hava odası (`ODA-01` .. `ODA-08`), toplam **2.400 ton (2.400.000 kg)** depolama kapasitesi. Odalar ürün grubuna göre **-2°C ile +12°C** arası sıcaklık ve **%80 – %95** bağıl nem rejimlerinde çalıştırılmaktadır (Narenciye, Nar, Yaş Sebze, Çekirdekli Meyve).
* **Günlük İşlem Hacmi:** Hasat sezonunda günde ortalama **35–55 ürün kabul partisi (80–140 ton)** ve **15–25 sevkiyat çıkışı**.
* **Mevcut İşleyiş:** Kapı kantarında elle doldurulan kağıt **Kantar ve Ürün Kabul Defteri**, soğuk odalarda palet karton etiketleri ve gün sonunda ofiste güncellenen bağımsız **Excel** stok tabloları.
* **Tespit Edilen Temel Sorunlar:**
  1. **Yüksek Ürün Firesi (%6,8/ay):** Kalite kontrol verilerinin standart kaydedilmemesi ve hasarlı/olgunlaşmış partilerin sağlıklı ürünlerle aynı odaya alınması.
  2. **Sıcaklık Uyumsuzluğu:** Ürün grubunun hedef sıcaklık aralığına uymayan odaya yerleştirilmesi veya oda sıcaklık sapmalarının geç fark edilmesi.
  3. **Kayıp ve İzlenemeyen Partiler:** Kağıt fiş kayıpları ve Excel'e geç/hatalı aktarım nedeniyle hangi üreticinin ürününün hangi odada ve kaç kg kaldığının anlık bilinememesi.
  4. **Geciken Sevkiyat ve Yanlış Çıkış Sırası:** İlk giren/son tüketimi yaklaşan partilerin (FEFO/FIFO) önceliklendirilememesi nedeniyle raf ömrü dolan ürünlerin depoda beklemesi.
  5. **Üretici Şeffaflık Eksikliği:** Çiftçilerin teslim ettikleri ürünün kalite sınıfını, net kg bilgisini ve kalan stok durumunu anlık görememesi.

---

## 2. Kullanıcı Rolleri (3 Rol)

| Rol Kodu | Rol Adı | Sorumluluk ve Sistem Yetkileri | Eriştiği Ekranlar |
| :--- | :--- | :--- | :--- |
| **R1** | **Üretici (Çiftçi)** | Kooperatif ortağıdır. Kendi teslim ettiği partilerin kabul durumunu, kalite kontrol sonucunu, bulunduğu odayı ve kalan net kg stokunu görüntüler. | `E-01`, `E-02`, `E-04` |
| **R2** | **Depo ve Kalite Sorumlusu** | Kantar/ürün kabulünü yapar, kalite muayenesi (sıcaklık, nem, brix, hasar) girer, uygun odaya parti atar, oda sıcaklık/kapasitesini izler ve sevkiyat fişi oluşturur. | `E-01`, `E-02`, `E-03`, `E-04`, `E-05` |
| **R3** | **Kooperatif Yöneticisi** | Oluşturulan sevkiyatları onaylar/reddeder, tüm odaların doluluk ve sıcaklık durumunu izler, doluluk/kalite/fire raporlarını inceler. | `E-01`, `E-02`, `E-04`, `E-05`, `E-06`, `R-01` |

---

## 3. İhtiyaç Listesi (İ-01 .. İ-10)

Tüm ihtiyaçlar Aşama 2.1'deki simüle görüşme, simüle anket ve belge inceleme bulgularına dayanmaktadır:

* **İ-01:** Üretici (çiftçi) kimlik, üyelik numarası ve iletişim bilgilerinin tekil ve merkezi olarak kayıt altına alınması *(Kaynak: Görüşme-1 S2, Anket S1)*.
* **İ-02:** Ürün kabulünde brüt/dara/net kg tartımının, otomatik parti kodunun ve üretici-ürün eşleşmesinin kağıtsız, anlık olarak kaydedilmesi *(Kaynak: Görüşme-1 S1/S3, Belge İnceleme, Anket S2)*.
* **İ-03:** Her kabul edilen parti için odaya alınmadan önce zorunlu kalite kontrol muayenesi (iç sıcaklık, nem, brix/olgunluk, hasar yüzdesi, kalite sınıfı ve kabul/şartlı/red kararı) girilmesi *(Kaynak: Görüşme-2 S1/S2, Anket S3)*.
* **İ-04:** Soğuk hava odalarının toplam kapasitesi, anlık dolu miktarı, hedef/anlık sıcaklığı ve nem oranının gerçek zamanlı takip edilerek uygun odaya parti yerleştirilmesi *(Kaynak: Görüşme-1 S4, Görüşme-2 S3, Anket S4)*.
* **İ-05:** Oda kapasitesinin aşılmasını (`dolu_kg + net_kg <= kapasite_kg`) ve ürün-oda sıcaklık uyumsuzluğunu engelleyen otomatik iş ve veritabanı kurallarının işletilmesi *(Kaynak: Görüşme-2 S3/S4, Anket S5)*.
* **İ-06:** Kalite muayenesinden `RED` alan partilerin soğuk odaya yerleştirilmesinin engellenmesi, `RED_FIRE` statüsüyle ayrıştırılması ve şartlı kabul (`SARTLI_KABUL`) partilerinin öncelikli sevke yönlendirilmesi *(Kaynak: Görüşme-2 S2/S4, Anket S6)*.
* **İ-07:** Birden fazla partinin tek bir sevkiyat emrinde (çoklu sevkiyat kalemi) birleştirilmesi, FEFO/FIFO önceliğine göre kalan stoktan düşülmesi ve yönetici onayı olmadan çıkış yapılmaması *(Kaynak: Görüşme-1 S5, Anket S7)*.
* **İ-08:** Üreticilerin kendi teslim ettikleri partilerin kalite sonucunu, yer aldığı soğuk odayı ve kalan kg stokunu şeffaf biçimde sorgulayabilmesi *(Kaynak: Görüşme-1 S6, Anket S8)*.
* **İ-09:** Kooperatif yöneticisinin oda doluluk oranları, ürün grubu bazlı kalite/red dağılımı ve aylık fire oranlarını özet ve istisna raporu olarak görüntüleyebilmesi *(Kaynak: Görüşme-2 S5, Anket S7/S8)*.
* **İ-10:** Parti kodundan başlayarak kabul, kalite, oda, sevkiyat ve alıcıya kadar uçtan uca izlenebilirliğin sağlanması ve geçersiz veri girişlerinin kısıtlarla önlenmesi *(Kaynak: Görüşme-1 S3, Görüşme-2 S5, Belge İnceleme)*.

---

## 4. Veritabanı Varlıkları (Tam 6 Tablo — 3NF Uyumlu) ve Veri Depoları (D1..D6)

Sistemde çoka-çok (`M:N`) ilişki bırakılmamıştır; `URUN_PARTI` ile `SEVKIYAT` arasındaki `M:N` ilişki `SEVKIYAT_KALEMI` ara tablosu ile çözülmüştür.

| Depo Kodu | Tablo (Varlık) Adı | Kısa Açıklama | Birincil Anahtar (PK) | Dış Anahtarlar (FK) |
| :--- | :--- | :--- | :--- | :--- |
| **D1** | `URETICI` | Kooperatife ürün teslim eden ortak çiftçiler | `uretici_id` | — |
| **D2** | `DEPO_ODASI` | Soğuk hava odaları, sıcaklık/nem ve kapasite durumu | `oda_id` | — |
| **D3** | `URUN_PARTI` | Kabul edilen ürün partileri, tartım ve kalan stok | `parti_id` | `uretici_id` -> `URETICI`, `oda_id` -> `DEPO_ODASI` (NULL olabilir; sadece kabul edilenler odaya atanır) |
| **D4** | `KALITE_KONTROL` | Partilere uygulanan kalite muayene ölçümleri ve kararı | `kontrol_id` | `parti_id` -> `URUN_PARTI` |
| **D5** | `SEVKIYAT` | Alıcı firmaya yapılan sevkiyat emirleri ve onay durumu | `sevkiyat_id` | — |
| **D6** | `SEVKIYAT_KALEMI` | Sevkiyat–Parti M:N ilişkisini çözen kalem detayları | `kalem_id` | `sevkiyat_id` -> `SEVKIYAT`, `parti_id` -> `URUN_PARTI` |

### Tablo ve Kolon Taslakları (Tüm Ajanlar İçin Bağlayıcı Adlar)

1. **`URETICI` (D1)**
   - `uretici_id` INTEGER PK AUTOINCREMENT
   - `uyelik_no` TEXT NOT NULL UNIQUE (örn. `KOOP-001`)
   - `ad_soyad` TEXT NOT NULL
   - `tc_vergi_no` TEXT NOT NULL UNIQUE (10 veya 11 hane)
   - `telefon` TEXT NOT NULL
   - `koy_mahalle` TEXT NOT NULL
   - `aktif_mi` INTEGER NOT NULL DEFAULT 1 CHECK (`aktif_mi` IN (0, 1))
   - `kayit_tarihi` TEXT NOT NULL

2. **`DEPO_ODASI` (D2)**
   - `oda_id` INTEGER PK AUTOINCREMENT
   - `oda_kodu` TEXT NOT NULL UNIQUE (örn. `ODA-01`)
   - `oda_adi` TEXT NOT NULL
   - `urun_grubu_uygun` TEXT NOT NULL (örn. `Narenciye`, `Nar`, `Yas Sebze`, `Cekirdekli Meyve`)
   - `hedef_sicaklik_c` REAL NOT NULL CHECK (`hedef_sicaklik_c` BETWEEN -5.0 AND 15.0)
   - `anlik_sicaklik_c` REAL NOT NULL CHECK (`anlik_sicaklik_c` BETWEEN -10.0 AND 25.0)
   - `hedef_nem_yuzde` REAL NOT NULL CHECK (`hedef_nem_yuzde` BETWEEN 70.0 AND 98.0)
   - `kapasite_kg` REAL NOT NULL CHECK (`kapasite_kg` > 0)
   - `dolu_kg` REAL NOT NULL DEFAULT 0 CHECK (`dolu_kg` >= 0 AND `dolu_kg` <= `kapasite_kg`)
   - `durum` TEXT NOT NULL DEFAULT `'AKTIF'` CHECK (`durum` IN ('AKTIF', 'BAKIMDA', 'DOLU'))

3. **`URUN_PARTI` (D3)**
   - `parti_id` INTEGER PK AUTOINCREMENT
   - `parti_kodu` TEXT NOT NULL UNIQUE (örn. `PRT-2026-0001`)
   - `uretici_id` INTEGER NOT NULL REFERENCES `URETICI(uretici_id)`
   - `oda_id` INTEGER NULL REFERENCES `DEPO_ODASI(oda_id)` *(Kalite `RED` veya henüz yerleştirilmemiş `BEKLEMEDE` partilerde NULL)*
   - `urun_adi` TEXT NOT NULL
   - `urun_grubu` TEXT NOT NULL CHECK (`urun_grubu` IN ('Narenciye', 'Nar', 'Yas Sebze', 'Cekirdekli Meyve'))
   - `kabul_tarihi` TEXT NOT NULL
   - `son_tuketim_tarihi` TEXT NOT NULL
   - `brut_kg` REAL NOT NULL CHECK (`brut_kg` > 0)
   - `dara_kg` REAL NOT NULL DEFAULT 0 CHECK (`dara_kg` >= 0 AND `dara_kg` < `brut_kg`)
   - `net_kg` REAL NOT NULL CHECK (`net_kg` > 0)
   - `kalan_kg` REAL NOT NULL CHECK (`kalan_kg` >= 0 AND `kalan_kg` <= `net_kg`)
   - `parti_durumu` TEXT NOT NULL DEFAULT `'BEKLEMEDE'` CHECK (`parti_durumu` IN ('BEKLEMEDE', 'DEPODA', 'KISMI_SEVK', 'TUKENDI', 'RED_FIRE'))

4. **`KALITE_KONTROL` (D4)**
   - `kontrol_id` INTEGER PK AUTOINCREMENT
   - `parti_id` INTEGER NOT NULL REFERENCES `URUN_PARTI(parti_id)`
   - `kontrol_tarihi` TEXT NOT NULL
   - `sorumlu_adi` TEXT NOT NULL
   - `ic_sicaklik_c` REAL NOT NULL CHECK (`ic_sicaklik_c` BETWEEN -5.0 AND 35.0)
   - `nem_yuzde` REAL NOT NULL CHECK (`nem_yuzde` BETWEEN 40.0 AND 100.0)
   - `brix_orani` REAL NOT NULL CHECK (`brix_orani` BETWEEN 1.0 AND 30.0)
   - `hasar_yuzde` REAL NOT NULL CHECK (`hasar_yuzde` BETWEEN 0.0 AND 100.0)
   - `kalite_sinifi` TEXT NOT NULL CHECK (`kalite_sinifi` IN ('A', 'B', 'C', 'RED'))
   - `sonuc` TEXT NOT NULL CHECK (`sonuc` IN ('KABUL', 'SARTLI_KABUL', 'RED'))
   - `aciklama` TEXT

5. **`SEVKIYAT` (D5)**
   - `sevkiyat_id` INTEGER PK AUTOINCREMENT
   - `sevkiyat_no` TEXT NOT NULL UNIQUE (örn. `SVK-2026-0001`)
   - `alici_firma` TEXT NOT NULL
   - `arac_plaka` TEXT NOT NULL
   - `hedef_sicaklik_c` REAL NOT NULL CHECK (`hedef_sicaklik_c` BETWEEN -5.0 AND 15.0)
   - `planlanan_tarih` TEXT NOT NULL
   - `cikis_tarihi` TEXT
   - `onay_durumu` TEXT NOT NULL DEFAULT `'TASLAK'` CHECK (`onay_durumu` IN ('TASLAK', 'ONAY_BEKLIYOR', 'ONAYLANDI', 'SEVK_EDILDI', 'IPTAL'))
   - `olusturan_sorumlu` TEXT NOT NULL
   - `onaylayan_yonetici` TEXT

6. **`SEVKIYAT_KALEMI` (D6)**
   - `kalem_id` INTEGER PK AUTOINCREMENT
   - `sevkiyat_id` INTEGER NOT NULL REFERENCES `SEVKIYAT(sevkiyat_id)`
   - `parti_id` INTEGER NOT NULL REFERENCES `URUN_PARTI(parti_id)`
   - `sevk_kg` REAL NOT NULL CHECK (`sevk_kg` > 0)
   - `birim_fiyat_tl` REAL NOT NULL CHECK (`birim_fiyat_tl` > 0)
   - `kalem_notu` TEXT
   - `UNIQUE (sevkiyat_id, parti_id)`

### Kritik İş Kuralları (Akış Çizelgesi, Karar Tablosu ve Testler İçin Bağlayıcı)
1. **Kalite Kabul Kuralı:** `hasar_yuzde > 15.0` veya `ic_sicaklik_c > 22.0` ise `sonuc = 'RED'`, `kalite_sinifi = 'RED'`, parti soğuk odaya atanmaz (`oda_id = NULL`, `parti_durumu = 'RED_FIRE'`).
2. **Şartlı Kabul Kuralı:** `5.0 < hasar_yuzde <= 15.0` ise `sonuc = 'SARTLI_KABUL'`, `kalite_sinifi = 'C'` (veya `'B'`), odaya yerleştirilebilir ancak öncelikli sevke işaretlenir.
3. **Oda Uygunluk ve Kapasite Kuralı:** Kabul/Şartlı Kabul alan partinin atanacağı odanın `durum = 'AKTIF'`, ürün grubunun oda ile uyumlu ve `dolu_kg + net_kg <= kapasite_kg` olması zorunludur.
4. **Sevkiyat Onay ve Stok Düşüm Kuralı:** Sevkiyat ancak `kalan_kg >= sevk_kg` koşulu sağlandığında ve `onay_durumu = 'ONAYLANDI'` olduktan sonra `'SEVK_EDILDI'` durumuna geçirilir; bu esnada `URUN_PARTI.kalan_kg` ve `DEPO_ODASI.dolu_kg` düşülür.

---

## 5. İş Fonksiyonları (İFAD) ve 1. Düzey VAD Dengesi

### Bağlam Diyagramı (0. Düzey VAD) Dış Varlıkları ve Akışları
* **Sistem:** `S0: Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi`
* **Dış Varlıklar:**
  * `E1: Üretici (Çiftçi)`
  * `E2: Depo ve Kalite Sorumlusu`
  * `E3: Kooperatif Yöneticisi`
* **S0 Giriş Akışları:**
  * `E1 -> S0`: `Ürün Teslim ve Üretici Bilgisi`, `Parti Durum Sorgusu`
  * `E2 -> S0`: `Kantar Tartım ve Kalite Ölçüm Verisi`, `Oda Atama ve Sıcaklık Güncelleme Verisi`, `Sevkiyat Talebi ve Kalem Bilgisi`
  * `E3 -> S0`: `Sevkiyat Onay / Red Kararı`, `Rapor Filtre ve Dönem Talebi`
* **S0 Çıkış Akışları:**
  * `S0 -> E1`: `Parti Kabul ve Kalite Sonuç Belgesi`, `Üretici Stok ve Oda Durum Bilgisi`
  * `S0 -> E2`: `Oda Kapasite ve Sıcaklık Uyarı Bildirimi`, `Sevkiyat Emri ve Çıkış İrsaliyesi`
  * `S0 -> E3`: `Onay Bekleyen Sevkiyat Özeti`, `Doluluk, Kalite ve Fire Analiz Raporu`

### 1. Düzey VAD Süreçleri (İFAD 1. Düzey ile Birebir Uyumlu 4 Süreç)
1. **`1.0 Ürün Kabul ve Kalite Kontrol`** *(İFAD 1.0)*
   * Giriş: `E1` (`Ürün Teslim ve Üretici Bilgisi`), `E2` (`Kantar Tartım ve Kalite Ölçüm Verisi`)
   * Depolar: `D1 URETICI`, `D3 URUN_PARTI`, `D4 KALITE_KONTROL`
   * Çıkış: `E1` (`Parti Kabul ve Kalite Sonuç Belgesi`)
2. **`2.0 Soğuk Oda Yerleştirme ve Stok İzleme`** *(İFAD 2.0)*
   * Giriş: `E2` (`Oda Atama ve Sıcaklık Güncelleme Verisi`), `E1` (`Parti Durum Sorgusu`)
   * Depolar: `D2 DEPO_ODASI`, `D3 URUN_PARTI`, `D4 KALITE_KONTROL`
   * Çıkış: `E1` (`Üretici Stok ve Oda Durum Bilgisi`), `E2` (`Oda Kapasite ve Sıcaklık Uyarı Bildirimi`)
3. **`3.0 Sevkiyat Planlama ve Çıkış`** *(İFAD 3.0)*
   * Giriş: `E2` (`Sevkiyat Talebi ve Kalem Bilgisi`), `E3` (`Sevkiyat Onay / Red Kararı`)
   * Depolar: `D2 DEPO_ODASI`, `D3 URUN_PARTI`, `D5 SEVKIYAT`, `D6 SEVKIYAT_KALEMI`
   * Çıkış: `E2` (`Sevkiyat Emri ve Çıkış İrsaliyesi`), `E3` (`Onay Bekleyen Sevkiyat Özeti`)
4. **`4.0 Doluluk, Kalite ve Fire Raporlama`** *(İFAD 4.0)*
   * Giriş: `E3` (`Rapor Filtre ve Dönem Talebi`)
   * Depolar (Okuma): `D1 URETICI`, `D2 DEPO_ODASI`, `D3 URUN_PARTI`, `D4 KALITE_KONTROL`, `D5 SEVKIYAT`, `D6 SEVKIYAT_KALEMI`
   * Çıkış: `E3` (`Doluluk, Kalite ve Fire Analiz Raporu`)

---

## 6. Ekran Kodları (E-01 .. E-06 ve R-01)

| Ekran Kodu | Ekran Adı | Ana Kullanıcı Rolü | Temel İşlev ve İlişkili Tablolar |
| :--- | :--- | :--- | :--- |
| **`E-01`** | Sistem Girişi ve Rol Seçimi | R1, R2, R3 | Kullanıcı kimlik doğrulama ve rol bazlı yönlendirme |
| **`E-02`** | Ana Panel (Gösterge Tablosu) | R1, R2, R3 | Toplam stok, oda doluluk özeti, sıcaklık uyarıları, bekleyen sevkiyatlar (`DEPO_ODASI`, `URUN_PARTI`, `SEVKIYAT`) |
| **`E-03`** | Ürün Kabul ve Kalite Kontrol | R2 | Üretici seçimi, kantar tartımı, kalite ölçümü ve kabul/red kararı (`URETICI`, `URUN_PARTI`, `KALITE_KONTROL`) |
| **`E-04`** | Oda Durumu ve Üretici Parti Takibi | R1, R2, R3 | 8 soğuk odanın sıcaklık/doluluk kartları, parti yerleştirme ve üreticinin kendi partilerini sorgulaması (`DEPO_ODASI`, `URUN_PARTI`, `KALITE_KONTROL`, `URETICI`) |
| **`E-05`** | Sevkiyat Oluşturma ve Onay | R2, R3 | Sevkiyat başlığı, FEFO öncelikli parti kalemi ekleme ve yönetici onayı (`SEVKIYAT`, `SEVKIYAT_KALEMI`, `URUN_PARTI`, `DEPO_ODASI`) |
| **`E-06`** | Doluluk, Kalite ve Fire Raporları | R3 | Tarih/ürün grubu/oda bazlı filtreleme ve özet KPI görünümleri (`D1`..`D6`) |
| **`R-01`** | Oda Doluluk, Kalite ve Fire Analiz Raporu | R3 | `E-06` içinden üretilen yazdırılabilir/PDF yönetici özet ve istisna raporu (pasta/çubuk grafikli) |

---

## 7. Klasör Yapısı ve Dosya Sahipliği

* `SPEC.md` — Tek kaynak hakikat (`@planner`)
* `README.md` — Proje özeti ve klasör rehberi (`@planner`)
* `docs/01-planlama.md` — Aşama 1 Planlama (`@planner`)
* `docs/02-simulasyon-ihtiyac.md` — Aşama 2.1 Simülasyon ve İhtiyaç Analizi (`@planner`)
* `docs/03-analiz-diyagramlar.md` — Aşama 2.2 Analiz Diyagramları, Karar Tablosu, Yapısal İngilizce (`@analyst`)
* `docs/04-veri-ve-veritabani.md` — Aşama 2.3/4 Veri Modeli, Veri Sözlüğü, Normalizasyon, Test ve Geçiş (`@db-engineer`)
* `docs/stitch-prompts.md` — Ekran Tanım Kartları ve Google Stitch istemleri (`@architect`)
* `docs/05-tasarim.md` — Aşama 3 Ekran Hiyerarşisi, Stitch Tasarımları, Rapor ve Çapraz Listeler (`@architect`)
* `docs/06-rapor-tamamlama.md` — Yönetici Özeti, Değerlendirme, Kaynakça, YZ Kullanım Beyanı (`@architect`)
* `diyagramlar/01-gantt.mmd` (`@planner`), `02..04, 06, 09` (`@analyst`), `05` (`@db-engineer`), `07, 08` (`@architect`) + render edilmiş PNG'ler (`@architect`)
* `drawio/belge-akis-diyagrami.drawio`, `drawio/rad-diyagrami.drawio` (`@analyst`)
* `veritabani/01-tablolar.sql`, `02-ornek-veri.sql`, `03-sorgular.sql`, `testler.sql`, `test-ciktilari.txt` (`@db-engineer`)
* `ekranlar/` — Google Stitch PNG ekran görüntüleri (`@coordinator` tarayıcı ile üretir, `@architect` rapora gömer)
* `rapor/sistem-tasarim-dosyasi.pdf` — Nihai PDF (`@architect`)
* `VERIFICATION.md` — Teslim öncesi 16 maddelik denetim raporu (`@verifier`)
