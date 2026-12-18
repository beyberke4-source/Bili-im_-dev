# 4. Veri Modelleme, Veritabanı Tasarımı, Test ve Uygulamaya Geçiş

Bu bölüm, **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** için geliştirilen sistemin Varlık–İlişki Diyagramını (VİD), Kitap Şekil 6.7 formatındaki Veri Sözlüğünü, 1NF–2NF–3NF normalizasyon adımlarını, SQLite fiziksel tasarım ve gerçek sorgu çıktılarını, Çizelge 8.3 Test Spesifikasyonunu, uygulamaya geçiş stratejisini (Şekil 8.2) ve kullanıcı kılavuzu ile değişim yönetimi önlemlerini içermektedir.

---

## 4.1 Varlık–İlişki Diyagramı (VİD)

**Kaynak Dosya:** `diyagramlar/05-er-diyagrami.mmd` (`diyagramlar/05-er-diyagrami.png`)

Varlık–İlişki Diyagramı (VİD), sistemdeki altı temel veri deposunu (`URETICI`, `DEPO_ODASI`, `URUN_PARTI`, `KALITE_KONTROL`, `SEVKIYAT`, `SEVKIYAT_KALEMI`), birincil/dış anahtar ilişkilerini ve crow's foot kardinalitelerini göstermektedir. Çoklu parti içeren sevkiyat emirlerinden doğan çoka-çok (`M:N`) `URUN_PARTI–SEVKIYAT` ilişkisi `SEVKIYAT_KALEMI` ara tablosu ile çözülmüş olup model `İ-01, İ-02, İ-03, İ-04, İ-06, İ-07, İ-08, İ-10` numaralı ihtiyaçları doğrudan karşılamaktadır.

**Chen Notasyonu ile Eşleme:** Mermaid `erDiagram` gösterimindeki her tablo kutusu Chen notasyonundaki dikdörtgen **varlık kümesine**; bağlantı çizgileri üzerindeki fiiller (*teslim eder, depolar, kalite muayenesi, kalem içerir, sevke konu olur*) eşkenar dörtgen **ilişki kümelerine**; varlık içindeki sütunlar oval **niteliklere**; `PK` işaretleri altı çizili **anahtar niteliklere** ve `||--o{` / `|o--o{` simgeleri ise `1:N` ve `0..1:N` **kardinalite oranlarına** karşılık gelmektedir.

---

## 4.2 Veri Sözlüğü (Kitap Şekil 6.7 Formatı)

Aşağıdaki veri sözlüğü, tüm analiz diyagramları (`D1..D6`), SQLite tabloları (`veritabani/01-tablolar.sql`), Google Stitch ekran tanımları (`E-01..E-06`, `R-01`) ve çapraz listeler için bağlayıcı alan adlarını, veri tiplerini, hacim istatistiklerini ve geçerlilik kurallarını tanımlar.

### Varlık 1: `URETICI` (`D1`)
* **Tanım:** Kooperatife ürün teslim eden ortak çiftçilerin kimlik, üyelik ve iletişim bilgileri (`İ-01`, `İ-08`).
* **Hacim ve Hareket İstatistikleri (Şekil 6.7):** Min Kayıt: `50` | Max Kayıt: `500` | Aylık Ekleme: `3–8` | Aylık İptal (Pasife Alma): `0–1` | Aylık Değişiklik: `5–10`

| Alan Adı | Alan Tipi | Uzunluk | Ondalık | Zorunlu (E/H) | PK / FK | Geçerlilik Kuralı / CHECK / UNIQUE | Varsayılan Değer | Açıklama |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `uretici_id` | INTEGER | — | 0 | E | PK | `PRIMARY KEY AUTOINCREMENT` | Otomatik | Tekil üretici kimlik numarası |
| `uyelik_no` | TEXT | 16 | — | E | — | `NOT NULL UNIQUE` | — | Kooperatif ortak numarası (örn. `KOOP-001`) |
| `ad_soyad` | TEXT | 80 | — | E | — | `CHECK (length(trim(ad_soyad)) >= 3)` | — | Üretici adı ve soyadı |
| `tc_vergi_no` | TEXT | 11 | — | E | — | `UNIQUE CHECK (length(tc_vergi_no) IN (10, 11) AND tc_vergi_no NOT GLOB '*[^0-9]*')` | — | 11 haneli TCKN veya 10 haneli VKN |
| `telefon` | TEXT | 20 | — | E | — | `CHECK (length(trim(telefon)) >= 10)` | — | İletişim telefon numarası |
| `koy_mahalle` | TEXT | 60 | — | E | — | `CHECK (length(trim(koy_mahalle)) >= 2)` | — | Bağlı olduğu köy veya mahalle |
| `aktif_mi` | INTEGER | 1 | 0 | E | — | `CHECK (aktif_mi IN (0, 1))` | `1` | `1`: Aktif ortak, `0`: Pasif ortak |
| `kayit_tarihi` | TEXT | 10 | — | E | — | `CHECK (length(kayit_tarihi) >= 10)` | — | Üyelik kayıt tarihi (`YYYY-AA-GG`) |

### Varlık 2: `DEPO_ODASI` (`D2`)
* **Tanım:** Tesis bünyesindeki 8 bağımsız soğuk hava odasının sıcaklık, nem, kapasite ve anlık doluluk bilgileri (`İ-04`, `İ-05`, `İ-09`).
* **Hacim ve Hareket İstatistikleri (Şekil 6.7):** Min Kayıt: `8` | Max Kayıt: `24` | Aylık Ekleme: `0–1` | Aylık İptal: `0` | Aylık Değişiklik: `1.200+` (giriş/çıkış ve sıcaklık güncellemeleri)

