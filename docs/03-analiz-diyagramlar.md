# Aşama 2.2: İş Mantığı ve Analiz Diyagramları

Bu bölümde **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** için sistemin işlevsel ayrıştırılması, veri akışları, süreç algoritması, karar tablosu, yapısal İngilizce kuralları ve seçmeli analiz diyagramları (RAD, Belge Akış ve UML Sınıf Diyagramı) Prof. Dr. Oya H. Yüregir'in *Yönetim Bilişim Sistemleri Analiz ve Tasarım* kitabındaki yöntem ve gösterim kurallarına uygun olarak sunulmuştur.

---

## 2.2 İş Fonksiyonları Ayrıştırma Diyagramı (İFAD)

![Şekil 2.1: İş Fonksiyonları Ayrıştırma Diyagramı (İFAD)](../diyagramlar/02-ifad.png)

*Şekil 2.1: Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi İş Fonksiyonları Ayrıştırma Diyagramı (Kaynak: `diyagramlar/02-ifad.mmd`).*

**Diyagram Açıklaması:** İş Fonksiyonları Ayrıştırma Diyagramı (İFAD), sistemin kök düzeyinden (`0.0`) başlayarak dört ana iş fonksiyonunu (`1.0 Ürün Kabul ve Kalite Kontrol`, `2.0 Soğuk Oda Yerleştirme ve Stok İzleme`, `3.0 Sevkiyat Planlama ve Çıkış`, `4.0 Doluluk, Kalite ve Fire Raporlama`) ve bunların alt kırılımlarını en az üç düzeyde hiyerarşik olarak göstermektedir. Diyagram, tesisteki kantar tartımı, kalite muayenesi, oda kapasite/sıcaklık kontrolü, FEFO öncelikli sevkiyat ve yönetsel raporlama faaliyetlerinin sınırlarını netleştirerek sonraki veri akış diyagramlarına temel oluşturur. Bu diyagram **`İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09` ve `İ-10`** numaralı ihtiyaçların tamamının işlevsel karşılığını kapsamaktadır.

---

## 2.3 Bağlam Veri Akış Diyagramı (0. Düzey VAD)

![Şekil 2.2: Bağlam Veri Akış Diyagramı (0. Düzey VAD)](../diyagramlar/03-vad-baglam.png)

*Şekil 2.2: Sistemin Çevresiyle Olan Giriş ve Çıkış Akışlarını Gösteren 0. Düzey Bağlam Diyagramı (Kaynak: `diyagramlar/03-vad-baglam.mmd`).*

**Diyagram Açıklaması:** 0. Düzey Bağlam Veri Akış Diyagramı, `S0: Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi`ni tek bir merkezi süreç olarak konumlandırmakta ve sistemin üç dış varlıkla (`E1: Üretici (Çiftçi)`, `E2: Depo ve Kalite Sorumlusu`, `E3: Kooperatif Yöneticisi`) kurduğu tüm veri alışverişini özetlemektedir. Sisteme giren 7 temel veri akışı ile sistemden dış varlıklara iletilen 6 çıktı akışı açıkça tanımlanarak sistem kapsamı sınırlandırılmıştır. Bu diyagram **`İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-07`, `İ-08`, `İ-09` ve `İ-10`** numaralı ihtiyaçların sistem sınırındaki bilgi alışverişini karşılamaktadır.

| Dış Varlık Kodu | Dış Varlık Adı | Sisteme Giriş Akışları (`-> S0`) | Sistemden Çıkış Akışları (`S0 ->`) |
| :--- | :--- | :--- | :--- |
| **E1** | Üretici (Çiftçi) | 1. Ürün Teslim ve Üretici Bilgisi<br>2. Parti Durum Sorgusu | 1. Parti Kabul ve Kalite Sonuç Belgesi<br>2. Üretici Stok ve Oda Durum Bilgisi |
| **E2** | Depo ve Kalite Sorumlusu | 3. Kantar Tartım ve Kalite Ölçüm Verisi<br>4. Oda Atama ve Sıcaklık Güncelleme Verisi<br>5. Sevkiyat Talebi ve Kalem Bilgisi | 3. Oda Kapasite ve Sıcaklık Uyarı Bildirimi<br>4. Sevkiyat Emri ve Çıkış İrsaliyesi |
| **E3** | Kooperatif Yöneticisi | 6. Sevkiyat Onay / Red Kararı<br>7. Rapor Filtre ve Dönem Talebi | 5. Onay Bekleyen Sevkiyat Özeti<br>6. Doluluk, Kalite ve Fire Analiz Raporu |

