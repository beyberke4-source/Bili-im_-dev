# Google Stitch Ekran Tasarım İstemleri ve Ekran Tanım Kartları

Bu belge, **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** sistemi için **Google Stitch** aracında üretilecek 7 ekranın (`E-01`..`E-06` ve `R-01`) ortak tasarım dilini, Rehber Bölüm 3.2 kapsamındaki **Ekran Tanım Kartlarını** (Veri Sözlüğü `docs/04-veri-ve-veritabani.md` ile birebir alan adlarıyla) ve kopyala-yapıştır Stitch istemlerini içerir.

> **Kayıt Hedef Klasörü:** `ekranlar/`  
> **Üretilecek Dosya Adları:**  
> `ekranlar/E-01-giris.png`, `ekranlar/E-02-ana-panel.png`, `ekranlar/E-03-urun-kabul-kalite.png`, `ekranlar/E-04-oda-parti-takip.png`, `ekranlar/E-05-sevkiyat-onay.png`, `ekranlar/E-06-raporlar.png`, `ekranlar/R-01-analiz-raporu.png`

---

## 1. Ortak Tasarım Dili (Design System)

Tüm ekranların aynı ürün ailesinden çıkmış gibi tutarlı görünmesi için her Stitch isteminde aşağıdaki tasarım kuralları korunmuştur:

* **Platform ve Çözünürlük:** Masaüstü Web Uygulaması (`1440×900` px), temiz kurumsal tarım-lojistik SaaS arayüzü, açık tema (Light Mode).
* **Renk Paleti:**
  * **Birincil Marka / Sol Menü (Deep Cold Navy):** `#0F2942`
  * **Vurgu / Eylem Rengi (Ice Blue):** `#0284C7`
  * **Sayfa Arka Planı (Frost Gray):** `#F4F7FA`
  * **Kart / Panel Yüzeyi:** `#FFFFFF` (ince kenarlık `#E2E8F0`, yuvarlak köşe `8px`)
  * **Durum Rozetleri (Semantic Badges):**
    * `KABUL` / `AKTIF` / `ONAYLANDI`: Yeşil (`#16A34A` yazı, `#DCFCE7` zemin)
    * `SARTLI_KABUL` / `ONAY_BEKLIYOR` / `KISMI_SEVK`: Kehribar (`#D97706` yazı, `#FEF3C7` zemin)
    * `RED_FIRE` / `BAKIMDA` / `Sıcaklık Sapması`: Kırmızı (`#DC2626` yazı, `#FEE2E2` zemin)
* **Yazı Tipi:** `Inter` (başlıklar ve etiketler için) ve `JetBrains Mono` (parti kodları `PRT-2026-0001`, oda kodları `ODA-01`, ağırlık `kg` ve sıcaklık `°C` değerleri için).
* **Tutarlı Sol Gezinme Menüsü (240px sabit):** `E-01` ve yazdırılabilir `R-01` dışındaki tüm ekranlarda (`E-02`..`E-06`) sol tarafta aynı koyu lacivert menü yer alır:
  * Üst Logo: *Çukurova Bereket Kooperatifi — Soğuk Hava Deposu YS*
  * Menü Öğeleri: `Ana Panel (E-02)`, `Ürün Kabul & Kalite (E-03)`, `Oda & Parti Takibi (E-04)`, `Sevkiyat & Onay (E-05)`, `Raporlar (E-06)`
  * Alt Bölüm: Aktif kullanıcı adı, rol rozeti (`R1`/`R2`/`R3`) ve `Çıkış (E-01)`.

---

## 2. Ekran Tanım Kartları ve Google Stitch İstemleri