| Alan Adı | Alan Tipi | Uzunluk | Ondalık | Zorunlu (E/H) | PK / FK | Geçerlilik Kuralı / CHECK / UNIQUE | Varsayılan Değer | Açıklama |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `oda_id` | INTEGER | — | 0 | E | PK | `PRIMARY KEY AUTOINCREMENT` | Otomatik | Tekil soğuk oda kimlik no |
| `oda_kodu` | TEXT | 10 | — | E | — | `NOT NULL UNIQUE` | — | Kısa oda kodu (örn. `ODA-01`) |
| `oda_adi` | TEXT | 60 | — | E | — | `NOT NULL` | — | Odanın tanımlayıcı adı |
| `urun_grubu_uygun` | TEXT | 20 | — | E | — | `CHECK (urun_grubu_uygun IN ('Narenciye', 'Nar', 'Yas Sebze', 'Cekirdekli Meyve'))` | — | Odaya kabul edilebilecek ürün grubu |
| `hedef_sicaklik_c` | REAL | 5 | 1 | E | — | `CHECK (hedef_sicaklik_c BETWEEN -5.0 AND 15.0)` | — | Hedeflenen depolama sıcaklığı (°C) |
| `anlik_sicaklik_c` | REAL | 5 | 1 | E | — | `CHECK (anlik_sicaklik_c BETWEEN -10.0 AND 25.0)` | — | Sensörden okunan güncel oda sıcaklığı (°C) |
| `hedef_nem_yuzde` | REAL | 4 | 1 | E | — | `CHECK (hedef_nem_yuzde BETWEEN 70.0 AND 98.0)` | — | Hedeflenen bağıl nem oranı (%) |
| `kapasite_kg` | REAL | 10 | 2 | E | — | `CHECK (kapasite_kg > 0)` | — | Maksimum depolama kapasitesi (kg) |
| `dolu_kg` | REAL | 10 | 2 | E | — | `CHECK (dolu_kg >= 0 AND dolu_kg <= kapasite_kg)` | `0` | Odadaki güncel stok ağırlığı (kg) |
| `durum` | TEXT | 10 | — | E | — | `CHECK (durum IN ('AKTIF', 'BAKIMDA', 'DOLU'))` | `'AKTIF'` | Odanın operasyonel durumu |

### Varlık 3: `URUN_PARTI` (`D3`)
* **Tanım:** Kantar kabulü yapılan ürün partilerinin tartım verileri, son tüketim tarihi, oda ataması ve kalan stok durumu (`İ-02`, `İ-04`, `İ-05`, `İ-06`, `İ-08`, `İ-10`).
* **Hacim ve Hareket İstatistikleri (Şekil 6.7):** Min Kayıt: `50` | Max Kayıt: `25.000` | Aylık Ekleme: `900–1.500` | Aylık İptal: `0–10` | Aylık Değişiklik: `1.800–3.000` (oda atama ve sevkiyat stok düşümleri)

| Alan Adı | Alan Tipi | Uzunluk | Ondalık | Zorunlu (E/H) | PK / FK | Geçerlilik Kuralı / CHECK / UNIQUE | Varsayılan Değer | Açıklama |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `parti_id` | INTEGER | — | 0 | E | PK | `PRIMARY KEY AUTOINCREMENT` | Otomatik | Tekil parti kimlik numarası |
| `parti_kodu` | TEXT | 20 | — | E | — | `NOT NULL UNIQUE` | — | İzlenebilir parti kodu (örn. `PRT-2026-0001`) |
| `uretici_id` | INTEGER | — | 0 | E | FK | `REFERENCES URETICI(uretici_id) ON DELETE RESTRICT` | — | Ürünü teslim eden üretici |
| `oda_id` | INTEGER | — | 0 | H | FK | `REFERENCES DEPO_ODASI(oda_id) ON DELETE RESTRICT`; `RED_FIRE`/`BEKLEMEDE` iken `NULL` | `NULL` | Partinin yerleştirildiği soğuk oda |
| `urun_adi` | TEXT | 60 | — | E | — | `NOT NULL` | — | Ürün çeşidi (örn. `Washington Portakal`) |
| `urun_grubu` | TEXT | 20 | — | E | — | `CHECK (urun_grubu IN ('Narenciye', 'Nar', 'Yas Sebze', 'Cekirdekli Meyve'))` | — | Ürün sıcaklık grubu |
| `kabul_tarihi` | TEXT | 16 | — | E | — | `CHECK (length(kabul_tarihi) >= 10)` | — | Kantar kabul tarih/saati (`YYYY-AA-GG SS:DD`) |
| `son_tuketim_tarihi` | TEXT | 10 | — | E | — | `CHECK (son_tuketim_tarihi >= substr(kabul_tarihi, 1, 10))` | — | FEFO önceliklendirmesi için raf ömrü tarihi |
| `brut_kg` | REAL | 10 | 2 | E | — | `CHECK (brut_kg > 0)` | — | Kantar brüt ağırlığı (kg) |
| `dara_kg` | REAL | 10 | 2 | E | — | `CHECK (dara_kg >= 0 AND dara_kg < brut_kg)` | `0` | Kasa/palet darası (kg) |
| `net_kg` | REAL | 10 | 2 | E | — | `CHECK (net_kg > 0 AND abs(net_kg - (brut_kg - dara_kg)) < 0.01)` | — | Net kabul ağırlığı (`brut_kg - dara_kg`) |
| `kalan_kg` | REAL | 10 | 2 | E | — | `CHECK (kalan_kg >= 0 AND kalan_kg <= net_kg)` | — | Depoda kalan mevcut net stok (kg) |
| `parti_durumu` | TEXT | 15 | — | E | — | `CHECK (parti_durumu IN ('BEKLEMEDE', 'DEPODA', 'KISMI_SEVK', 'TUKENDI', 'RED_FIRE'))` ve oda/stok durum CHECK'leri | `'BEKLEMEDE'` | Partinin yaşam döngüsü durumu |