*Tablo 2.4: 0. Düzey Bağlam Diyagramı Dış Varlıklar ve Giriş/Çıkış Veri Akışları Özeti.*

---

## 2.4 Birinci Düzey Veri Akış Diyagramı (1. Düzey VAD)

![Şekil 2.3: 1. Düzey Veri Akış Diyagramı (1. Düzey VAD)](../diyagramlar/04-vad-duzey1.png)

*Şekil 2.3: Dört Ana Süreç ve D1–D6 Veri Depolarını Gösteren 1. Düzey Veri Akış Diyagramı (Kaynak: `diyagramlar/04-vad-duzey1.mmd`).*

**Diyagram Açıklaması:** 1. Düzey Veri Akış Diyagramı, Bağlam Diyagramındaki `S0` sistemini İFAD ile birebir uyumlu dört ana sürece (`1.0`, `2.0`, `3.0`, `4.0`) ayrıştırmakta ve bu süreçlerin `D1..D6` veri depolarıyla olan okuma/yazma ilişkilerini göstermektedir. Diyagramda karar kutusu veya kontrol döngüsü kullanılmamış, iki dış varlık ya da iki veri deposu arasında doğrudan bağlantı kurulmamıştır. Bu diyagram **`İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09` ve `İ-10`** numaralı tüm işlevsel ve veri izlenebilirliği ihtiyaçlarını karşılamaktadır.

### Tutarlılık ve Denge Kontrolü Notları

1. **Bağlam – 1. Düzey VAD Denge Kuralı Doğrulaması:** 0. Düzey Bağlam Diyagramında dış varlıklardan sisteme giren **7 akış** ve sistemden dış varlıklara çıkan **6 akış**, 1. Düzey VAD'da hiçbir eksiltme, ekleme veya isim değişikliği olmaksızın birebir korunmuştur (Tablo 2.5).
2. **VAD Süreçleri – İFAD Eşlemesi:** 1. Düzey VAD'daki süreç numaraları ve adları (`1.0`, `2.0`, `3.0`, `4.0`), Şekil 2.1'deki İFAD'ın 1. düzey fonksiyonlarıyla %100 aynıdır (Tablo 2.6).
3. **VAD Veri Depoları – VİD Varlıkları Eşlemesi:** 1. Düzey VAD'da yer alan `D1..D6` veri depolarının tamamı, Veritabanı ve Veri Sözlüğü bölümündeki 6 ilişkisel tabloyla birebir eşleşmektedir (Tablo 2.7).
4. **Yapısal Kural Kontrolü:** Diyagramda hiçbir karar sembolü (`if/else` eşkenar dörtgeni) veya kontrol döngüsü yoktur; veri depolarına yalnızca süreçler aracılığıyla erişilmektedir ve hiçbir veri deposu yalnızca yazılan ("kara delik") veya yalnızca okunan ("mucize") durumda değildir (`D1`–`D6` arası tüm depolar hem okunmakta hem güncellenmektedir).

| Yön | Akış Adı (Bağlam ve 1. Düzeyde Birebir Aynı) | Dış Varlık | Bağlam (0. Düzey) | 1. Düzey VAD Süreci |
| :--- | :--- | :--- | :--- | :--- |
| Giriş | Ürün Teslim ve Üretici Bilgisi | `E1` -> Sistem | `E1 -> S0` | `E1 -> 1.0` |
| Giriş | Kantar Tartım ve Kalite Ölçüm Verisi | `E2` -> Sistem | `E2 -> S0` | `E2 -> 1.0` |
| Çıkış | Parti Kabul ve Kalite Sonuç Belgesi | Sistem -> `E1` | `S0 -> E1` | `1.0 -> E1` |
| Giriş | Oda Atama ve Sıcaklık Güncelleme Verisi | `E2` -> Sistem | `E2 -> S0` | `E2 -> 2.0` |
| Giriş | Parti Durum Sorgusu | `E1` -> Sistem | `E1 -> S0` | `E1 -> 2.0` |
| Çıkış | Üretici Stok ve Oda Durum Bilgisi | Sistem -> `E1` | `S0 -> E1` | `2.0 -> E1` |
| Çıkış | Oda Kapasite ve Sıcaklık Uyarı Bildirimi | Sistem -> `E2` | `S0 -> E2` | `2.0 -> E2` |
| Giriş | Sevkiyat Talebi ve Kalem Bilgisi | `E2` -> Sistem | `E2 -> S0` | `E2 -> 3.0` |
| Giriş | Sevkiyat Onay / Red Kararı | `E3` -> Sistem | `E3 -> S0` | `E3 -> 3.0` |
| Çıkış | Sevkiyat Emri ve Çıkış İrsaliyesi | Sistem -> `E2` | `S0 -> E2` | `3.0 -> E2` |
| Çıkış | Onay Bekleyen Sevkiyat Özeti | Sistem -> `E3` | `S0 -> E3` | `3.0 -> E3` |
| Giriş | Rapor Filtre ve Dönem Talebi | `E3` -> Sistem | `E3 -> S0` | `E3 -> 4.0` |
| Çıkış | Doluluk, Kalite ve Fire Analiz Raporu | Sistem -> `E3` | `S0 -> E3` | `4.0 -> E3` |

