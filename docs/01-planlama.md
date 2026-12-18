# Aşama 1: Planlama

Bu bölüm, Prof. Dr. Oya H. Yüregir'in *Yönetim Bilişim Sistemleri Analiz ve Tasarım* kitabının 5. bölümündeki sistem planlama metodolojisine uygun olarak **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** için hazırlanmıştır.

---

## 1.1 Kurgusal Kurum ve Sorun Tanımı

### Kurum Profili
**Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi**, Adana'nın Seyhan ve Yüreğir ilçelerindeki **142 kayıtlı üretici (çiftçi) ortağına** hizmet veren bölgesel bir tarımsal depolama ve sevkiyat merkezidir. Tesiste **14 personel** görev yapmaktadır (1 kooperatif yöneticisi/tesis müdürü, 3 depo ve kalite kontrol sorumlusu, 2 kantar ve sevkiyat operatörü, 4 soğutma ve istif teknisyeni, 4 idari ve muhasebe personeli).

Tesiste toplam **2.400 ton (2.400.000 kg)** kapasiteye sahip **8 adet bağımsız soğuk hava odası** (`ODA-01` .. `ODA-08`) bulunmaktadır. Odalar ürün grubuna göre **-2°C ile +12°C** aralığında sıcaklık ve **%80–%95** bağıl nem koşullarında işletilmektedir (Narenciye, Nar, Yaş Sebze ve Çekirdekli Meyve). Hasat dönemlerinde tesiste günde ortalama **35–55 ürün kabul partisi (80–140 ton)** tartılıp depolanmakta ve **15–25 sevkiyat çıkışı** gerçekleştirilmektedir.

### Mevcut İşleyiş ve Yaşanan Sorunlar
Mevcut operasyonda kapı kantarında elle doldurulan kağıt **Kantar ve Ürün Kabul Defteri**, soğuk oda girişlerinde paletlere iliştirilen karton etiketler ve gün sonunda ofiste manuel güncellenen birbirinden kopuk **Excel** tabloları kullanılmaktadır. Bu yapı aşağıdaki beş temel soruna yol açmaktadır:

1. **Yüksek Ürün Firesi (%6,8/ay):** Kalite kontrol ölçümlerinin (iç sıcaklık, nem, brix/olgunluk, hasar oranı) standart şekilde kaydedilmemesi ve hasarlı partilerin sağlam ürünlerle aynı odaya alınması nedeniyle aylık fire oranı sektör ortalamasının (%2–3) oldukça üzerine çıkmaktadır.
2. **Sıcaklık ve Kapasite Uyumsuzluğu:** Ürün grubunun gerektirdiği sıcaklık rejimine uymayan odalara yanlış yerleştirme yapılması veya oda kapısının yoğun yüklemede açık kalması sonucu oluşan sıcaklık sapmaları geç fark edilmektedir.
3. **Kayıp ve İzlenemeyen Partiler:** Kağıt kantar fişlerinin kaybolması ve Excel'e geç/hatalı aktarılması yüzünden hangi üreticinin hangi partisinin hangi odada ve kaç kg kaldığı anlık olarak bilinememektedir.
4. **Geciken Sevkiyat ve Yanlış Çıkış Sırası:** İlk giren veya raf ömrü yaklaşan partilerin (FEFO/FIFO) önceliklendirilememesi nedeniyle yeni gelen ürünler sevk edilirken eski partiler odada bekleyip bozulmaktadır.
5. **Üretici Şeffaflık Eksikliği:** Çiftçi ortaklar teslim ettikleri ürünün kalite sınıfını, net kg miktarını ve depoda kalan bakiyesini göremedikleri için kooperatif yönetimine yönelik güven ve mutabakat sorunları yaşanmaktadır.

---

## 1.2 Sistem Teklifi (Çizelge 5.1)

Yeni geliştirilecek **Tarımsal Kooperatif Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi**, mevcut dağınık kağıt ve Excel süreçlerini bütünleşik, rol tabanlı ve kural denetimli bir bilgi sistemine dönüştürmeyi amaçlamaktadır.

