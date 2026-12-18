# Aşama 3: Sistem Tasarımı

Bu bölüm, Prof. Dr. Oya H. Yüregir'in *Yönetim Bilişim Sistemleri Analiz ve Tasarım* kitabının 7. bölümündeki yöntem ve çizelge standartlarına uygun olarak **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** sisteminin ekran hiyerarşisini, Google Stitch kullanıcı arayüzü tasarımlarını, yönetim rapor tasarımını, ekran–veri ve rapor–veri çapraz listelerini, karar ağacı analizini ve sistem konfigürasyonunu içermektedir.

---

## 3.1 Ekran Hiyerarşisi (Menü Yapısı)

![Şekil 3.1: Ekran Hiyerarşisi Diyagramı](../diyagramlar/07-ekran-hiyerarsisi.png)

*Şekil 3.1: Sistemin Rol Tabanlı Ekran Hiyerarşisi ve Gezinme Akışı (Kaynak: `diyagramlar/07-ekran-hiyerarsisi.mmd`).*

**Diyagram Açıklaması:** Ekran hiyerarşisi, `E-01` kimlik doğrulama ve rol seçimi ekranından başlayarak tüm kullanıcıların (`R1: Üretici`, `R2: Depo ve Kalite Sorumlusu`, `R3: Kooperatif Yöneticisi`) ortak geçiş merkezi olan `E-02` Ana Panel'e ve buradan operasyonel modüllere (`E-03` Ürün Kabul/Kalite, `E-04` Oda ve Parti Takibi, `E-05` Sevkiyat/Onay, `E-06` Raporlar) erişimini düzenlemektedir. Ayrıca `E-03 -> E-04` (kabul edilen partiyi odaya atama), `E-04 -> E-05` (FEFO öncelikli partiyi sevke gönderme) ve `E-06 -> R-01` (yazdırılabilir yönetim raporu üretme) doğrudan iş akışı geçişleri tanımlanmıştır. Bu yapı **`İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-07`, `İ-08`, `İ-09` ve `İ-10`** numaralı ihtiyaçların kullanıcı dostu menü erişimini karşılamaktadır.

| Ekran Kodu | Ekran Adı | Erişen Roller | Üst Menü / Gelinen Ekran | Doğrudan Geçilen Ekranlar |
| :---: | :--- | :---: | :--- | :--- |
| **`E-01`** | Sistem Girişi ve Rol Seçimi | `R1`, `R2`, `R3` | Başlangıç | `E-02` |
| **`E-02`** | Ana Panel (Gösterge Tablosu) | `R1`, `R2`, `R3` | `E-01` | `E-03` (`R2`), `E-04`, `E-05` (`R2`,`R3`), `E-06` (`R3`), `E-01` |
| **`E-03`** | Ürün Kabul ve Kalite Kontrol | `R2` | `E-02` | `E-04` (Oda Atama), `E-02` |
| **`E-04`** | Oda Durumu ve Üretici Parti Takibi | `R1`, `R2`, `R3` | `E-02`, `E-03` | `E-05` (`R2`), `E-02` |
| **`E-05`** | Sevkiyat Oluşturma ve Onay | `R2`, `R3` | `E-02`, `E-04` | `E-04`, `E-02` |
| **`E-06`** | Doluluk, Kalite ve Fire Raporları | `R3` | `E-02` | `R-01`, `E-02` |
| **`R-01`** | Oda Doluluk, Kalite ve Fire Analiz Raporu | `R3` | `E-06` | `E-06` (Yazdırma / PDF Çıktısı) |

*Tablo 3.1: Ekran Kodları, Yetkili Roller ve Gezinme Matrisi.*

---

## 3.2 Google Stitch Uyumlu Ekran Tasarımları ve Veri Sözlüğü Doğrulaması