### Varlık 4: `KALITE_KONTROL` (`D4`)
* **Tanım:** Odaya alınmadan önce her partiye uygulanan sıcaklık, nem, brix ve hasar ölçümleri ile kabul/red kararı (`İ-03`, `İ-06`, `İ-09`).
* **Hacim ve Hareket İstatistikleri (Şekil 6.7):** Min Kayıt: `50` | Max Kayıt: `30.000` | Aylık Ekleme: `900–1.500` | Aylık İptal: `0` | Aylık Değişiklik: `10–25`

| Alan Adı | Alan Tipi | Uzunluk | Ondalık | Zorunlu (E/H) | PK / FK | Geçerlilik Kuralı / CHECK / UNIQUE | Varsayılan Değer | Açıklama |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `kontrol_id` | INTEGER | — | 0 | E | PK | `PRIMARY KEY AUTOINCREMENT` | Otomatik | Tekil muayene kimlik no |
| `parti_id` | INTEGER | — | 0 | E | FK | `REFERENCES URUN_PARTI(parti_id) ON DELETE CASCADE` | — | Muayene edilen ürün partisi |
| `kontrol_tarihi` | TEXT | 16 | — | E | — | `CHECK (length(kontrol_tarihi) >= 10)` | — | Muayene tarih/saati |
| `sorumlu_adi` | TEXT | 60 | — | E | — | `NOT NULL` | — | Muayeneyi yapan kalite sorumlusu |
| `ic_sicaklik_c` | REAL | 5 | 1 | E | — | `CHECK (ic_sicaklik_c BETWEEN -5.0 AND 35.0)` | — | Ürünün ölçülen iç sıcaklığı (°C) |
| `nem_yuzde` | REAL | 5 | 1 | E | — | `CHECK (nem_yuzde BETWEEN 40.0 AND 100.0)` | — | Ölçülen nem oranı (%) |
| `brix_orani` | REAL | 4 | 1 | E | — | `CHECK (brix_orani BETWEEN 1.0 AND 30.0)` | — | Refraktometre şeker/olgunluk oranı |
| `hasar_yuzde` | REAL | 5 | 1 | E | — | `CHECK (hasar_yuzde BETWEEN 0.0 AND 100.0)` | — | Ezilme/çürüme hasar oranı (%) |
| `kalite_sinifi` | TEXT | 4 | — | E | — | `CHECK (kalite_sinifi IN ('A', 'B', 'C', 'RED'))` | — | Kalite sınıfı |
| `sonuc` | TEXT | 15 | — | E | — | `CHECK (sonuc IN ('KABUL', 'SARTLI_KABUL', 'RED'))`; `hasar_yuzde > 15.0` veya `ic_sicaklik_c > 22.0` ise `RED`; `5.0 < hasar_yuzde <= 15.0` ise `SARTLI_KABUL` | — | Muayene nihai kararı |
| `aciklama` | TEXT | 250 | — | H | — | — | `NULL` | Muayene notu ve fire gerekçesi |

### Varlık 5: `SEVKIYAT` (`D5`)
* **Tanım:** Alıcı firmalara yönelik frigorifik araç sevkiyat emirleri ve yönetici onay süreci (`İ-07`, `İ-10`).
* **Hacim ve Hareket İstatistikleri (Şekil 6.7):** Min Kayıt: `20` | Max Kayıt: `12.000` | Aylık Ekleme: `450–650` | Aylık İptal: `5–15` | Aylık Değişiklik: `900–1.300` (onay ve çıkış güncellemesi)

| Alan Adı | Alan Tipi | Uzunluk | Ondalık | Zorunlu (E/H) | PK / FK | Geçerlilik Kuralı / CHECK / UNIQUE | Varsayılan Değer | Açıklama |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `sevkiyat_id` | INTEGER | — | 0 | E | PK | `PRIMARY KEY AUTOINCREMENT` | Otomatik | Tekil sevkiyat kimlik no |
| `sevkiyat_no` | TEXT | 20 | — | E | — | `NOT NULL UNIQUE` | — | Sevkiyat emir numarası (örn. `SVK-2026-0001`) |
| `alici_firma` | TEXT | 80 | — | E | — | `NOT NULL` | — | Alıcı firma veya hal komisyoncusu |
| `arac_plaka` | TEXT | 15 | — | E | — | `NOT NULL` | — | Frigorifik taşıma aracı plakası |
| `hedef_sicaklik_c` | REAL | 5 | 1 | E | — | `CHECK (hedef_sicaklik_c BETWEEN -5.0 AND 15.0)` | — | Taşıma kabini hedef sıcaklığı (°C) |
| `planlanan_tarih` | TEXT | 10 | — | E | — | `NOT NULL` | — | Planlanan sevk tarihi |
| `cikis_tarihi` | TEXT | 16 | — | H | — | `SEVK_EDILDI` durumunda `NOT NULL` zorunlu | `NULL` | Fiili araç çıkış tarih/saati |
| `onay_durumu` | TEXT | 15 | — | E | — | `CHECK (onay_durumu IN ('TASLAK', 'ONAY_BEKLIYOR', 'ONAYLANDI', 'SEVK_EDILDI', 'IPTAL'))` | `'TASLAK'` | Onay iş akışı durumu |
| `olusturan_sorumlu` | TEXT | 60 | — | E | — | `NOT NULL` | — | Sevkiyatı hazırlayan depo sorumlusu |
| `onaylayan_yonetici` | TEXT | 60 | — | H | — | `SEVK_EDILDI` durumunda `NOT NULL` zorunlu | `NULL` | Onay veren kooperatif yöneticisi |