### Ekran 1: `E-01` — Sistem Girişi ve Rol Seçimi
* **Hedef Dosya:** `ekranlar/E-01-giris.png`
* **Kullanıcı Rolleri:** `R1` (Üretici/Çiftçi), `R2` (Depo ve Kalite Sorumlusu), `R3` (Kooperatif Yöneticisi)
* **Amaç:** Kullanıcıların rol bazlı kimlik doğrulama ile sisteme güvenli giriş yapmasını sağlamak (`İ-01`, `İ-08`).
* **Veri Sözlüğü Alanları:** `URETICI.uyelik_no`, `URETICI.ad_soyad`, `URETICI.aktif_mi` (R1 giriş doğrulaması); `KALITE_KONTROL.sorumlu_adi` / `SEVKIYAT.onaylayan_yonetici` (R2/R3 oturum kimliği).
* **Düğmeler ve Hedef Ekranlar:**
  * `[Sisteme Giriş Yap]` → Kimlik doğrulama başarılı ise `E-02` (Ana Panel)
  * `[Üretici Hızlı Sorgu (Üyelik No ile)]` → `R1` rolü ile `E-02` / `E-04`
  * `[Şifremi Unuttum / Destek]` → Bilgilendirme modalı

**Google Stitch Prompt (`E-01`):**
> Desktop web application login screen (1440x900) for an agricultural cooperative cold storage management system in Turkish named "Çukurova Bereket Tarım Satış Kooperatifi — Soğuk Hava Tesisi". Split-screen clean corporate SaaS layout: left panel in deep cold navy (#0F2942) with subtle geometric cold-chain motif, cooperative badge, 3 key facility stats ("8 Soğuk Oda", "2.400 Ton Kapasite", "142 Üretici Ortak") and Turkish tagline "Üründen Soğuk Odaya, Tarladan Sevkiyata Tam İzlenebilirlik". Right panel on frost gray (#F4F7FA) with a centered white login card (#FFFFFF, 8px radius): role selector tabs ("Depo / Kalite Sorumlusu (R2)", "Kooperatif Yöneticisi (R3)", "Üretici / Çiftçi (R1)"), input fields labeled "Üyelik No / Kullanıcı Kodu (uyelik_no)" with placeholder "KOOP-001", "Parola / PIN", "Beni Hatırla" checkbox, primary ice-blue button (#0284C7) "Sisteme Giriş Yap", and secondary outline link "Şifremi Unuttum / Kooperatif Destek". Typography Inter and JetBrains Mono, crisp light mode, high contrast.

---

### Ekran 2: `E-02` — Ana Panel (Gösterge Tablosu)
* **Hedef Dosya:** `ekranlar/E-02-ana-panel.png`
* **Kullanıcı Rolleri:** `R1`, `R2`, `R3` (Rol yetkisine göre hızlı işlem kartları gösterilir)
* **Amaç:** Tesisteki toplam stok, 8 soğuk odanın doluluk/sıcaklık özeti, anlık alarmlar ve onay bekleyen sevkiyatların tek ekranda izlenmesi (`İ-04`, `İ-05`, `İ-07`, `İ-09`).
* **Veri Sözlüğü Alanları:** `DEPO_ODASI` (`oda_kodu`, `oda_adi`, `hedef_sicaklik_c`, `anlik_sicaklik_c`, `kapasite_kg`, `dolu_kg`, `durum`), `URUN_PARTI` (`parti_kodu`, `urun_adi`, `kalan_kg`, `parti_durumu`), `KALITE_KONTROL` (`sonuc`, `hasar_yuzde`), `SEVKIYAT` (`sevkiyat_no`, `alici_firma`, `onay_durumu`, `planlanan_tarih`).
* **Düğmeler ve Hedef Ekranlar:**
  * `[+ Yeni Ürün Kabulü]` → `E-03`
  * `[Oda ve Parti Durumuna Git]` → `E-04`
  * `[Sevkiyatları Yönet / Onayla]` → `E-05`
  * `[Raporları Aç]` → `E-06`
  * Sol Menü `[Çıkış]` → `E-01`

**Google Stitch Prompt (`E-02`):**
> Desktop web dashboard (1440x900) in Turkish for "Çukurova Bereket Soğuk Hava Tesisi" using a clean light-mode SaaS design (#F4F7FA background, #FFFFFF cards, Inter & JetBrains Mono fonts). Fixed 240px deep cold navy (#0F2942) left sidebar with logo and navigation items: "Ana Panel (E-02)" active in #0284C7, "Ürün Kabul & Kalite (E-03)", "Oda & Parti Takibi (E-04)", "Sevkiyat & Onay (E-05)", "Raporlar (E-06)", and user badge "Kooperatif Yöneticisi (R3)" with "Çıkış" at bottom. Top bar with page title "Ana Panel — Tesis Özeti" and quick action buttons "+ Yeni Ürün Kabulü" and "Sevkiyatları Yönet". Row 1: 4 KPI summary cards: "Toplam Depo Doluluğu" (141.000 / 2.400.000 kg — %5,9), "Aktif Soğuk Oda" (7 / 8 AKTIF, 1 BAKIMDA), "Onay Bekleyen Sevkiyat" (2 Emir — ONAY_BEKLIYOR), "Aylık Fire Oranı" (%3,88 — 8.000 kg RED_FIRE). Row 2: Left 60% width 8-room compact status grid showing ODA-01 to ODA-08 with anlik_sicaklik_c vs hedef_sicaklik_c and progress bars (ODA-08 highlighted in red badge "BAKIMDA | 11.5°C"). Right 40% width panel "Kritik Uyarılar ve Onay Bekleyenler" listing temperature/maintenance alert for ODA-08, SARTLI_KABUL priority alert for PRT-2026-0006, and pending shipment SVK-2026-0005 with "İncele" button.

---

### Ekran 3: `E-03` — Ürün Kabul ve Kalite Kontrol
* **Hedef Dosya:** `ekranlar/E-03-urun-kabul-kalite.png`
* **Kullanıcı Rolü:** `R2` (Depo ve Kalite Sorumlusu)
* **Amaç:** Gelen ürünün üretici eşleşmesini yapmak, kantar tartımını kaydetmek, zorunlu kalite muayene ölçümlerini girerek `KABUL` / `SARTLI_KABUL` / `RED` kararını vermek ve uyumlu odaya atamak (`İ-01`, `İ-02`, `İ-03`, `İ-05`, `İ-06`).
* **Veri Sözlüğü Alanları:**
  * `URETICI`: `uretici_id`, `uyelik_no`, `ad_soyad`, `tc_vergi_no`, `telefon`, `koy_mahalle`, `aktif_mi`, `kayit_tarihi`
  * `URUN_PARTI`: `parti_kodu` (otomatik), `uretici_id`, `oda_id`, `urun_adi`, `urun_grubu`, `kabul_tarihi`, `son_tuketim_tarihi`, `brut_kg`, `dara_kg`, `net_kg` (hesaplanan), `kalan_kg`, `parti_durumu`
  * `KALITE_KONTROL`: `kontrol_tarihi`, `sorumlu_adi`, `ic_sicaklik_c`, `nem_yuzde`, `brix_orani`, `hasar_yuzde`, `kalite_sinifi`, `sonuc`, `aciklama`
  * `DEPO_ODASI`: `oda_id`, `oda_kodu`, `urun_grubu_uygun`, `hedef_sicaklik_c`, `kapasite_kg`, `dolu_kg`, `durum`
* **Düğmeler ve Hedef Ekranlar:**
  * `[+ Yeni Üretici Kartı]` → Üretici kayıt modalı (`URETICI` yazma)
  * `[Kalite Kararını Hesapla ve Kaydet]` → Kural kontrolü sonrası `URUN_PARTI` & `KALITE_KONTROL` kaydı; `KABUL`/`SARTLI_KABUL` ise `[Odaya Yerleştir]` → `E-04`
  * `[Red Fire Olarak Ayır]` → `RED_FIRE` kaydı (`oda_id = NULL`)
  * `[Vazgeç / Ana Panel]` → `E-02`

**Google Stitch Prompt (`E-03`):**
> Desktop web application screen (1440x900) in Turkish using the exact same #0F2942 left sidebar ("Ürün Kabul & Kalite (E-03)" active) and #F4F7FA light-mode SaaS theme. Header: "Ürün Kabul ve Kalite Kontrol (E-03)" with auto-generated monospace badge "Parti Kodu: PRT-2026-0013" and "+ Yeni Üretici Kartı" button. Two-column structured form layout: Left card "1. Üretici ve Kantar Tartımı" with searchable dropdown "Üretici (uyelik_no - ad_soyad)" showing "KOOP-001 — Ahmet Yılmaz (Karataş)", fields "Ürün Grubu (urun_grubu)" dropdown (Narenciye / Nar / Yas Sebze / Cekirdekli Meyve), "Ürün Adı (urun_adi)" ("Washington Portakal"), "Son Tüketim Tarihi (son_tuketim_tarihi)", numeric inputs "Brüt Ağırlık (brut_kg)" = "18.500", "Dara (dara_kg)" = "500", and highlighted read-only calculated box "Net Ağırlık (net_kg): 18.000 kg". Right card "2. Zorunlu Kalite Muayenesi (KALITE_KONTROL)" with inputs "İç Sıcaklık (ic_sicaklik_c °C)" = "16.5", "Nem (nem_yuzde %)" = "88.0", "Brix Oranı (brix_orani)" = "11.4", "Hasar Yüzdesi (hasar_yuzde %)" = "3.2", "Kalite Sınıfı (kalite_sinifi)" selector (A / B / C / RED), live rule banner in green "Otomatik Karar: KABUL (Hasar <= %5, İç Sıcaklık <= 22°C)", textarea "Açıklama (aciklama)", and "Hedef Soğuk Oda Seçimi (oda_id)" dropdown showing "ODA-01 — Narenciye Soğuk Odası 1 (Boş: 315.000 kg | +4.0°C)". Bottom action bar with primary blue button "Kabul Et ve Odaya Yerleştir" and secondary red outline button "RED_FIRE Olarak Ayır".

---

### Ekran 4: `E-04` — Oda Durumu ve Üretici Parti Takibi
* **Hedef Dosya:** `ekranlar/E-04-oda-parti-takip.png`
* **Kullanıcı Rolleri:** `R1` (yalnızca kendi partilerini görür), `R2` (oda sıcaklığı/durumu günceller, bekleyen partiyi odaya atar), `R3` (tümünü izler)
* **Amaç:** 8 soğuk hava odasının sıcaklık, nem, doluluk ve durum kartlarını izlemek; partilerin oda dağılımını ve üreticinin kendi teslim ettiği partilerin kalite/stok durumunu şeffaf biçimde sorgulamak (`İ-04`, `İ-05`, `İ-08`, `İ-10`).
* **Veri Sözlüğü Alanları:**
  * `DEPO_ODASI`: `oda_id`, `oda_kodu`, `oda_adi`, `urun_grubu_uygun`, `hedef_sicaklik_c`, `anlik_sicaklik_c`, `hedef_nem_yuzde`, `kapasite_kg`, `dolu_kg`, `durum`
  * `URUN_PARTI`: `parti_kodu`, `urun_adi`, `urun_grubu`, `kabul_tarihi`, `son_tuketim_tarihi`, `net_kg`, `kalan_kg`, `parti_durumu`
  * `KALITE_KONTROL`: `kalite_sinifi`, `sonuc`, `hasar_yuzde`, `brix_orani`, `ic_sicaklik_c`, `aciklama`
  * `URETICI`: `uyelik_no`, `ad_soyad`, `koy_mahalle`
* **Düğmeler ve Hedef Ekranlar:**
  * `[Oda Sıcaklık / Durum Güncelle]` → Satır içi güncelleme modalı (`DEPO_ODASI` güncelleme, `R2`)
  * `[Sevkiyata Ekle (FEFO)]` → `E-05`
  * `[Yeni Kabul Başlat]` → `E-03`
  * `[Ana Panele Dön]` → `E-02`

**Google Stitch Prompt (`E-04`):**
> Desktop web screen (1440x900) in Turkish with the same #0F2942 left sidebar ("Oda & Parti Takibi (E-04)" active) and #F4F7FA background. Header: "Soğuk Oda Durumu ve Üretici Parti Takibi (E-04)" with search bar "Parti Kodu veya Üretici Ara (PRT-...)" and filter chips "Tümü", "AKTIF", "BAKIMDA", "SARTLI_KABUL". Top section: 4x2 grid of 8 cold room cards (ODA-01 to ODA-08); each card shows oda_kodu in monospace, oda_adi, urun_grubu_uygun tag, anlik_sicaklik_c vs hedef_sicaklik_c, hedef_nem_yuzde, capacity progress bar (dolu_kg / kapasite_kg), and status badge (green AKTIF for ODA-01..07, red BAKIMDA with warning icon for ODA-08 at 11.5°C). Bottom section: clean data table "Parti ve Üretici Stok Listesi" with columns "Parti Kodu (parti_kodu)", "Üretici (uyelik_no - ad_soyad)", "Ürün (urun_adi)", "Oda (oda_kodu)", "Kalite (kalite_sinifi / sonuc)", "Net / Kalan (net_kg / kalan_kg)", "STT (son_tuketim_tarihi)", "Durum (parti_durumu)", and action button "Sevke Gönder". Include realistic rows: PRT-2026-0001 (Ahmet Yılmaz, Washington Portakal, ODA-01, A / KABUL, 18.000 / 12.000 kg, KISMI_SEVK), PRT-2026-0006 (Hakan Çelik, Salkım Domates, ODA-05, C / SARTLI_KABUL amber badge, 12.000 / 7.000 kg), PRT-2026-0003 (Mehmet Kaya, Enterdonat Limon, YOK, RED_FIRE red badge, 8.000 / 0 kg).

---

### Ekran 5: `E-05` — Sevkiyat Oluşturma ve Onay
* **Hedef Dosya:** `ekranlar/E-05-sevkiyat-onay.png`
* **Kullanıcı Rolleri:** `R2` (sevkiyat emri ve kalemlerini oluşturur), `R3` (sevkiyatı onaylar/reddeder ve çıkışı yetkilendirir)
* **Amaç:** Birden fazla partiyi tek sevkiyat emrinde birleştirmek, `SARTLI_KABUL` ve son tüketim tarihi (FEFO) önceliğine göre kalem seçmek, yönetici onayı ile stoktan düşerek çıkış gerçekleştirmek (`İ-06`, `İ-07`, `İ-10`).
* **Veri Sözlüğü Alanları:**
  * `SEVKIYAT`: `sevkiyat_id`, `sevkiyat_no`, `alici_firma`, `arac_plaka`, `hedef_sicaklik_c`, `planlanan_tarih`, `cikis_tarihi`, `onay_durumu`, `olusturan_sorumlu`, `onaylayan_yonetici`
  * `SEVKIYAT_KALEMI`: `kalem_id`, `sevkiyat_id`, `parti_id`, `sevk_kg`, `birim_fiyat_tl`, `kalem_notu`
  * `URUN_PARTI`: `parti_kodu`, `urun_adi`, `son_tuketim_tarihi`, `kalan_kg`, `parti_durumu`
  * `DEPO_ODASI`: `oda_kodu`, `dolu_kg`
  * `KALITE_KONTROL`: `sonuc`, `kalite_sinifi`
* **Düğmeler ve Hedef Ekranlar:**
  * `[+ Kalem Ekle (FEFO Sıralı)]` → Uygun partilerden miktar ekleme (`SEVKIYAT_KALEMI` yazma)
  * `[Onaya Gönder]` → `onay_durumu = 'ONAY_BEKLIYOR'`
  * `[Yönetici Onayı Ver (ONAYLANDI)]` (`R3`) → Onay kaydı
  * `[Sevkiyat Çıkışını Tamamla (SEVK_EDILDI)]` → Stok düşümü (`kalan_kg` & `dolu_kg`)
  * `[İptal Et]` → `onay_durumu = 'IPTAL'`
  * `[Oda Stoklarına Dön]` → `E-04`

**Google Stitch Prompt (`E-05`):**
> Desktop web screen (1440x900) in Turkish with the same #0F2942 left sidebar ("Sevkiyat & Onay (E-05)" active) and #F4F7FA background. Header: "Sevkiyat Oluşturma ve Yönetici Onayı (E-05)" with monospace tag "SVK-2026-0005" and amber status pill "ONAY_BEKLIYOR". Split layout: Left top card "Sevkiyat Emri Bilgileri (SEVKIYAT)" with fields "Alıcı Firma (alici_firma)": "Anadolu Tarım Market", "Araç Plakası (arac_plaka)": "01 ÇBK 412", "Taşıma Hedef Sıcaklığı (hedef_sicaklik_c)": "4.0 °C", "Planlanan Tarih (planlanan_tarih)": "2026-12-20", "Oluşturan (olusturan_sorumlu)": "Ahmet Karahan", "Onaylayan Yönetici (onaylayan_yonetici)": "Bekliyor". Left bottom card "FEFO & Şartlı Kabul Öncelikli Stok Havuzu" showing PRT-2026-0006 (Salkım Domates, ODA-05, amber badge "1-ÖNCELİKLİ SARTLI_KABUL", Kalan: 7.000 kg, STT: 2026-12-28) and PRT-2026-0005 (Hicaz Nar, ODA-04, amber badge "1-ÖNCELİKLİ SARTLI_KABUL", Kalan: 3.000 kg) with "+ Kaleme Ekle" buttons. Right panel "Sevkiyat Kalemleri (SEVKIYAT_KALEMI)" table listing selected parts with editable "Sevk Miktarı (sevk_kg)", "Birim Fiyat (birim_fiyat_tl)", "Kalem Tutarı", total summary box ("Toplam Sevk: 10.000 kg | Toplam Tutar: 315.000,00 TL"), and manager action buttons: green "Onayla (ONAYLANDI)", blue "Çıkışı Tamamla (SEVK_EDILDI)", and red outline "İptal Et".

---

### Ekran 6: `E-06` — Doluluk, Kalite ve Fire Raporları
* **Hedef Dosya:** `ekranlar/E-06-raporlar.png`
* **Kullanıcı Rolü:** `R3` (Kooperatif Yöneticisi)
* **Amaç:** Tarih aralığı, ürün grubu ve oda bazlı filtrelerle doluluk, sıcaklık sapması, kalite dağılımı ve aylık fire oranlarını analiz etmek ve `R-01` çıktısını üretmek (`İ-09`, `İ-10`).
* **Veri Sözlüğü Alanları:** `DEPO_ODASI` (`oda_kodu`, `oda_adi`, `urun_grubu_uygun`, `hedef_sicaklik_c`, `anlik_sicaklik_c`, `kapasite_kg`, `dolu_kg`, `durum`), `URUN_PARTI` (`urun_grubu`, `net_kg`, `kalan_kg`, `parti_durumu`, `kabul_tarihi`), `KALITE_KONTROL` (`sonuc`, `kalite_sinifi`, `hasar_yuzde`), `URETICI` (`uyelik_no`, `ad_soyad`, `koy_mahalle`), `SEVKIYAT` (`sevkiyat_no`, `onay_durumu`), `SEVKIYAT_KALEMI` (`sevk_kg`, `birim_fiyat_tl`).
* **Düğmeler ve Hedef Ekranlar:**
  * `[Filtrele / Sorgula]` → Tablo ve grafikleri yeniler
  * `[R-01 Yönetici Raporu Oluştur / PDF]` → `R-01`
  * `[Ana Panele Dön]` → `E-02`

**Google Stitch Prompt (`E-06`):**
> Desktop web analytics screen (1440x900) in Turkish with the same #0F2942 left sidebar ("Raporlar (E-06)" active) and #F4F7FA background. Header: "Doluluk, Kalite ve Fire Raporları (E-06)" with primary blue button "R-01 Analiz Raporu Üret / PDF". Filter bar card with dropdowns "Ürün Grubu (urun_grubu)": "Tümü", "Oda (oda_kodu)": "Tümü", "Tarih Aralığı": "01.12.2026 - 20.12.2026", and button "Sorgula". Row 1: Two side-by-side chart cards: Left "Oda Bazlı Doluluk ve Kapasite Kullanımı (Çubuk Grafik)" showing ODA-01 (%10), ODA-03 (%8,67), ODA-02 (%8,57), ODA-07 (%6), ODA-04 (%5), ODA-06 (%4), ODA-05 (%2,8), ODA-08 (%0 BAKIMDA); Right "Kalite Kararı ve Fire Dağılımı (Pasta Grafik)" showing Tam Kabul (%76,2), Şartlı Kabul (%13,1), Red / Fire (%3,88 - 8.000 kg), Beklemede (%6,82). Row 2: Tabbed summary table ("Oda Doluluk Özeti" / "Ürün Grubu Fire Analizi" / "Üretici Stok Özeti") displaying exact metrics: Narenciye 115.000 kg / %6,96 fire, Nar 51.000 kg / %0 fire, Yaş Sebze 22.000 kg / %0 fire, Çekirdekli Meyve 18.000 kg / %0 fire.

---

### Rapor Ekranı: `R-01` — Oda Doluluk, Kalite ve Fire Analiz Raporu (Çizelge 7.2)
* **Hedef Dosya:** `ekranlar/R-01-analiz-raporu.png`
* **Kullanıcı Rolü:** `R3` (Kooperatif Yöneticisi)
* **Amaç:** `E-06` ekranından üretilen, haftalık/aylık yönetim kurulu toplantılarında kullanılan yazdırılabilir A4 özet ve istisna raporu (`İ-09`, `İ-10`).
* **Veri Sözlüğü Alanları:** Sorgu 1 ve Sorgu 2 (`veritabani/03-sorgular.sql`) alanlarının tamamı (`oda_kodu`, `oda_adi`, `urun_grubu_uygun`, `durum`, `hedef_sicaklik_c`, `anlik_sicaklik_c`, `kapasite_kg`, `dolu_kg`, `urun_grubu`, `net_kg`, `sonuc`, `hasar_yuzde`, `parti_durumu` + özet `URETICI` / `SEVKIYAT` / `SEVKIYAT_KALEMI` toplamları).
* **Düğmeler ve Hedef Ekranlar:**
  * `[PDF İndir / Yazdır]` → Tarayıcı yazdırma / PDF çıktısı
  * `[Rapor Ekranına Dön]` → `E-06`

**Google Stitch Prompt (`R-01`):**
> Clean print-ready A4 executive report preview screen (1440x900) in Turkish for "Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi" on a soft gray viewer background (#E2E8F0) with a top toolbar ("R-01 Önizleme", "Rapor Ekranına Dön (E-06)", primary blue button "PDF İndir / Yazdır"). Centered white A4 paper sheet containing: Formal cooperative header with report code "R-01", title "Oda Doluluk, Sıcaklık İstisnası, Kalite ve Fire Analiz Raporu", date "20.12.2026", prepared for "Kooperatif Yöneticisi (R3)". Top KPI strip: "Toplam Kabul: 206.000 kg", "Aktif Depo Stoğu: 141.000 kg", "Sevk Edilen: 43.000 kg", "Red / Fire: 8.000 kg (%3,88)". Section 1 Table "Bölüm A: Soğuk Oda Doluluk ve Sıcaklık Sapmaları" showing ODA-01 through ODA-08 with exception highlight in light red on ODA-08 (BAKIMDA, Sapma: +11.0°C). Section 2 "Bölüm B: Ürün Grubu Bazlı Kalite ve Fire Dağılımı" with compact horizontal bar chart + table for Narenciye (%6,96 fire), Nar, Yaş Sebze, Çekirdekli Meyve. Footer with signature block "Kooperatif Yöneticisi Onayı" and page number "Sayfa 1 / 1".