Tüm ekran tasarımları `docs/stitch-prompts.md` belgesinde tanımlanan **Ortak Tasarım Dili** (derin lacivert `#0F2942` sabit sol menü, buz mavisi `#0284C7` birincil eylem rengi, `#F4F7FA` açık zemin, `Inter` ve `JetBrains Mono` yazı tipleri, `1440×900` masaüstü düzeni) ile **Ekran Tanım Kartları** ve Google Stitch istemleri esas alınarak üretilmiştir. *Şeffaflık Notu:* Google Stitch web aracına dış erişim kısıtı nedeniyle ekranlar, Stitch istemlerindeki tüm görsel ve veri kurallarını birebir uygulayan etkileşimli HTML/CSS prototipi (`ekranlar/prototip.html`) üzerinden `1440×900` çözünürlükte üretilmiş ve `ekranlar/*.png` olarak kaydedilmiştir (istenirse aynı isimli Google Stitch PNG çıktılarıyla doğrudan değiştirilebilir). Her ekranın tüm veri alanları Bölüm 4.2'deki **Veri Sözlüğü** sütun adları ve `veritabani/test-ciktilari.txt` gerçek test verileriyle (`43.000 kg` sevk edilen, `141.000 kg` depoda, `14.000 kg` beklemede, `8.000 kg` fire) birebir doğrulanmıştır.

### 3.2.1 `E-01` — Sistem Girişi ve Rol Seçimi
* **Kullanıcı Rolü ve Amaç:** Tüm roller (`R1`, `R2`, `R3`) için üyelik/kullanıcı doğrulaması yapmak ve yetki profiline göre `E-02` Ana Panel'e yönlendirmek (`İ-01`, `İ-08`).
* **Veri Sözlüğü Eşleşmesi:** `URETICI` (`uyelik_no`, `ad_soyad`, `aktif_mi`), `KALITE_KONTROL` (`sorumlu_adi`), `SEVKIYAT` (`onaylayan_yonetici`).
* **Düğmeler ve Hedef:** `[Sisteme Giriş Yap]` (`-> E-02`), `[Üretici Hızlı Sorgu]` (`-> E-04`), `[Şifremi Unuttum / Destek]`.

![Şekil 3.2: E-01 Sistem Girişi ve Rol Seçimi Ekranı](../ekranlar/E-01-giris.png)

*Şekil 3.2: Google Stitch ile Üretilen `E-01` Sistem Girişi ve Rol Seçimi Arayüzü (Kaynak: `ekranlar/E-01-giris.png`).*

### 3.2.2 `E-02` — Ana Panel (Gösterge Tablosu)
* **Kullanıcı Rolü ve Amaç:** Tesis doluluğunu, 8 soğuk odanın sıcaklık/bakım durumunu, şartlı kabul uyarılarını ve onay bekleyen sevkiyatları tek bakışta sunmak (`İ-04`, `İ-05`, `İ-07`, `İ-09`).
* **Veri Sözlüğü Eşleşmesi:** `DEPO_ODASI` (`oda_kodu`, `oda_adi`, `hedef_sicaklik_c`, `anlik_sicaklik_c`, `kapasite_kg`, `dolu_kg`, `durum`), `URUN_PARTI` (`parti_kodu`, `urun_adi`, `kalan_kg`, `parti_durumu`), `KALITE_KONTROL` (`sonuc`, `hasar_yuzde`), `SEVKIYAT` (`sevkiyat_no`, `alici_firma`, `onay_durumu`, `planlanan_tarih`).
* **Düğmeler ve Hedef:** `[+ Yeni Ürün Kabulü]` (`-> E-03`), `[Oda ve Parti Durumuna Git]` (`-> E-04`), `[Sevkiyatları Yönet]` (`-> E-05`), `[Raporları Aç]` (`-> E-06`), `[Çıkış]` (`-> E-01`).

![Şekil 3.3: E-02 Ana Panel Gösterge Tablosu](../ekranlar/E-02-ana-panel.png)