### Varlık 6: `SEVKIYAT_KALEMI` (`D6`)
* **Tanım:** `URUN_PARTI` ile `SEVKIYAT` arasındaki çoka-çok (`M:N`) ilişkiyi çözen, her sevkiyat içindeki parti ve miktar detaylarını tutan ara varlık (`İ-07`, `İ-10`).
* **Hacim ve Hareket İstatistikleri (Şekil 6.7):** Min Kayıt: `30` | Max Kayıt: `35.000` | Aylık Ekleme: `900–1.800` | Aylık İptal: `10–30` | Aylık Değişiklik: `50–100`

| Alan Adı | Alan Tipi | Uzunluk | Ondalık | Zorunlu (E/H) | PK / FK | Geçerlilik Kuralı / CHECK / UNIQUE | Varsayılan Değer | Açıklama |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `kalem_id` | INTEGER | — | 0 | E | PK | `PRIMARY KEY AUTOINCREMENT` | Otomatik | Tekil sevkiyat kalem no |
| `sevkiyat_id` | INTEGER | — | 0 | E | FK | `REFERENCES SEVKIYAT(sevkiyat_id) ON DELETE CASCADE` | — | Bağlı sevkiyat emri |
| `parti_id` | INTEGER | — | 0 | E | FK | `REFERENCES URUN_PARTI(parti_id) ON DELETE RESTRICT` | — | Sevke konu edilen ürün partisi |
| `sevk_kg` | REAL | 10 | 2 | E | — | `CHECK (sevk_kg > 0)` ve `<= kalan_kg` | — | Bu partiden sevk edilen ağırlık (kg) |
| `birim_fiyat_tl` | REAL | 8 | 2 | E | — | `CHECK (birim_fiyat_tl > 0)` | — | Anlaşılan satış birim fiyatı (TL/kg) |
| `kalem_notu` | TEXT | 150 | — | H | — | `UNIQUE (sevkiyat_id, parti_id)` | `NULL` | Palet/kalem açıklaması |

---

## 4.3 Normalizasyon (Kitap 4.1 — 1NF → 2NF → 3NF)

Mevcut sistemde kullanılan karma **Kantar, Kalite ve Sevkiyat Excel Çizelgesi** (`KANTAR_KALITE_SEVKIYAT_FISI`) tek satırda birden çok sevkiyatı, üretici bilgilerini ve oda özelliklerini birlikte tutmakta; bu da veri tekrarına, güncelleme anomalilerine ve silme kayıplarına yol açmaktadır. Aşağıda bu karma tablonun **1NF → 2NF → 3NF** adımlarıyla dönüştürülmesi gösterilmiştir.

### Adım 0: Normalleştirilmemiş Tablo (0NF)
Tekrarlanan alanlar (`kalite_olcumleri`, `sevkiyat_kalemleri`) aynı hücre içinde virgülle ayrılmış biçimde yer almaktadır:

| parti_kodu | uretici_ad | koy_mahalle | oda_kodu | oda_hedef_c | urun_adi | net_kg | kalite_olcumleri *(tekrarlı)* | sevkiyat_kalemleri *(tekrarlı)* |
| :--- | :--- | :--- | :--- | :---: | :--- | :---: | :--- | :--- |
| PRT-2026-0002 | Fatma Demir | Solaklı | ODA-01 | 4.0 | W. Murcott Mandarin | 25000 | `05.12: Hasar %3.5, A, KABUL` | `SVK-0002 (Mersin Liman, 10000 kg), SVK-0005 (Ege Yaş Meyve, 8000 kg)` |
| PRT-2026-0004 | Ayşe Şahin | Karayusuflu | ODA-03 | 6.0 | Hicaz Nar | 22000 | `09.12: Hasar %4.0, A, KABUL` | `SVK-0003 (Anadolu Market, 10000 kg), SVK-0004 (Başkent Hal, 5000 kg)` |

### Adım 1: Birinci Normal Form (1NF)
Tekrarlanan gruplar ortadan kaldırılır, her hücreye atomik tek bir değer yazılır ve bileşik birincil anahtar **`(parti_kodu, kontrol_tarihi, sevkiyat_no)`** olarak belirlenir:

| **parti_kodu (PK)** | **kontrol_tarihi (PK)** | **sevkiyat_no (PK)** | uretici_id | uretici_ad | oda_kodu | oda_hedef_c | urun_adi | net_kg | hasar_yuzde | sonuc | alici_firma | sevk_kg |
| :--- | :--- | :--- | :---: | :--- | :--- | :---: | :--- | :---: | :---: | :--- | :--- | :---: |
| PRT-2026-0002 | 2026-12-05 10:45 | SVK-2026-0002 | 2 | Fatma Demir | ODA-01 | 4.0 | W. Murcott Mandarin | 25000 | 3.5 | KABUL | Mersin Liman Lojistik | 10000 |
| PRT-2026-0002 | 2026-12-05 10:45 | SVK-2026-0005 | 2 | Fatma Demir | ODA-01 | 4.0 | W. Murcott Mandarin | 25000 | 3.5 | KABUL | Ege Yaş Meyve İhracat | 8000 |
| PRT-2026-0004 | 2026-12-09 14:35 | SVK-2026-0003 | 4 | Ayşe Şahin | ODA-03 | 6.0 | Hicaz Nar | 22000 | 4.0 | KABUL | Anadolu Tarım Market | 10000 |