*Tablo 2.5: 0. Düzey Bağlam Diyagramı ile 1. Düzey VAD Denge Kontrol Tablosu (7 Giriş + 6 Çıkış = %100 Birebir Eşleşme).*

| İFAD 1. Düzey Fonksiyonu | 1. Düzey VAD Süreci | Kullanılan Veri Depoları | İlgili İhtiyaç Kodları |
| :--- | :--- | :--- | :--- |
| `1.0 Ürün Kabul ve Kalite Kontrol` | `1.0 Ürün Kabul ve Kalite Kontrol` | `D1`, `D3`, `D4` | `İ-01`, `İ-02`, `İ-03`, `İ-06`, `İ-10` |
| `2.0 Soğuk Oda Yerleştirme ve Stok İzleme` | `2.0 Soğuk Oda Yerleştirme ve Stok İzleme` | `D2`, `D3`, `D4` | `İ-04`, `İ-05`, `İ-06`, `İ-08`, `İ-10` |
| `3.0 Sevkiyat Planlama ve Çıkış` | `3.0 Sevkiyat Planlama ve Çıkış` | `D2`, `D3`, `D5`, `D6` | `İ-06`, `İ-07`, `İ-10` |
| `4.0 Doluluk, Kalite ve Fire Raporlama` | `4.0 Doluluk, Kalite ve Fire Raporlama` | `D1`, `D2`, `D3`, `D4`, `D5`, `D6` | `İ-09`, `İ-10` |

*Tablo 2.6: İFAD Fonksiyonları ile 1. Düzey VAD Süreçleri Eşleme Tablosu.*

| VAD Depo Kodu | VAD Veri Deposu Adı | VİD Tablo (Varlık) Adı | İlişkili Süreçler (Yazma / Okuma) |
| :--- | :--- | :--- | :--- |
| **D1** | `URETICI` | `URETICI` | Yazma: `1.0` / Okuma: `1.0`, `4.0` |
| **D2** | `DEPO_ODASI` | `DEPO_ODASI` | Yazma: `2.0`, `3.0` / Okuma: `2.0`, `3.0`, `4.0` |
| **D3** | `URUN_PARTI` | `URUN_PARTI` | Yazma: `1.0`, `2.0`, `3.0` / Okuma: `2.0`, `3.0`, `4.0` |
| **D4** | `KALITE_KONTROL` | `KALITE_KONTROL` | Yazma: `1.0` / Okuma: `2.0`, `4.0` |
| **D5** | `SEVKIYAT` | `SEVKIYAT` | Yazma: `3.0` / Okuma: `3.0`, `4.0` |
| **D6** | `SEVKIYAT_KALEMI` | `SEVKIYAT_KALEMI` | Yazma: `3.0` / Okuma: `3.0`, `4.0` |

*Tablo 2.7: VAD Veri Depoları (D1..D6) ile VİD Varlıkları Eşleme Tablosu.*

---

## 2.5 Süreç Akış Çizelgesi (Ürün Kabul, Kalite Kontrol ve Soğuk Odaya Yerleştirme)

![Şekil 2.4: Ürün Kabul, Kalite Kontrol ve Soğuk Odaya Yerleştirme Akış Çizelgesi](../diyagramlar/06-akis-cizelgesi.png)

*Şekil 2.4: En Kritik Operasyonel Süreç Olan Ürün Kabul, Kalite Kontrol ve Soğuk Odaya Yerleştirme Akış Çizelgesi (Kaynak: `diyagramlar/06-akis-cizelgesi.mmd`).*