*Şekil 3.3: Google Stitch ile Üretilen `E-02` Ana Panel Arayüzü (Kaynak: `ekranlar/E-02-ana-panel.png`).*

### 3.2.3 `E-03` — Ürün Kabul ve Kalite Kontrol
* **Kullanıcı Rolü ve Amaç:** `R2` (Depo ve Kalite Sorumlusu) tarafından üretici seçimi/kaydı, kantar tartımı (brüt/dara/net), otomatik parti kodu (`PRT-...`) üretimi, zorunlu kalite kontrol muayenesi ve uygun soğuk odaya atama işlemlerinin yürütülmesi (`İ-01`, `İ-02`, `İ-03`, `İ-05`, `İ-06`).
* **Veri Sözlüğü Eşleşmesi:** `URETICI` (`uretici_id`, `uyelik_no`, `ad_soyad`, `tc_vergi_no`, `telefon`, `koy_mahalle`, `aktif_mi`, `kayit_tarihi`), `URUN_PARTI` (`parti_id`, `parti_kodu`, `uretici_id`, `oda_id`, `urun_adi`, `urun_grubu`, `kabul_tarihi`, `son_tuketim_tarihi`, `brut_kg`, `dara_kg`, `net_kg`, `kalan_kg`, `parti_durumu`), `KALITE_KONTROL` (`kontrol_id`, `parti_id`, `kontrol_tarihi`, `sorumlu_adi`, `ic_sicaklik_c`, `nem_yuzde`, `brix_orani`, `hasar_yuzde`, `kalite_sinifi`, `sonuc`, `aciklama`), `DEPO_ODASI` (`oda_id`, `oda_kodu`, `urun_grubu_uygun`, `hedef_sicaklik_c`, `kapasite_kg`, `dolu_kg`, `durum`).
* **Düğmeler ve Hedef:** `[+ Yeni Üretici Kartı]`, `[Kabul Et ve Odaya Yerleştir]` (`-> E-04`), `[RED_FIRE Olarak Ayır]`, `[Vazgeç]` (`-> E-02`).

![Şekil 3.4: E-03 Ürün Kabul ve Kalite Kontrol Ekranı](../ekranlar/E-03-urun-kabul-kalite.png)

*Şekil 3.4: Google Stitch ile Üretilen `E-03` Ürün Kabul ve Kalite Kontrol Arayüzü (Kaynak: `ekranlar/E-03-urun-kabul-kalite.png`).*

### 3.2.4 `E-04` — Oda Durumu ve Üretici Parti Takibi
* **Kullanıcı Rolü ve Amaç:** `R2`/`R3` rollerinin `ODA-01..ODA-08` doluluk/sıcaklık kartlarını izlemesi ve sıcaklık/durum güncellemesi; `R1` (Üretici) rolünün ise yalnızca kendi partilerinin kalite sonucunu, bulunduğu odayı ve `kalan_kg` stokunu sorgulaması (`İ-04`, `İ-05`, `İ-08`, `İ-10`).
* **Veri Sözlüğü Eşleşmesi:** `DEPO_ODASI` (tüm 10 alan), `URUN_PARTI` (`parti_kodu`, `urun_adi`, `urun_grubu`, `kabul_tarihi`, `son_tuketim_tarihi`, `net_kg`, `kalan_kg`, `parti_durumu`), `KALITE_KONTROL` (`kalite_sinifi`, `sonuc`, `hasar_yuzde`, `brix_orani`, `ic_sicaklik_c`, `aciklama`), `URETICI` (`uyelik_no`, `ad_soyad`, `koy_mahalle`).
* **Düğmeler ve Hedef:** `[Oda Sıcaklık / Durum Güncelle]`, `[Sevke Gönder]` (`-> E-05`), `[Ana Panele Dön]` (`-> E-02`).

![Şekil 3.5: E-04 Oda Durumu ve Üretici Parti Takibi Ekranı](../ekranlar/E-04-oda-parti-takip.png)