**1NF Sorunu (Kısmi Bağımlılıklar):** `urun_adi`, `net_kg`, `uretici_id`, `oda_kodu` yalnızca `parti_kodu`'na; `hasar_yuzde`, `sonuc` `(parti_kodu, kontrol_tarihi)`'na; `alici_firma`, `arac_plaka` yalnızca `sevkiyat_no`'na; `sevk_kg` ise `(sevkiyat_no, parti_kodu)`'na bağımlıdır.

### Adım 2: İkinci Normal Form (2NF)
Tüm anahtar dışı alanların bileşik anahtarın **tamamına** bağımlı olması için kısmi bağımlılıklar ayrı tablolara bölünür:
1. **`URUN_PARTI_2NF`**(`<u>parti_id</u>`, `parti_kodu`, `uretici_id`, `uretici_ad`, `koy_mahalle`, `oda_id`, `oda_kodu`, `oda_hedef_c`, `urun_adi`, `net_kg`, `kalan_kg`)
2. **`KALITE_KONTROL`**(`<u>kontrol_id</u>`, `parti_id (FK)`, `kontrol_tarihi`, `hasar_yuzde`, `kalite_sinifi`, `sonuc`, ...)
3. **`SEVKIYAT`**(`<u>sevkiyat_id</u>`, `sevkiyat_no`, `alici_firma`, `arac_plaka`, `onay_durumu`, ...)
4. **`SEVKIYAT_KALEMI`**(`<u>kalem_id</u>`, `sevkiyat_id (FK)`, `parti_id (FK)`, `sevk_kg`, `birim_fiyat_tl`)

**2NF Sorunu (Geçişli Bağımlılıklar):** `URUN_PARTI_2NF` içinde `parti_id -> uretici_id -> (uretici_ad, koy_mahalle, telefon)` ve `parti_id -> oda_id -> (oda_kodu, oda_adi, oda_hedef_c, kapasite_kg)` geçişli (transitive) bağımlılıkları sürmektedir.

### Adım 3: Üçüncü Normal Form (3NF)
Geçişli bağımlılıklar ayrı varlıklara taşınarak tüm tablolar 3NF'e getirilir (`01-tablolar.sql`):
* **`URETICI`**: `(<u>uretici_id</u>, uyelik_no, ad_soyad, tc_vergi_no, telefon, koy_mahalle, aktif_mi, kayit_tarihi)`
* **`DEPO_ODASI`**: `(<u>oda_id</u>, oda_kodu, oda_adi, urun_grubu_uygun, hedef_sicaklik_c, anlik_sicaklik_c, hedef_nem_yuzde, kapasite_kg, dolu_kg, durum)`
* **`URUN_PARTI`**: `(<u>parti_id</u>, parti_kodu, uretici_id [FK], oda_id [FK], urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu)`
* **`KALITE_KONTROL`**: `(<u>kontrol_id</u>, parti_id [FK], kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama)`
* **`SEVKIYAT`**: `(<u>sevkiyat_id</u>, sevkiyat_no, alici_firma, arac_plaka, hedef_sicaklik_c, planlanan_tarih, cikis_tarihi, onay_durumu, olusturan_sorumlu, onaylayan_yonetici)`
* **`SEVKIYAT_KALEMI`**: `(<u>kalem_id</u>, sevkiyat_id [FK], parti_id [FK], sevk_kg, birim_fiyat_tl, kalem_notu)` — `UNIQUE(sevkiyat_id, parti_id)`

Böylece her anahtar dışı nitelik yalnızca kendi tablosunun anahtarına bağımlı hale getirilmiş ve çoka-çok ilişki sıfırlanmıştır.

---

## 4.4 Fiziksel Tasarım ve SQL Çıktıları

* **Şema Betiği (`veritabani/01-tablolar.sql`):** SQLite `3.50.4` üzerinde `PRAGMA foreign_keys = ON` ile 6 tablo, 6 performans indeksi (`idx_urun_parti_uretici`, `idx_urun_parti_oda`, `idx_urun_parti_durum`, `idx_kalite_parti`, `idx_sevkiyat_durum`, `idx_kalem_parti`) ve iş kurallarını veritabanı düzeyinde güvenceye alan 4 tetikleyici (`trg_parti_oda_kontrol_insert`, `trg_parti_oda_kontrol_update`, `trg_sevkiyat_kalemi_kontrol_insert`, `trg_sevkiyat_onay_kontrol_update`) içerir.
* **Örnek Veri Seti (`veritabani/02-ornek-veri.sql`):** Sıfır/boş veritabanına yüklendiğinde `URETICI` (`8` kayıt), `DEPO_ODASI` (`8` kayıt, toplam `2.400.000 kg` kapasite), `URUN_PARTI` (`12` kayıt), `KALITE_KONTROL` (`11` kayıt), `SEVKIYAT` (`7` kayıt) ve `SEVKIYAT_KALEMI` (`10` kayıt) hatasız eklenir.
* **Raporlama ve İş Sorguları (`veritabani/03-sorgular.sql`):** `veritabani/calistir_ve_dogrula.py` ile boş veritabanında çalıştırılmış ve sonuçlar `veritabani/test-ciktilari.txt` dosyasına kaydedilmiştir.

### R-01 Rapor Sorgusu Çıktısı (Sorgu 1 — Oda Bazlı Doluluk ve Sıcaklık Sapması, `GROUP BY + HAVING`)