**Diyagram Açıklaması:** Akış çizelgesi, üreticiden gelen bir ürün partisinin kapı kantarında tartılmasından kalite kontrol eşiklerinin değerlendirilmesine ve uygun soğuk odaya atanmasına kadar olan adım adım algoritmayı modellemektedir. Çizelgede üretici kaydı kontrolü, ağır hasar/yüksek sıcaklık kaynaklı red (`hasar_yuzde > 15.0` veya `ic_sicaklik_c > 22.0`), şartlı kabul (`5.0 < hasar_yuzde <= 15.0`), oda aktiflik/ürün grubu uyumu ve kapasite sınırı (`dolu_kg + net_kg <= kapasite_kg`) olmak üzere altı karar noktası yer almaktadır. Bu diyagram **`İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06` ve `İ-10`** numaralı ihtiyaçların algoritma düzeyindeki işleyişini karşılamaktadır.

---

## 2.6 Karar Tablosu (Zorunlu — Kitap Şekil 6.18 Formatı)

Sistemin en kritik iş kuralı kümesi olan **"Ürün Kabul, Kalite Değerlendirmesi ve Soğuk Odaya Yerleştirme Kararı"** için 3 koşullu ($2^3 = 8$ kural sütunlu) karar tablosu Tablo 2.8'de hazırlanmıştır. Koşul satırlarında **E** (*Evet*) ve **H** (*Hayır*), eylem satırlarında ise seçilen işlemler **X** ile işaretlenmiştir.

| Koşul / Eylem Adı | K1 | K2 | K3 | K4 | K5 | K6 | K7 | K8 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **KOŞULLAR** | | | | | | | | |
| **C1:** Hasar Oranı $\le \%15{,}0$ VE İç Sıcaklık $\le 22{,}0^\circ\text{C}$ mi? | E | E | E | E | H | H | H | H |
| **C2:** Hasar Oranı $\le \%5{,}0$ mı? | E | E | H | H | E | E | H | H |
| **C3:** Uygun Aktif Oda (`durum='AKTIF'`, grup uyumlu) VE Yeterli Kapasite (`dolu_kg + net_kg <= kapasite_kg`) Var mı? | E | H | E | H | E | H | E | H |
| **EYLEMLER** | | | | | | | | |
| **A1:** `KALITE_KONTROL.sonuc = 'KABUL'` (Sınıf A/B) kaydet | X | X | | | | | | |
| **A2:** `KALITE_KONTROL.sonuc = 'SARTLI_KABUL'` (Sınıf C) kaydet ve öncelikli sevk işaretle | | | X | X | | | | |
| **A3:** `KALITE_KONTROL.sonuc = 'RED'` (Sınıf RED) kaydet | | | | | X | X | X | X |
| **A4:** Partiyi odaya yerleştir (`oda_id` ata, `parti_durumu = 'DEPODA'`, `dolu_kg += net_kg`) | X | | X | | | | | |
| **A5:** Partiyi `BEKLEMEDE` (`oda_id = NULL`) tut ve depo sorumlusuna oda/kapasite uyarısı ver | | X | | X | | | | |
| **A6:** Partiyi `RED_FIRE` (`oda_id = NULL`) işaretle ve soğuk odaya girişini engelle | | | | | X | X | X | X |
| **A7:** Üreticiye Kabul/Oda veya Red Sonuç Belgesi üret | X | X | X | X | X | X | X | X |

*Tablo 2.8 (Kitap Şekil 6.18 formatı): Ürün Kabul, Kalite Kontrol ve Oda Yerleştirme Karar Tablosu ($2^3 = 8$ kural).*

**Karar Tablosu Notu:** `K5` ve `K6` sütunları mantıksal olarak geçerlidir; çünkü hasar oranı düşük (`<= %5,0`) olsa bile ürünün iç sıcaklığı `> 22,0°C` ölçüldüğünde `C1 = H` gerçekleşir ve soğuk zincir riski nedeniyle parti doğrudan `RED_FIRE` statüsüne alınır. `K5`–`K8` sütunlarında `C1 = H` baskın koşul olduğu için aynı red eylemleri (`A3`, `A6`, `A7`) tetiklenmektedir; bu tablo doğrudan `İ-03`, `İ-04`, `İ-05` ve `İ-06` ihtiyaçlarını ve Veritabanı Test Spesifikasyonundaki test senaryolarını belirler.