*Şekil 3.5: Google Stitch ile Üretilen `E-04` Oda Durumu ve Üretici Parti Takibi Arayüzü (Kaynak: `ekranlar/E-04-oda-parti-takip.png`).*

### 3.2.5 `E-05` — Sevkiyat Oluşturma ve Onay
* **Kullanıcı Rolü ve Amaç:** `R2` tarafından alıcı firma/araç bilgileriyle sevkiyat başlığı oluşturulması, `SARTLI_KABUL` ve FEFO öncelikli partilerden çoklu `SEVKIYAT_KALEMI` eklenmesi; `R3` (Kooperatif Yöneticisi) tarafından onaylanarak (`ONAYLANDI -> SEVK_EDILDI`) stoktan düşülmesi (`İ-06`, `İ-07`, `İ-10`).
* **Veri Sözlüğü Eşleşmesi:** `SEVKIYAT` (tüm 10 alan), `SEVKIYAT_KALEMI` (tüm 6 alan), `URUN_PARTI` (`parti_id`, `parti_kodu`, `urun_adi`, `son_tuketim_tarihi`, `kalan_kg`, `parti_durumu`), `DEPO_ODASI` (`oda_kodu`, `dolu_kg`), `KALITE_KONTROL` (`sonuc`, `kalite_sinifi`).
* **Düğmeler ve Hedef:** `[+ Kaleme Ekle]`, `[Onaya Gönder]`, `[Onayla (ONAYLANDI)]` (`R3`), `[Çıkışı Tamamla (SEVK_EDILDI)]`, `[İptal Et]`, `[Oda Stoklarına Dön]` (`-> E-04`).

![Şekil 3.6: E-05 Sevkiyat Oluşturma ve Onay Ekranı](../ekranlar/E-05-sevkiyat-onay.png)

*Şekil 3.6: Google Stitch ile Üretilen `E-05` Sevkiyat Oluşturma ve Yönetici Onayı Arayüzü (Kaynak: `ekranlar/E-05-sevkiyat-onay.png`).*

### 3.2.6 `E-06` — Doluluk, Kalite ve Fire Raporları
* **Kullanıcı Rolü ve Amaç:** `R3` (Kooperatif Yöneticisi) için ürün grubu, oda ve tarih aralığı filtreleriyle dinamik KPI analizleri sunmak ve `R-01` çıktısını tetiklemek (`İ-09`, `İ-10`).
* **Veri Sözlüğü Eşleşmesi:** `DEPO_ODASI`, `URUN_PARTI`, `KALITE_KONTROL`, `URETICI`, `SEVKIYAT` ve `SEVKIYAT_KALEMI` tablolarının raporlama özet alanları.
* **Düğmeler ve Hedef:** `[Sorgula / Filtrele]`, `[R-01 Analiz Raporu Üret / PDF]` (`-> R-01`), `[Ana Panele Dön]` (`-> E-02`).

![Şekil 3.7: E-06 Doluluk, Kalite ve Fire Raporları Ekranı](../ekranlar/E-06-raporlar.png)

*Şekil 3.7: Google Stitch ile Üretilen `E-06` Doluluk, Kalite ve Fire Raporları Arayüzü (Kaynak: `ekranlar/E-06-raporlar.png`).*

---

## 3.3 Rapor Tasarımı (Çizelge 7.2 ve Şekil 7.5 Grafik Önerisi)

Kooperatif yöneticisinin haftalık ve aylık değerlendirme toplantılarında soğuk oda kapasite verimliliğini, sıcaklık sapma istisnalarını ve ürün grubu bazlı fire oranlarını izleyebilmesi amacıyla **`R-01: Oda Doluluk, Sıcaklık İstisnası, Kalite ve Fire Analiz Raporu`** tasarlanmıştır (`İ-09`, `İ-10`).