| Bileşen | Sistem Teklifi Detayı |
| :--- | :--- |
| **Proje Adı** | Tarımsal Kooperatif Soğuk Hava Deposu Ürün Kabul ve Sevkiyat Sistemi |
| **Amaç** | Ürün kabulünden kalite kontrolüne, soğuk odaya yerleştirmeden yönetici onaylı sevkiyat çıkışına kadar tüm süreci tek bir ilişkisel veritabanında izlemek; fireyi azaltmak, sıcaklık/kapasite hatalarını önlemek ve üreticiye şeffaf bilgi sunmak. |
| **Kapsam İçi Konular** | • Üretici (çiftçi) ortak kayıt ve kimlik yönetimi (`İ-01`)<br>• Kantar tartımı (brüt/dara/net) ve otomatik parti kodu üretimi (`İ-02`)<br>• Zorunlu kalite kontrol muayenesi ve Kabul/Şartlı Kabul/Red kararı (`İ-03`, `İ-06`)<br>• 8 soğuk odanın sıcaklık, nem ve kapasite takibi ile uygun odaya yerleştirme (`İ-04`, `İ-05`)<br>• Çoklu kalemli sevkiyat oluşturma, FEFO/FIFO stok düşümü ve yönetici onayı (`İ-07`)<br>• Üreticinin kendi parti/stok durumunu sorgulaması (`İ-08`)<br>• Oda doluluk, kalite ve fire analiz raporlaması (`İ-09`, `İ-10`) |
| **Kapsam Dışı Konular** | • Çiftçi hakediş ödemeleri, faturalandırma ve genel muhasebe entegrasyonu<br>• Soğutma kompresörlerine doğrudan donanım/PLC otomasyon müdahalesi (sistem sensör/sorumlu verisini izler)<br>• E-Fatura / GİB e-İrsaliye resmi portal entegrasyonu ve dış nakliye GPS takibi<br>• Kooperatif dışı bireysel tüketici e-ticaret satış modülü |
| **Kullanıcı Rolleri** | 1. **Üretici (Çiftçi) (`R1`):** Kendi teslim ettiği partilerin kalite sonucunu, odasını ve kalan stokunu izler.<br>2. **Depo ve Kalite Sorumlusu (`R2`):** Ürün kabulü, kalite muayenesi, oda ataması, sıcaklık güncelleme ve sevkiyat fişi oluşturma işlemlerini yürütür.<br>3. **Kooperatif Yöneticisi (`R3`):** Sevkiyat taleplerini onaylar/reddeder, tüm odaları ve doluluk/kalite/fire raporlarını inceler. |
| **Beklenen Somut Faydalar** | Aylık fire oranının %6,8'den %2,5'in altına indirilmesi, parti sorgulama süresinin 20 dakikadan 5 saniyenin altına düşmesi, hatalı odaya ürün yerleştirme olaylarının sıfırlanması. |

---

## 1.3 SWOT Analizi (Bölüm 5.4.4, Şekil 5.4)

Kooperatifin mevcut yapısı ve önerilen bilgi sisteminin iç/dış çevre faktörleri Şekil 1.1'de (Kitap Şekil 5.4 yapısında) özetlenmiştir.

| | **Olumlu (Yardımcı)** | **Olumsuz (Zararlı)** |
| :--- | :--- | :--- |
| **İç Faktörler** | **Güçlü Yönler (Strengths)**<br>• 142 aktif ortaklı yerleşik üretici ağı ve düzenli ürün arzı.<br>• 2.400 ton kapasiteli 8 bağımsız soğuk oda altyapısı.<br>• Süreçlere hâkim deneyimli depo ve kalite kontrol ekibi.<br>• Kooperatif yönetiminin dijitalleşmeye ve şeffaflığa güçlü desteği. | **Zayıf Yönler (Weaknesses)**<br>• Kağıt defter ve kopuk Excel tablolarına dayalı manuel kayıt.<br>• Standartlaştırılmamış kalite ölçüm ve parti kodlama eksikliği.<br>• Personelin bir kısmında temel bilişim okuryazarlığı düzeyinin düşük olması.<br>• Oda doluluk ve fire maliyetlerinin geriye dönük analiz edilememesi. |
| **Dış Faktörler** | **Fırsatlar (Opportunities)**<br>• Ulusal ve ihracat pazarlarında soğuk zincir izlenebilirliği (izleme kodu) talebinin artması.<br>• Tarım ve Orman Bakanlığı ile kalkınma ajanslarının kooperatif dijitalleşme destekleri.<br>• Düşük maliyetli web/SQLite teknolojileriyle hızlı ve esnek sistem kurulabilmesi.<br>• Şeffaf stok takibiyle bölge çiftçilerinin kooperatife ortak olma motivasyonunun yükselmesi. | **Tehditler (Threats)**<br>• Hasat pik dönemlerinde yoğun araç girişi nedeniyle manuel dirence bağlı veri giriş aksaması riski.<br>• Bölgesel elektrik kesintileri veya soğutma ekipmanı arızalarının ürün kalitesini tehdit etmesi.<br>• Rekabetçi özel soğuk hava depolarının daha hızlı hizmet sunması.<br>• Fiyat dalgalanmaları nedeniyle üreticilerin sevkiyat zamanlamasında ani değişiklikler talep etmesi. |