---

## 2.7 Yapısal İngilizce (Structured English — Seçmeli Ek Puan, Kitap 6.4.14)

Kritik iş kurallarının belirsizlikten arındırılmış programatik mantığı Kitap 6.4.14'teki standart anahtar sözcükler (`START`, `READ`, `COMPUTE`, `IF ... THEN ... ELSE ... END IF`, `WRITE`, `STOP`) kullanılarak aşağıda ifade edilmiştir.

### Kural Seti A: Ürün Kabul, Kalite Kontrol ve Soğuk Odaya Yerleştirme (Süreç 1.0 & 2.0)

```text
START
  READ uretici_id, urun_adi, urun_grubu, brut_kg, dara_kg, son_tuketim_tarihi
  COMPUTE net_kg = brut_kg - dara_kg
  COMPUTE kalan_kg = net_kg
  WRITE URUN_PARTI (parti_durumu = 'BEKLEMEDE', oda_id = NULL)

  READ ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde

  IF (hasar_yuzde > 15.0) OR (ic_sicaklik_c > 22.0) THEN
    SET kalite_sinifi = 'RED'
    SET sonuc = 'RED'
    WRITE KALITE_KONTROL (kalite_sinifi, sonuc)
    UPDATE URUN_PARTI (parti_durumu = 'RED_FIRE', oda_id = NULL)
    WRITE 'Parti Red Belgesi -> E1'
  ELSE
    IF (hasar_yuzde > 5.0) AND (hasar_yuzde <= 15.0) THEN
      SET kalite_sinifi = 'C'
      SET sonuc = 'SARTLI_KABUL'
      SET aciklama = 'Oncelikli Sevk (FEFO)'
    ELSE
      SET kalite_sinifi = 'A'
      SET sonuc = 'KABUL'
    END IF
    WRITE KALITE_KONTROL (kalite_sinifi, sonuc)

    READ DEPO_ODASI (oda_id, urun_grubu_uygun, kapasite_kg, dolu_kg, durum)
    IF (durum = 'AKTIF') AND (urun_grubu_uygun = urun_grubu) AND (dolu_kg + net_kg <= kapasite_kg) THEN
      COMPUTE yeni_dolu_kg = dolu_kg + net_kg
      UPDATE URUN_PARTI (oda_id = secilen_oda_id, parti_durumu = 'DEPODA', kalan_kg = net_kg)
      UPDATE DEPO_ODASI (dolu_kg = yeni_dolu_kg)
      WRITE 'Kabul ve Oda Yerlesim Belgesi -> E1'
    ELSE
      UPDATE URUN_PARTI (parti_durumu = 'BEKLEMEDE', oda_id = NULL)
      WRITE 'Uygun Oda veya Kapasite Yetersiz Uyarisi -> E2'
    END IF
  END IF
STOP
```

### Kural Seti B: Sevkiyat Onayı ve Stok Düşümü (Süreç 3.0)

```text
START
  READ sevkiyat_id, onay_durumu, sevkiyat_kalemleri[]
  IF (onay_durumu = 'ONAYLANDI') THEN
    FOR EACH kalem IN sevkiyat_kalemleri
      READ URUN_PARTI (kalan_kg, oda_id)
      IF (kalan_kg >= kalem.sevk_kg) THEN
        COMPUTE yeni_kalan_kg = kalan_kg - kalem.sevk_kg
        COMPUTE yeni_dolu_kg = DEPO_ODASI.dolu_kg - kalem.sevk_kg
        IF (yeni_kalan_kg = 0) THEN
          SET yeni_parti_durumu = 'TUKENDI'
        ELSE
          SET yeni_parti_durumu = 'KISMI_SEVK'
        END IF
        UPDATE URUN_PARTI (kalan_kg = yeni_kalan_kg, parti_durumu = yeni_parti_durumu)
        UPDATE DEPO_ODASI (dolu_kg = yeni_dolu_kg)
      ELSE
        WRITE 'Yetersiz Parti Stoku Hatasi -> E2'
        STOP
      END IF
    END FOR
    UPDATE SEVKIYAT (onay_durumu = 'SEVK_EDILDI', cikis_tarihi = CURRENT_TIMESTAMP)
    WRITE 'Cikis Irsaliyesi -> E2'
  ELSE
    WRITE 'Yonetici Onayi Bekleniyor veya Reddedildi -> E2'
  END IF
STOP
```