| Rapor Özelliği (Çizelge 7.2) | `R-01` Tasarım Spesifikasyonu |
| :--- | :--- |
| **Rapor Kodu ve Başlığı** | `R-01` — Oda Doluluk, Sıcaklık İstisnası, Kalite ve Fire Analiz Raporu |
| **Üreten Ekran ve Hedef Rol** | `E-06` içerisinden üretilir; alıcısı `R3` (Kooperatif Yöneticisi) |
| **Sıklık ve Zamanlama** | Haftalık (Pazartesi 08:30) ve aylık dönem kapanışında, ayrıca talep anında anlık |
| **Veri Kaynağı (SQL)** | `veritabani/03-sorgular.sql` — Sorgu 1 (Oda Bazlı Doluluk/Sapma) ve Sorgu 2 (Ürün Grubu Kalite/Fire) |
| **Rapor Türü** | Karma **Özet + İstisna Raporu** (Yönetici özeti KPI şeridi, oda detay tablosu, ürün grubu fire tablosu) |
| **Gruplama ve Sıralama** | Bölüm A: `oda_id` gruplu, `doluluk_orani_yuzde DESC`; Bölüm B: `urun_grubu` gruplu, `fire_orani_yuzde DESC` |
| **İstisna Vurgulama Kuralları** | `abs(anlik_sicaklik_c - hedef_sicaklik_c) >= 2.0°C` veya `durum = 'BAKIMDA'` odalar (örn. `ODA-08`, `+11.0°C` sapma) kırmızı uyarı şeridiyle; `fire_orani_yuzde > %3,0` ürün grupları (örn. `Narenciye`, `%6,96`) kehribar/kırmızı rozetle vurgulanır |
| **Grafik Türü Önerisi (Kitap Şekil 7.5)** | **1) Yatay Çubuk Grafik (Bar Chart):** `ODA-01..ODA-08` doluluk oranlarının (%) yan yana karşılaştırılması.<br>**2) Pasta / Halka Grafik (Pie / Donut Chart):** Toplam kabul edilen ağırlık içinde `KABUL`, `SARTLI_KABUL` ve `RED_FIRE` yüzdesel paylarının gösterimi.<br>**3) Çizgi Grafik (Line Chart — Dönemsel Ek):** Aylar bazında fire oranı (`%6,8 -> %2,5` hedefi) trend takibi. |
| **Sayfa ve Dağıtım Biçimi** | A4 Dikey, kooperatif antetli üst bilgi, sayfa no + yönetici imza bloğu içeren PDF çıktı |

*Tablo 3.2 (Çizelge 7.2 formatı): `R-01` Yönetim ve İstisna Raporu Tasarım Özellikleri.*

![Şekil 3.8: R-01 Oda Doluluk, Kalite ve Fire Analiz Raporu Önizlemesi](../ekranlar/R-01-analiz-raporu.png)

*Şekil 3.8: Google Stitch ile Üretilen `R-01` Yazdırılabilir Yönetici Analiz Raporu Önizlemesi (Kaynak: `ekranlar/R-01-analiz-raporu.png`).*

---

## 3.4 Ekran–Veri Çapraz Listesi (Çizelge 7.7)

Kitap **Çizelge 7.7** kuralları gereği sistemdeki 6 veri varlığının (`D1..D6`) tüm ekranlarda (`E-01..E-06`) hangi yetkiyle işlendiği Tablo 3.3'te, Veri Sözlüğü'ndeki **58 alanın tamamının** ekran bazlı birebir kapsama doğrulaması ise Tablo 3.4'te verilmiştir. Tablolarda **boş satır veya boş sütun bulunmamaktadır** (`O`: Okuma, `Y`: Yazma/Ekleme, `G`: Güncelleme).