*Tablo 1.1 (Şekil 5.4 formatı): Çukurova Bereket Kooperatifi Soğuk Hava Tesisi SWOT Analizi.*

---

## 1.4 Kritik Başarı Faktörleri (Çizelge 5.2)

Projenin başarısını doğrudan belirleyen Kritik Başarı Faktörleri (KBF) ve bunlara bağlı ölçülebilir performans göstergeleri Tablo 1.2'de tanımlanmıştır.

| KBF Kodu | Kritik Başarı Faktörü | Hedeflenen Performans Ölçütü (KPI) | İlişkili İhtiyaçlar |
| :--- | :--- | :--- | :--- |
| **KBF-1** | **Soğuk Zincir ve Oda Uyum Bütünlüğü** | Yanlış sıcaklık rejimine sahip odaya yerleştirme olayının %0'a indirilmesi; oda sıcaklık sapmalarının en geç 15 dakika içinde sistemde uyarılması. | `İ-04`, `İ-05` |
| **KBF-2** | **Kayıpsız ve Standart Ürün Kabul / Kalite Kontrolü** | Kabul edilen partilerin %100'ünün tekil parti kodu (`PRT-...`) ve kalite muayene kaydıyla sisteme alınması; kabul işlem süresinin araç başına <= 3 dakika olması. | `İ-01`, `İ-02`, `İ-03`, `İ-06` |
| **KBF-3** | **Fire Oranının Düşürülmesi ve FEFO Disiplini** | İlk 6 ay içinde aylık ürün firesinin %6,8'den <= %2,5 düzeyine çekilmesi; sevkiyatların %95'inin son tüketim/kabul tarihine göre önceliklendirilmesi. | `İ-06`, `İ-07`, `İ-09` |
| **KBF-4** | **Stok Doğruluğu ve Uçtan Uca İzlenebilirlik** | Fiziksel sayım ile sistemdeki `kalan_kg` bakiyesi arasındaki mutabakat doğruluğunun >= %99,5 olması; herhangi bir partinin tüm geçmişinin <= 5 saniyede sorgulanması. | `İ-08`, `İ-10` |
| **KBF-5** | **Kullanıcı Benimsemesi ve Hızlı Kullanım** | Tüm depo/kalite sorumlularının 4 saatlik eğitim sonrası ek yardımsız işlem yapabilmesi; üretici memnuniyet anketinde şeffaflık puanının >= 4,2/5 olması. | `İ-01`, `İ-08`, `İ-09` |

*Tablo 1.2 (Çizelge 5.2 formatı): Kritik Başarı Faktörleri ve Performans Ölçütleri.*

---

## 1.5 Ağırlıklı Sıralama Analizi (Çizelge 5.3)

Sistemin hayata geçirilmesi için üç farklı alternatif değerlendirilmiştir:
1. **Alternatif A — Özel Yazılım Geliştirme (SQLite + Web Arayüzü):** Kooperatifin iş kurallarına ve 3 rolüne özel tasarlanan hafif, yerel veritabanlı web sistemi.
2. **Alternatif B — Hazır Paket Depo/ERP Yazılımı:** Piyasada satılan genel amaçlı ticari depo otomasyonu lisansı kiralama.
3. **Alternatif C — Mevcut Durumu İyileştirme (Standart Excel + Makro):** Kağıt formları koruyup paylaşımlı şablon Excel dosyalarıyla devam etme.