---

## 2.8 Ek Analiz Diyagramları (Seçmeli Ek Puan)

### 2.8.1 Rol Aktivite Diyagramı (RAD — Kitap 6.4.5 Şekil 6.8)

![Şekil 2.5: Rol Aktivite Diyagramı (RAD)](../drawio/rad-diyagrami.png)

*Şekil 2.5: Üç Sistem Rolü Arasındaki Görev ve Etkileşimleri Gösteren Rol Aktivite Diyagramı (Kaynak: `drawio/rad-diyagrami.drawio`).*

**Diyagram Açıklaması:** Rol Aktivite Diyagramı (RAD), sistemdeki üç kullanıcı rolünün (`R1: Üretici`, `R2: Depo ve Kalite Sorumlusu`, `R3: Kooperatif Yöneticisi`) sorumluluk kulvarlarını ve roller arası eşzamanlı etkileşim noktalarını (ürün teslimi, kabul/red bildirimi, oda bilgisi paylaşımı, sevkiyat onay talebi ve onay kararı) göstermektedir. Diyagram, özellikle kalite reddi sonrası erken çıkış ve yönetici onayına bağlı sevkiyat çıkışının kimler arasında hangi sırayla tetiklendiğini netleştirir. Bu diyagram **`İ-02`, `İ-03`, `İ-06`, `İ-07`, `İ-08` ve `İ-09`** numaralı ihtiyaçların rol bazlı iş birliğini karşılamaktadır.

### 2.8.2 Belge Akış Diyagramı (Kitap 6.4.6 Şekil 6.9)

![Şekil 2.6: Belge Akış Diyagramı](../drawio/belge-akis-diyagrami.png)

*Şekil 2.6: Fiziksel ve Dijital Belgelerin Birimler Arası Dolaşımını Gösteren Belge Akış Diyagramı (Kaynak: `drawio/belge-akis-diyagrami.drawio`).*

**Diyagram Açıklaması:** Belge Akış Diyagramı, kooperatif tesisindeki dört operasyonel birim (`Üretici`, `Kantar ve Kabul Birimi`, `Kalite Kontrol ve Soğuk Oda`, `Kooperatif Yöneticisi`) arasında üretilen ve iletilen belgelerin (Ürün Teslim Beyanı, Kantar Tartım Fişi, Kalite Muayene Formu, Kabul/Red Belgesi, Oda Yerleşim Kartı, FEFO Sevkiyat Talebi, Onaylı Çıkış İrsaliyesi ve Analiz Raporu) akış yönünü göstermektedir. Kağıtsız ortama geçilirken hangi fiziksel belgelerin `D1..D6` veritabanı kayıtlarına ve elektronik çıktılara dönüştüğü açıkça görülmektedir. Bu diyagram **`İ-02`, `İ-03`, `İ-07`, `İ-08`, `İ-09` ve `İ-10`** numaralı ihtiyaçların belge ve kayıt izlenebilirliğini karşılamaktadır.

### 2.8.3 UML Sınıf Diyagramı (Kitap 10.3)

![Şekil 2.7: UML Sınıf Diyagramı](../diyagramlar/09-uml-sinif.png)

*Şekil 2.7: Nesne Yönelimli Yapıyı Gösteren UML Sınıf Diyagramı (Kaynak: `diyagramlar/09-uml-sinif.mmd`).*

**Diyagram Açıklaması:** UML Sınıf Diyagramı, sistemdeki altı temel varlığı (`Uretici`, `DepoOdasi`, `UrunParti`, `KaliteKontrol`, `Sevkiyat`, `SevkiyatKalemi`) nesne yönelimli sınıflar olarak modellemekte; her sınıfın veri sözlüğüyle uyumlu niteliklerini (attributes), iş mantığı yöntemlerini (methods) ve sınıflar arası çokluk (multiplicity) ilişkilerini göstermektedir. Özellikle `UrunParti` ile `KaliteKontrol` ve `Sevkiyat` ile `SevkiyatKalemi` arasındaki bileşim (`*--`) ilişkileri veri bütünlüğü bağımlılıklarını vurgulamaktadır. Bu diyagram **`İ-01`, `İ-03`, `İ-04`, `İ-05`, `İ-07` ve `İ-10`** numaralı ihtiyaçların yazılım mimarisi düzeyindeki karşılığını oluşturmaktadır.