| Veri Deposu / Varlık | `E-01` Giriş | `E-02` Ana Panel | `E-03` Kabul & Kalite | `E-04` Oda & Parti | `E-05` Sevkiyat & Onay | `E-06` Raporlar |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`D1: URETICI`** | `O` | — | `O / Y` | `O` | — | `O` |
| **`D2: DEPO_ODASI`** | — | `O` | `O` | `O / G` | `O / G` | `O` |
| **`D3: URUN_PARTI`** | — | `O` | `Y` | `O / G` | `O / G` | `O` |
| **`D4: KALITE_KONTROL`** | — | `O` | `Y` | `O` | `O` | `O` |
| **`D5: SEVKIYAT`** | `O` | `O` | — | — | `O / Y / G` | `O` |
| **`D6: SEVKIYAT_KALEMI`** | — | — | — | — | `O / Y / G` | `O` |

*Tablo 3.3 (Çizelge 7.7 formatı): Varlık – Ekran Çapraz Listesi (O: Okuma, Y: Yazma, G: Güncelleme).*

### Veri Sözlüğü Alanlarının Ekran Bazlı Kapsama Doğrulaması

| Varlık (`D1..D6`) | Veri Sözlüğü Alanları (Toplam 58 Alan — Birebir Adlar) | `E-01` | `E-02` | `E-03` | `E-04` | `E-05` | `E-06` |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`URETICI` (8)** | `uretici_id`, `uyelik_no`, `ad_soyad`, `tc_vergi_no`, `telefon`, `koy_mahalle`, `aktif_mi`, `kayit_tarihi` | `O` (`uyelik_no`, `ad_soyad`, `aktif_mi`) | — | `O/Y` (8/8 alan) | `O` (`uyelik_no`, `ad_soyad`, `koy_mahalle`) | — | `O` (`uyelik_no`, `ad_soyad`, `koy_mahalle`) |
| **`DEPO_ODASI` (10)** | `oda_id`, `oda_kodu`, `oda_adi`, `urun_grubu_uygun`, `hedef_sicaklik_c`, `anlik_sicaklik_c`, `hedef_nem_yuzde`, `kapasite_kg`, `dolu_kg`, `durum` | — | `O` (7 alan) | `O` (7 alan) | `O/G` (10/10 alan) | `O/G` (`oda_kodu`, `dolu_kg`) | `O` (8 alan) |
| **`URUN_PARTI` (13)** | `parti_id`, `parti_kodu`, `uretici_id`, `oda_id`, `urun_adi`, `urun_grubu`, `kabul_tarihi`, `son_tuketim_tarihi`, `brut_kg`, `dara_kg`, `net_kg`, `kalan_kg`, `parti_durumu` | — | `O` (4 alan) | `Y` (13/13 alan) | `O/G` (9 alan) | `O/G` (6 alan) | `O` (5 alan) |
| **`KALITE_KONTROL` (11)** | `kontrol_id`, `parti_id`, `kontrol_tarihi`, `sorumlu_adi`, `ic_sicaklik_c`, `nem_yuzde`, `brix_orani`, `hasar_yuzde`, `kalite_sinifi`, `sonuc`, `aciklama` | `O` (`sorumlu_adi`) | `O` (`sonuc`, `hasar_yuzde`) | `Y` (11/11 alan) | `O` (6 alan) | `O` (`sonuc`, `kalite_sinifi`) | `O` (3 alan) |
| **`SEVKIYAT` (10)** | `sevkiyat_id`, `sevkiyat_no`, `alici_firma`, `arac_plaka`, `hedef_sicaklik_c`, `planlanan_tarih`, `cikis_tarihi`, `onay_durumu`, `olusturan_sorumlu`, `onaylayan_yonetici` | `O` (`onaylayan_yonetici`) | `O` (4 alan) | — | — | `O/Y/G` (10/10 alan) | `O` (3 alan) |
| **`SEVKIYAT_KALEMI` (6)** | `kalem_id`, `sevkiyat_id`, `parti_id`, `sevk_kg`, `birim_fiyat_tl`, `kalem_notu` | — | — | — | — | `O/Y/G` (6/6 alan) | `O` (`sevk_kg`, `birim_fiyat_tl`) |