| oda_kodu | oda_adi | urun_grubu_uygun | oda_durumu | hedef_sicaklik_c | anlik_sicaklik_c | sicaklik_sapma_c | kapasite_kg | dolu_kg | doluluk_orani_yuzde | aktif_parti_sayisi | sartli_parti_sayisi |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `ODA-01` | Narenciye Soğuk Odası 1 | Narenciye | AKTIF | 4.0 | 4.2 | 0.2 | 350000.0 | 35000.0 | 10.00 | 2 | 0 |
| `ODA-03` | Nar Muhafaza Odası 1 | Nar | AKTIF | 6.0 | 6.1 | 0.1 | 300000.0 | 26000.0 | 8.67 | 2 | 0 |
| `ODA-02` | Narenciye Soğuk Odası 2 | Narenciye | AKTIF | 4.5 | 4.6 | 0.1 | 350000.0 | 30000.0 | 8.57 | 1 | 0 |
| `ODA-07` | Çekirdekli Meyve Odası 1 | Cekirdekli Meyve | AKTIF | 0.5 | 0.6 | 0.1 | 300000.0 | 18000.0 | 6.00 | 1 | 0 |
| `ODA-04` | Nar Muhafaza Odası 2 | Nar | AKTIF | 6.0 | 6.3 | 0.3 | 300000.0 | 15000.0 | 5.00 | 1 | 1 |
| `ODA-06` | Yaş Sebze Uzun Depo Odası | Yas Sebze | AKTIF | 2.5 | 2.7 | 0.2 | 250000.0 | 10000.0 | 4.00 | 1 | 0 |
| `ODA-05` | Yaş Sebze Ön Soğutma Odası | Yas Sebze | AKTIF | 2.0 | 2.1 | 0.1 | 250000.0 | 7000.0 | 2.80 | 1 | 1 |
| `ODA-08` | Çekirdekli Meyve Odası 2 | Cekirdekli Meyve | BAKIMDA | 0.5 | 11.5 | 11.0 | 300000.0 | 0.0 | 0.00 | 0 | 0 |

### R-01 Rapor Sorgusu Çıktısı (Sorgu 2 — Ürün Grubu Bazlı Kalite ve Fire Dağılımı, `GROUP BY + HAVING`)

| urun_grubu | toplam_parti_sayisi | toplam_kabul_net_kg | tam_kabul_kg | sartli_kabul_kg | red_fire_kg | fire_orani_yuzde | ort_hasar_yuzde |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `Narenciye` | 6 | 115000.0 | 93000.0 | 0.0 | 8000.0 | 6.96 | 6.46 |
| `Nar` | 3 | 51000.0 | 36000.0 | 15000.0 | 0.0 | 0.00 | 5.53 |
| `Yas Sebze` | 2 | 22000.0 | 10000.0 | 12000.0 | 0.0 | 0.00 | 4.05 |
| `Cekirdekli Meyve` | 1 | 18000.0 | 18000.0 | 0.0 | 0.0 | 0.00 | 3.20 |

### Diğer Doğrulanan Sorgu Özetleri (`veritabani/test-ciktilari.txt`)
* **Sorgu 3 (5 Tablolu Çoklu JOIN — Uçtan Uca İzlenebilirlik):** `SEVKIYAT`, `SEVKIYAT_KALEMI`, `URUN_PARTI`, `URETICI`, `DEPO_ODASI` ve `KALITE_KONTROL` tablolarını birleştirerek 10 sevkiyat kaleminin üretici, çıkış odası, kalite sınıfı ve kalem tutarını (ör. `SVK-2026-0001` -> `PRT-2026-0001` -> `Ahmet Yilmaz` -> `ODA-01` -> `441.000,00 TL`) listeler.
* **Sorgu 4 (FEFO + Şartlı Kabul Öncelik Listesi):** `SARTLI_KABUL` statüsündeki `PRT-2026-0006` (`6.2%` hasar, STT `2026-12-28`) ve `PRT-2026-0005` (`9.5%` hasar, STT `2027-01-05`) partilerini `1-ONCELIKLI (SARTLI KABUL)` olarak en üstte sıralar; kalan 7 partiyi son tüketim tarihine göre dizer.
* **Sorgu 5 (Üretici Şeffaflık Özeti — `GROUP BY + HAVING`):** 8 üreticinin toplam teslim net ağırlığını, depodaki kalan stokunu, `RED_FIRE` miktarını ve ortalama hasar oranını hesaplar.

---

## 4.5 Test Spesifikasyonu ve Gerçekleşen Sonuçlar (Çizelge 8.3)

`diyagramlar/06-akis-cizelgesi.mmd` akış çizelgesindeki tüm karar düğümlerinin (`Q_URETICI`, `Q_RED`, `Q_SARTLI`, `Q_ODA_UYGUN`, `Q_KAPASITE`, `Q_ALT_ODA`) hem `Evet` hem `Hayır` dalları ile veritabanı `CHECK`/`FK`/`UNIQUE` kısıtları ve sevkiyat onay iş kuralları `veritabani/calistir_ve_dogrula.py` üzerinden sıfır SQLite veritabanında çalıştırılmıştır:

| Test No | İhtiyaç (`İ-xx`) / Akış Dalı | Senaryo | Girdi | Beklenen Sonuç | Gerçekleşen Sonuç (`test-ciktilari.txt`) |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **T-01** | `İ-01, İ-02, İ-04` (`Q_URETICI=Hayır`, `Q_RED=Hayır`, `Q_SARTLI=Hayır`, `Q_ODA_UYGUN=Evet`, `Q_KAPASITE=Evet`) | Yeni üretici kaydı, temiz tartım, `KABUL` muayenesi ve uygun aktif odaya yerleştirme | `KOOP-009` (`Mehmet Kara`), `PRT-2026-0013` (`Narenciye`, net `10.000 kg`), `hasar=2.0%`, hedef `ODA-01` | Üretici ve parti oluşur, kalite `A/KABUL` olur, `ODA-01` `dolu_kg` `45.000 kg`'a çıkar | **BAŞARILI:** `KOOP-009` ve `PRT-2026-0013` `KABUL` edilip `ODA-01`'e alındı; yeni `dolu_kg = 45000.0 kg`. |
| **T-02** | `İ-01, İ-10` (FK ve UNIQUE Kısıtı) | Sistemde olmayan üretici ID ile parti ekleme ve mükerrer `uyelik_no` girişi | `uretici_id = 999`; ardından `uyelik_no = 'KOOP-001'` | Veritabanı `FOREIGN KEY` ve `UNIQUE` hatası döndürür | **BAŞARILI:** Engellendi -> `FOREIGN KEY constraint failed` ve `UNIQUE constraint failed: URETICI.uyelik_no`. |
| **T-03** | `İ-03, İ-06` (`Q_RED=Evet`) | Hasar > %15 veya iç sıcaklık > 22°C partinin `RED_FIRE` ayrılması ve odaya alınmasının engellenmesi | `PRT-2026-0014`, `hasar=18.5%`, `ic_sicaklik=23.0°C`, ardından `oda_id=1` atama denemesi | `RED_FIRE` (`oda_id=NULL`) kaydedilir; odaya atama tetikleyici ile reddedilir | **BAŞARILI:** `RED_FIRE` ayrıldı (`oda_id=NULL`); odaya atama `HATA_KALITE_RED: Kalite kontrolu RED olan parti soguk odaya yerlestirilemez` ile engellendi. |
| **T-04** | `İ-03, İ-06` (`Q_SARTLI=Evet`) | %5–%15 arası hasarda zorunlu `SARTLI_KABUL` uygulanması ve hatalı `KABUL` girişinin reddi | `PRT-2026-0015` (`Nar`), `hasar=11.0%` ile önce `KABUL`, sonra `SARTLI_KABUL (C)` | Hatalı `KABUL` `CHECK` ile reddedilir; `SARTLI_KABUL` ile `ODA-03`'e alınır | **BAŞARILI:** Hatalı `KABUL` `CHECK constraint failed` ile engellendi; `SARTLI_KABUL (C)` ile `ODA-03`'e yerleştirildi. |
| **T-05** | `İ-04, İ-05` (`Q_ODA_UYGUN=Hayır`) | `BAKIMDA` odaya (`ODA-08`) ve ürün grubu uyumsuz odaya (`ODA-01` Nar/Şeftali) yerleştirme engeli | `PRT-2026-0016` (`Cekirdekli Meyve`) önce `ODA-08`, sonra `ODA-01`, son olarak `ODA-07` | `ODA-08` (`HATA_ODA_PASIF`) ve `ODA-01` (`HATA_SICAKLIK_GRUP_UYUMSUZ`) reddedilir; `ODA-07` kabul edilir | **BAŞARILI:** `ODA-08` ve `ODA-01` tetikleyicilerle engellendi; uyumlu `ODA-07`'ye başarıyla alındı. |
| **T-06** | `İ-04, İ-05` (`Q_KAPASITE=Hayır -> Q_ALT_ODA=Evet`) | Kapasite aşımının önlenmesi ve alternatif aktif odaya yönlendirme | `PRT-2026-0017` (`310.000 kg` `Narenciye`) -> `ODA-01` (`45.000/350.000 kg`) sonra `ODA-02` (`30.000/350.000 kg`) | `ODA-01` kapasite aşımı nedeniyle reddedilir; `ODA-02` (`340.000/350.000 kg`) kabul edilir | **BAŞARILI:** `ODA-01` `HATA_KAPASITE_ASIMI` verdi; alternatif `ODA-02`'ye yerleştirildi. |
| **T-07** | `İ-05` (`Q_ALT_ODA=Hayır -> ACT_BEKLE`) | Uygun tüm odalarda yeterli boş kapasite yoksa partinin `BEKLEMEDE` tutulması | `PRT-2026-0018` (`315.000 kg` `Narenciye`) için `ODA-01` ve `ODA-02` denemeleri | İki oda da kapasite aşımı verir; parti `BEKLEMEDE` (`oda_id=NULL`) kalır | **BAŞARILI:** Her iki oda kapasite hatası döndürdü; parti `BEKLEMEDE` ve `oda_id=None` tutuldu. |
| **T-08** | `İ-07, İ-10` (Sevkiyat Güvenliği) | Kalan stoktan fazla `sevk_kg` ekleme ve yönetici onayı olmadan `SEVK_EDILDI` yapma denemesi | `kalem` `sevk_kg=99.999` (`kalan=10.000`); `SVK-2026-0005` (`ONAY_BEKLIYOR`) -> `SEVK_EDILDI` | `HATA_YETERSIZ_STOK` ve `HATA_ONAYSIZ_CIKIS` ile işlemler iptal edilir | **BAŞARILI:** Stok aşımı ve onaysız çıkış tetikleyiciler tarafından engellendi. |
| **T-09** | `İ-07` (Sevkiyat Çıkış ve Stok Düşümü) | Yönetici onaylı `SVK-2026-0004` sevkiyatının çıkışa geçirilmesi ve parti/oda stoklarının düşülmesi | `SVK-2026-0004` (`ONAYLANDI` -> `SEVK_EDILDI`), `parti_5` `-12.000 kg`, `parti_4` `-5.000 kg` | Sevkiyat kapanır; `parti_5 kalan=3.000 kg`, `parti_4 kalan=7.000 kg` ve `dolu_kg` eşitlenir | **BAŞARILI:** Çıkış tamamlandı; `parti_5 kalan=3000.0 kg`, `parti_4 kalan=7000.0 kg`, tüm odalarda `dolu_kg = SUM(kalan_kg)`. |
| **T-10** | `İ-02, İ-10` (Alan Geçerlilik Kısıtları) | Kantar tartımında `dara_kg >= brut_kg` ve 5 haneli geçersiz `tc_vergi_no` girişi | `brut=1000, dara=1200`; `tc_vergi_no='12345'` | `CHECK constraint failed` hatasıyla geçersiz kayıtlar engellenir | **BAŞARILI:** Her iki geçersiz veri girişi `CHECK` kısıtı ile reddedildi. |