### Kriter ve Ağırlık Seçim Gerekçeleri
* **K1 – Süreç ve Soğuk Zincir Kurallarına Uyum (Ağırlık: 0,30):** Kooperatife özgü üretici bazlı parti takibi, zorunlu kalite muayenesi ve FEFO/sıcaklık kuralları standart paketlerde bulunmadığından en yüksek ağırlık uyuma verilmiştir.
* **K2 – Toplam Sahip Olma ve İlk Yatırım Maliyeti (Ağırlık: 0,25):** Kooperatifin sınırlı yatırım bütçesi nedeniyle ilk kurulum ve yıllık lisans/bakım giderlerinin ekonomik olması kritik bir belirleyicidir.
* **K3 – Kullanım Kolaylığı ve Öğrenme Süresi (Ağırlık: 0,20):** Kantar ve depo personelinin hasat yoğunluğunda karmaşık ekranlarla vakit kaybetmemesi için sade arayüz zorunludur.
* **K4 – Veri Bütünlüğü, İzlenebilirlik ve Raporlama (Ağırlık: 0,15):** Kayıp parti ve stok uyuşmazlıklarını bitirmek için ilişkisel bütünlük ve anlık fire/doluluk raporları gereklidir.
* **K5 – Devreye Alma Hızı ve Bakım Esnekliği (Ağırlık: 0,10):** Sistemin yaklaşan sezon takvimine yetişecek şekilde kısa sürede kurulup yerel imkânlarla sürdürülebilmesi gerekir.

*(Not: Tüm ağırlıkların toplamı `0,30 + 0,25 + 0,20 + 0,15 + 0,10 = 1,00` (%100) olarak belirlenmiştir. Puanlama 1–10 ölçeğindedir.)*

| Değerlendirme Kriteri | Ağırlık | Alt. A: Özel Geliştirme (Puan) | Alt. A: Ağırlıklı Puan | Alt. B: Hazır Paket ERP (Puan) | Alt. B: Ağırlıklı Puan | Alt. C: Mevcut Durumu İyileştirme (Puan) | Alt. C: Ağırlıklı Puan |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **K1. Süreç ve Soğuk Zincir Kurallarına Uyum** | 0,30 | 9 | 2,70 | 6 | 1,80 | 4 | 1,20 |
| **K2. Toplam Maliyet Uygunluğu** | 0,25 | 8 | 2,00 | 4 | 1,00 | 9 | 2,25 |
| **K3. Kullanım Kolaylığı ve Öğrenme Süresi** | 0,20 | 9 | 1,80 | 6 | 1,20 | 7 | 1,40 |
| **K4. Veri Bütünlüğü ve Raporlama** | 0,15 | 9 | 1,35 | 8 | 1,20 | 3 | 0,45 |
| **K5. Devreye Alma Hızı ve Bakım** | 0,10 | 8 | 0,80 | 7 | 0,70 | 9 | 0,90 |
| **TOPLAM** | **1,00** | — | **8,65** | — | **5,90** | — | **6,20** |

*Tablo 1.3 (Çizelge 5.3 formatı): Alternatiflerin Ağırlıklı Sıralama Analizi.*

**Karar:** En yüksek toplam ağırlıklı puanı (**8,65 / 10,00**) alan **Alternatif A (Özel Yazılım Geliştirme)** seçilmiştir. Hazır paket yazılımlar yüksek lisans maliyeti ve katı süreç yapısı nedeniyle, Excel iyileştirmesi ise ilişkisel bütünlük ve çok kullanıcılı kural denetimi sağlayamadığı için elenmiştir.

---

## 1.6 Proje Takvimi ve Gantt Diyagramı

Proje, **18.12.2026 – 25.12.2026** tarihleri arasında toplam **8 saatlik** yoğunlaştırılmış analiz, tasarım ve uygulama çalışma planına göre yürütülmektedir. Tüm aşamaların birbirine bağımlılığı `diyagramlar/01-gantt.mmd` dosyasında görselleştirilmiştir.

| Aşama | Alt Faaliyetler | Tarih Aralığı | Süre (Saat) | Temel Çıktılar |
| :--- | :--- | :---: | :---: | :--- |
| **1. Planlama** | Kurum tanımı, sistem teklifi, SWOT, KBF, ağırlıklı sıralama, başabaş analizi | 18.12.2026 – 19.12.2026 | 2,0 saat | `SPEC.md`, `01-planlama.md`, `01-gantt.mmd` |
| **2. Analiz** | Simüle görüşme/anket, ihtiyaç listesi, İFAD, VAD (0/1), akış çizelgesi, karar tablosu, VİD, normalizasyon, veri sözlüğü | 19.12.2026 – 22.12.2026 | 2,5 saat | `02-simulasyon-ihtiyac.md`, `03-analiz-diyagramlar.md`, `04-veri-ve-veritabani.md`, `02..06/09.mmd`, `.drawio` |
| **3. Tasarım** | Ekran hiyerarşisi, Stitch ekran tasarımları, rapor tasarımı, çapraz listeler, sistem konfigürasyonu | 22.12.2026 – 23.12.2026 | 2,0 saat | `07-ekran-hiyerarsisi.mmd`, `08-karar-agaci.mmd`, `stitch-prompts.md`, `05-tasarim.md`, `ekranlar/*.png` |
| **4. Uygulama ve Teslim** | SQLite tablo/veri/sorgu betikleri, T-01..T-06 testleri, geçiş stratejisi, nihai A4 PDF rapor ve 16 maddelik kontrol | 23.12.2026 – 25.12.2026 | 1,5 saat | `veritabani/*.sql`, `test-ciktilari.txt`, `06-rapor-tamamlama.md`, `sistem-tasarim-dosyasi.pdf`, `VERIFICATION.md` |