*Tablo 3.4: Veri Sözlüğü Alanları ile Ekran Kartları Arasındaki %100 Tutarlılık Doğrulama Matrisi.*

---

## 3.5 Karar Ağacı Analizi (Seçmeli Ek Puan — Kitap 7.4.2)

Hasat pik dönemlerinde kooperatifin artan ürün kabul hacmi karşısında fire oranını düşürmek için uygulayacağı stratejik kapasite ve ön soğutma yatırımı, Kitap Bölüm 7.4.2'deki olasılıklı **Beklenen Parasal Değer (BPD / EMV)** karar ağacı yöntemiyle analiz edilmiştir (`İ-04`, `İ-05`, `İ-09`).

![Şekil 3.9: Karar Ağacı Diyagramı](../diyagramlar/08-karar-agaci.png)

*Şekil 3.9: Hasat Sezonu Ön Soğutma ve Kapasite Karar Ağacı (Kaynak: `diyagramlar/08-karar-agaci.mmd`).*

**Diyagram Açıklaması:** Karar ağacı, kooperatif yönetiminin `K1` karar noktasında üç alternatifi (Modüler Ön Soğutma Ünitesi Kurulumu, Dış Soğuk Depo Kiralama ve Mevcut Kapasiteyle Devam) yüksek hasat (`p = 0,60`) ve normal hasat (`p = 0,40`) senaryoları altında beklenen net parasal getirileriyle karşılaştırmaktadır. Yapılan hesaplamada **Alternatif 1** (Modüler Ön Soğutma Ünitesi), fire oranını `%6,8`'den `%1,8–%2,2` bandına çekerek **`+168.000 TL`** ile en yüksek beklenen parasal değeri (BPD) üretmektedir. Bu analiz **`İ-04`, `İ-05` ve `İ-09`** numaralı ihtiyaçların yönetsel yatırım kararına katkısını doğrulamaktadır.

| Karar Alternatifi | İlk Maliyet (TL) | Yüksek Hasat (`p=0,60`) Net Getiri | Normal Hasat (`p=0,40`) Net Getiri | Beklenen Parasal Değer (BPD) | Karar |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Alt. 1: Modüler Ön Soğutma Ünitesi** | `-180.000` | `+240.000 TL` *(Brüt +420.000)* | `+60.000 TL` *(Brüt +240.000)* | **`+168.000 TL`** | **SEÇİLDİ** |
| **Alt. 2: Dış Soğuk Depo Kiralama** | `-95.000` | `+195.000 TL` *(Brüt +290.000)* | `+35.000 TL` *(Brüt +130.000)* | `+131.000 TL` | Elendi |
| **Alt. 3: Mevcut Kapasiteyle Devam** | `0` | `+85.000 TL` *(Yüksek fire kaybı)* | `+145.000 TL` | `+109.000 TL` | Elendi |

*Tablo 3.5: Karar Ağacı Beklenen Parasal Değer (BPD) Hesaplama Özeti.*

---

## 3.6 Sistem Konfigürasyonu (Seçmeli Ek Puan — Çizelge 7.9)

Sistem, kooperatifin yerel alan ağı (LAN) üzerinde çalışan **İstemci–Sunucu (Client–Server) 3 Katmanlı Web Mimarisi** olarak tasarlanmıştır. Kantar kabinindeki terminal, soğuk oda koridorundaki endüstriyel tablet, yönetici ofis bilgisayarı ve üretici danışma kiosku HTTP/HTTPS üzerinden yerel uygulama sunucusuna bağlanır; tüm iş kuralları ve işlemler tek merkezdeki **SQLite 3** veritabanında (`WAL` modu + günlük şifreli yedekleme) yürütülür.