---

## 4.6 Uygulamaya Geçiş Stratejisi (Kitap 4.3, Şekil 8.2)

Tarımsal kooperatif soğuk hava tesisinde hasat döneminde günlük 35–55 ürün kabulü ve 15–25 sevkiyat işlemi aralıksız sürdüğünden, doğrudan geçiş (keskin geçiş) olası bir başlangıç aksaklığında kantar kuyruklarına ve çiftçi teslim belgelerinin aksamasına yol açabilir; bu nedenle Kitap **Şekil 8.2** kapsamında **Paralel Geçiş (Parallel Conversion)** stratejisi seçilmiştir. Yeni sistem devreye alındığı ilk **2 hafta** boyunca mevcut kağıt Kantar/Kabul Defteri ve Excel özetleri ile paralel çalıştırılacak; gün sonlarında yeni sistemdeki `kalan_kg`, `dolu_kg` ve `RED_FIRE` toplamları eski kayıtlarla karşılaştırılarak %100 mutabakat sağlandığında eski kağıt/Excel süreci tamamen sonlandırılacaktır. Bu yaklaşım hem veri kaybı riskini sıfırlar hem de kantar ve depo personelinin yeni arayüze (`E-03..E-05`) güvenli biçimde alışmasını sağlar.

---

## 4.7 Kullanıcı Kılavuzu (Çizelge 7.4) ve Değişim Yönetimi (Çizelge 8.5 — Seçmeli Ek Puan)

### Kullanıcı Kılavuzu Özeti (Çizelge 7.4)

| Rol Kodu | Kullanıcı Rolü | Yetkili Ekranlar | Temel Kullanım Adımları | Hata / Uyarı Durumunda Yapılacak İşlem |
| :---: | :--- | :--- | :--- | :--- |
| **R1** | **Üretici (Çiftçi)** | `E-01`, `E-02`, `E-04` | `E-01` üzerinden üyelik no ile giriş yapar; `E-04` ekranında kendi partilerinin kalite sonucunu, yer aldığı soğuk odayı ve kalan net kg stokunu görüntüler. | Kalite `RED_FIRE` görünüyorsa muayene notunu inceler ve depo sorumlusuyla iletişime geçer. |
| **R2** | **Depo ve Kalite Sorumlusu** | `E-01`, `E-02`, `E-03`, `E-04`, `E-05` | `E-03`'te üretici seçip kantar tartımı (brüt/dara) ve kalite ölçümlerini girer; uygun odaya atar. `E-05`'te FEFO/şartlı kabul sırasına göre sevkiyat kalemleri ekleyip yönetici onayına gönderir. | Oda kapasite veya ürün grubu uyarısı alındığında `E-04`'ten boş/uyumlu alternatif odayı seçer; yoksa partiyi `BEKLEMEDE` tutar. |
| **R3** | **Kooperatif Yöneticisi** | `E-01`, `E-02`, `E-04`, `E-05`, `E-06`, `R-01` | `E-02`'de anlık sıcaklık ve doluluk alarmlarını izler; `E-05`'te onay bekleyen sevkiyatları onaylar/reddeder; `E-06`/`R-01`'den aylık doluluk ve fire raporunu üretir. | Sıcaklık sapması > 2°C veya fire oranı yüksek ürün grubu tespitinde soğutma teknisyenine bakım/sevkiyat talimatı verir. |

### Değişim Yönetimi ve Direnç Önlemleri (Kitap 8.9–8.10, Çizelge 8.5)

| Paydaş Grubu | Olası Direnç Kaynağı | Belirti / Risk | Alınacak Önlem ve Değişim Yönetimi Aksiyonu |
| :--- | :--- | :--- | :--- |
| **Kantar ve Depo Sorumluları** | Çift iş yükü korkusu (paralel dönemde kağıt + bilgisayar) ve yeni ekran hatası endişesi | Kayıtların gün sonuna ertelenmesi, eksik kalite verisi girilmesi | 2 günlük uygulamalı tesis içi eğitim; `E-03` ekranında otomatik net kg ve parti kodu hesaplama ile kantar süresinin %40 kısaltılması. |
| **Soğutma Teknisyenleri** | Sürekli izlenme ve sıcaklık uyarısı baskısı algısı | Sensör/anlık sıcaklık güncellemelerinin geciktirilmesi | Uyarıların cezalandırma değil ürün kurtarma aracı olduğunun vurgulanması ve bakım durumunun (`BAKIMDA`) tek tıkla bildirilebilmesi. |
| **Üretici (Çiftçi) Ortaklar** | Dijital kalite puanlama ve `RED_FIRE` kararlarına güvensizlik | Muayene sonucuna itiraz ve eski sözlü sisteme dönüş talebi | `E-04` ekranında ölçüm değerlerinin (brix, iç sıcaklık, hasar %) şeffaf gösterilmesi ve ilk hasat ayında kooperatif danışma masası kurulması. |