*Tablo 1.4: Proje Zaman ve İş Paketi Çizelgesi (18.12.2026 – 25.12.2026).*

**Gantt Diyagramı Açıklaması (`diyagramlar/01-gantt.mmd`):** Diyagram, 18–25 Aralık 2026 tarihleri arasında Aşama 1 (Planlama) ile başlayıp Aşama 2 (Analiz), Aşama 3 (Tasarım) ve Aşama 4 (Uygulama ve Teslim) adımlarının ardışık ve paralel bağımlılıklarını göstermektedir. Bu takvim tüm ihtiyaçların (`İ-01..İ-10`) zamanında analiz edilip veritabanı testleri ve nihai PDF teslimiyle kapatılmasını güvence altına alır.

---

## 1.7 Başabaş Noktası Analizi (Seçmeli, Çizelge 5.4)

Önerilen özel geliştirme sisteminin finansal uygulanabilirliğini doğrulamak için mevcut kağıt/Excel yöntemi ile önerilen sistemin kümülatif maliyetleri karşılaştırılmıştır:

* **Mevcut Sistemin Aylık Operasyonel Maliyeti (`40.000 TL/ay`):**
  * Kırtasiye, kantar fiş basımı, palet etiketleri: `2.500 TL/ay`
  * Manuel Excel girişi, sayım mutabakatı ve hata düzeltme ek işçiliği: `12.500 TL/ay`
  * Yanlış oda/geciken sevkiyat kaynaklı önlenebilir ürün firesi kaybı (tahmini pay): `25.000 TL/ay`
* **Önerilen Sistemin Maliyet Yapısı:**
  * **İlk Yatırım (0. Ay):** Özel yazılım geliştirme, veritabanı kurulumu ve personel eğitimi = `96.000 TL`
  * **Aylık İşletme/Bakım Maliyeti:** Yerel sunucu/yedekleme ve yazılım bakım desteği = `16.000 TL/ay`
* **Aylık Net Tasarruf:** `40.000 - 16.000 = 24.000 TL/ay`
* **Başabaş Noktası Hesabı:** `96.000 TL / 24.000 TL/ay = 4,0 ay`

| Dönem | Mevcut Sistem Kümülatif Maliyet (TL) | Önerilen Sistem Kümülatif Maliyet (TL) | Net Fark (Mevcut - Önerilen) (TL) | Durum |
| :---: | :---: | :---: | :---: | :--- |
| **Ay 0 (Kurulum)** | 0 | 96.000 | -96.000 | İlk yatırım gideri |
| **Ay 1** | 40.000 | 112.000 | -72.000 | Yatırım geri dönüşü sürüyor |
| **Ay 2** | 80.000 | 128.000 | -48.000 | Yatırım geri dönüşü sürüyor |
| **Ay 3** | 120.000 | 144.000 | -24.000 | Yatırım geri dönüşü sürüyor |
| **Ay 4** | **160.000** | **160.000** | **0** | **Başabaş Noktası (Eşitlenme)** |
| **Ay 5** | 200.000 | 176.000 | +24.000 | Net tasarruf bölgesi |
| **Ay 6** | 240.000 | 192.000 | +48.000 | Net tasarruf bölgesi |

*Tablo 1.5 (Çizelge 5.4 formatı): Aylık Kümülatif Maliyet Karşılaştırması ve Başabaş Noktası.*

Yapılan başabaş analizine göre sistem **4. ayın sonunda** ilk geliştirme maliyetini tamamen amorti etmekte ve 5. aydan itibaren kooperatife aylık **24.000 TL** net maliyet avantajı sağlamaktadır.