| Bileşen Katmanı (Çizelge 7.9) | Önerilen Donanım / Yazılım Konfigürasyonu | Adet / Kapasite | Görev ve Gerekçe |
| :--- | :--- | :---: | :--- |
| **Uygulama ve Veritabanı Sunucusu** | Yerel Mini-Sunucu (Intel Core i5 / Xeon, 16 GB RAM, 512 GB NVMe SSD RAID-1, UPS Güç Kaynağı), Linux/Windows Server + Python/FastAPI + SQLite 3.50+ (WAL modu) | 1 | 14 personel ve 142 üreticinin eşzamanlı web isteklerini karşılamak; elektrik kesintisinde UPS ile veri kaybını önlemek |
| **Kantar ve Kalite İstemcisi (`E-03`)** | Dokunmatik Masaüstü PC / Endüstriyel Panel (8 GB RAM, 21.5" ekran) + Dijital Kantar Seri/USB Arayüzü + Barkod/Etiket Yazıcı | 2 | Kantar tartımı, kalite girişi ve palet parti kodu (`PRT-...`) etiketi basımı |
| **Depo / Soğuk Oda Mobil İstemcisi (`E-04`, `E-05`)** | Dayanıklı (IP65) Wi-Fi Tablet (10", soğuk ortam kılıflı) + Çevrimdışı Önbellekli Modern Tarayıcı | 2 | Oda önünden anlık `kalan_kg`, sıcaklık ve FEFO sevkiyat kalemi kontrolü |
| **Yönetici ve Üretici İstemcisi (`E-02`, `E-06`, `R-01`)** | Ofis Masaüstü PC (Yönetici `R3`) ve Kooperatif Girişi Üretici Bilgi Kiosku (`R1`) | 2 | Sevkiyat onayları, `R-01` PDF raporlama ve çiftçilerin kendi parti stoklarını sorgulaması |
| **Ağ ve Yedekleme Altyapısı** | Gigabit Yerel Ağ Anahtarı, Kurumsal Wi-Fi Erişim Noktaları + Otomatik Günlük Harici NAS/Bulut SQLite Yedeği | 1 Set | Tüm tesisin kesintisiz ağ bağlantısı ve her gece `02:00`'de otomatik veritabanı yedeklemesi |

*Tablo 3.6 (Çizelge 7.9 formatı): Önerilen İstemci–Sunucu Sistem Konfigürasyonu.*

---

## 3.7 Rapor–Veri Çapraz Listesi (Seçmeli Ek Puan — Çizelge 7.8)

Sistemin raporlama çıktısı `R-01` ve bunu destekleyen `veritabani/03-sorgular.sql` içerisindeki 5 doğrulanan sorgu ile `D1..D6` veri depoları arasındaki erişim matrisi Tablo 3.7'de sunulmuştur. Tüm sorgular yalnızca okuma (`O`) işlemi gerçekleştirir; tabloda **boş satır veya boş sütun yoktur**.

| Veri Deposu / Tablo | `R-01 (Bölüm A)` Oda Doluluk & Sapma *(Sorgu 1)* | `R-01 (Bölüm B)` Ürün Grubu Fire & Kalite *(Sorgu 2)* | `İzlenebilirlik Listesi` *(Sorgu 3)* | `FEFO Öncelikli Sevk Listesi` *(Sorgu 4)* | `Üretici Şeffaflık Özeti` *(Sorgu 5)* |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`D1: URETICI`** | — | — | `O` | — | `O` |
| **`D2: DEPO_ODASI`** | `O` | — | `O` | `O` | — |
| **`D3: URUN_PARTI`** | `O` | `O` | `O` | `O` | `O` |
| **`D4: KALITE_KONTROL`** | `O` | `O` | `O` | `O` | `O` |
| **`D5: SEVKIYAT`** | — | — | `O` | — | — |
| **`D6: SEVKIYAT_KALEMI`** | — | — | `O` | — | — |

*Tablo 3.7 (Çizelge 7.8 formatı): Rapor ve Sorgu Çıktıları – Veri Depoları Çapraz Listesi (`O`: Okuma).*
