# Aşama 2.1: Simülasyon Veri Toplama ve İhtiyaç Analizi

> **ETİKET: SİMÜLASYON**  
> Bu bölümde yer alan görüşme dökümleri, anket uygulaması ve belge inceleme örnekleri; **Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** senaryosu çerçevesinde, Prof. Dr. Oya H. Yüregir'in *Yönetim Bilişim Sistemleri Analiz ve Tasarım* kitabındaki Çizelge 6.3, Çizelge 6.5, Çizelge 6.8 ve Çizelge 6.2 ilkelerine uygun olarak hazırlanmış **simülasyon verileridir**. Gerçek kişi veya kurumlarla doğrudan bir ilişkisi yoktur.

---

## 2.1.1 Simüle Görüşme Kayıtları (Çizelge 6.3 Formatı)

Sistem gereksinimlerini belirlemek amacıyla kooperatifin operasyonel karar vericilerini temsil eden iki farklı kurgusal persona ile yapılandırılmış görüşmeler kurgulanmıştır.

### Simüle Görüşme 1 (Kantar, Kabul, Oda Yerleştirme ve Sevkiyat Süreci)

* **Etiket:** SİMÜLASYON
* **Görüşülen Kişi:** Ahmet Karahan
* **Görevi:** Depo ve Sevkiyat Baş Sorumlusu
* **Kıdemi:** 11 yıl (Kooperatif bünyesinde)
* **Görüşme Tarihi / Süresi:** 19.12.2026, 09:30–10:15 (45 dakika)
* **Görüşme Amacı:** Mevcut kağıt kantar defteri ve Excel tabanlı stok takibinde yaşanan operasyonel darboğazları, parti kayıplarını, sevkiyat önceliklendirme sorunlarını ve üretici bilgi taleplerini tespit etmek.

**Soru 1 (Görüşmeci):** *Sabah hasat döneminde tesise ürün geldiğinde kabul işlemini nasıl başlatıyorsunuz? Kağıt defter ve Excel kullanırken en çok nerede tıkanıyorsunuz?*  
**Yanıt (Ahmet Karahan):** Hasat zamanı sabah 06:30'dan itibaren kapıda traktör ve kamyon kuyruğu oluşuyor. Günde 40–50 araç geliyor. Araç önce kantara giriyor, elimizdeki **Kantar ve Ürün Kabul Defteri**'ne üreticinin adını, ürün cinsini, brüt ve dara kiloyu kurşun kalemle yazıyoruz. Sonra kantar fişinin bir nüshasını şoföre verip diğerini dosyaya takıyoruz. Akşam mesai bitiminde ofise çıkıp bu kağıtları Excel'e geçirmeye çalışıyoruz. Yağmurlu ya da yoğun günlerde fişler ıslanıyor, okunmuyor ya da iki fiş birbirine karışıyor. Geçen ay sadece bir haftada 3 farklı partinin hangi odaya konduğu bulunamadı; tüm 8 odayı tek tek gezerek palet saymak zorunda kaldık.

**Soru 2 (Görüşmeci):** *Üretici bilgilerini her gelişte yeniden mi yazıyorsunuz, yoksa sabit bir üretici listeniz var mı?*  
**Yanıt (Ahmet Karahan):** Aslında 142 ortağımız var ama kantar defterine kimi zaman "Mehmet Yılmaz", kimi zaman "M. Yılmaz – Yüreğir" diye kısaltarak yazıyoruz. Aynı isimde üç ayrı çiftçimiz var. Üyelik numaraları muhasebedeki ayrı bir dosyada duruyor, kantarcının ekranında yok. Bu yüzden sezon sonunda aynı çiftçiye ait teslimatları toplarken ciddi isim karışıklığı ve çift kayıt sorunu yaşıyoruz. Üreticilerin TC/vergi no, üyelik numarası ve telefonlarıyla tekil bir kayıt kartında tutulması şart.

**Soru 3 (Görüşmeci):** *Kabul edilen partiye özel bir takip kodu veriyor musunuz? Kağıt fişlerde geri izleme yapılabiliyor mu?*  
**Yanıt (Ahmet Karahan):** Şu anda paletin üzerine keçeli kalemle tarih ve üretici soyadı yazıyoruz. Alıcı firma bir hafta sonra "şu sandıklarda çürük çıktı, hangi bahçeden geldi?" diye sorduğunda geriye dönüp bulmamız 20–30 dakika sürüyor, bazen hiç bulamıyoruz. Her araca sistemden otomatik tekil bir parti kodu (`PRT-2026-...` gibi) verilmesi ve bu kod üzerinden kantardan çıkış irsaliyesine kadar her adımın izlenmesi gerekiyor.

**Soru 4 (Görüşmeci):** *Partileri 8 soğuk odadan hangisine yerleştireceğinize nasıl karar veriyorsunuz?*  
**Yanıt (Ahmet Karahan):** Tamamen göz kararı ve kapıdaki doluluk tahminiyle. Teknisyen arkadaş "Oda 3'te biraz boş yer var" derse paletleri oraya çekiyoruz. Oysa Oda 3 bazen dolu olabiliyor ya da başka bir ürünün sıcaklığına ayarlı oluyor. Odanın kaç ton kapasitesi var, içinde şu an kaç kg ürün var, anlık sıcaklığı kaç derece bunu anında gösteren tek bir ekranımız yok.

**Soru 5 (Görüşmeci):** *Sevkiyat çıkışlarında hangi partinin önce çıkacağına nasıl karar veriyorsunuz?*  
**Yanıt (Ahmet Karahan):** Alıcı firma kamyonu kapıya geldiğinde istifçi ön tarafta hangi palet duruyorsa onu yüklüyor. Bu yüzden 10 gün önce gelmiş veya şartlı kabul almış narlar arka sırada unutulurken, dün gelen taze parti sevk ediliyor. Sonra arkadaki parti yumuşuyor, fireye çıkıyor. Ayrıca bazen bir kamyona 3–4 farklı üreticinin partisinden karma yükleme yapıyoruz; Excel'den düşmeyi unuttuğumuzda stok eksiye düşüyor ya da kağıt üstünde var görünen mal depoda olmuyor. Sevkiyatların tek emirde çoklu parti kalemiyle hazırlanması, son tüketim/kabul tarihine (FEFO/FIFO) göre sıralanması ve kooperatif yöneticisinin onayından geçmeden kapıdan çıkamaması lazım.

**Soru 6 (Görüşmeci):** *Üreticiler teslim ettikleri ürünlerin durumunu nasıl öğreniyor?*  
**Yanıt (Ahmet Karahan):** Günde en az 15–20 çiftçi telefon açıp "Benim limonlar sağlam mı çıktı, kaç kilo net yazıldı, şu an kaç tonu kaldı?" diye soruyor. Ben de elimdeki kağıt klasörü karıştırıp tahmini cevap veriyorum. Çiftçinin kendi adına sisteme girip sadece kendi partilerini, kalite notunu, bulunduğu odayı ve kalan kilosunu görebilmesi hem telefonu keser hem de kooperatife olan güveni artırır.

---

### Simüle Görüşme 2 (Kalite Kontrol, Soğuk Oda Rejimi, Fire ve Yönetim Raporlaması)

* **Etiket:** SİMÜLASYON
* **Görüşülen Kişi:** Zeynep Demirci
* **Görevi:** Ziraat Mühendisi / Kalite Kontrol ve Tesis Operasyon Sorumlusu
* **Kıdemi:** 6 yıl (Kooperatif bünyesinde)
* **Görüşme Tarihi / Süresi:** 19.12.2026, 11:00–11:45 (45 dakika)
* **Görüşme Amacı:** Kalite muayene kriterlerini, şartlı kabul ve red eşiklerini, oda sıcaklık/kapasite koruma kurallarını ve yönetim raporlama ihtiyaçlarını netleştirmek.

**Soru 1 (Görüşmeci):** *Gelen ürünlerde şu an hangi kalite kontrollerini yapıyorsunuz ve verileri nereye işliyorsunuz?*  
**Yanıt (Zeynep Demirci):** Kantardan geçen her araçtan rastgele kasa açıp ürünün iç sıcaklığını, nemini, şeker oranını (brix) ve ezik/çürük hasar yüzdesini ölçüyorum. Ancak bunları küçük bir not defterine yazıyorum; çoğu zaman Excel'e hiç girilmiyor. Hangi partinin A, B veya C sınıfı olduğu sonradan tartışma konusu oluyor. Her kabul edilen parti için odaya girmeden önce sistemde zorunlu bir kalite kontrol formu doldurulmalı.

**Soru 2 (Görüşmeci):** *Bir partinin kabul edilmesine, şartlı kabul edilmesine veya reddedilmesine hangi eşik değerlerle karar veriyorsunuz?*  
**Yanıt (Zeynep Demirci):** Bizim kooperatif standardımız nettir: Hasar oranı `%5` ve altındaysa ve ürün iç sıcaklığı `22°C`yi aşmamışsa doğrudan `KABUL` verilir. Hasar `%5` ile `%15` arasındaysa (`5.0 < hasar <= 15.0`) ürün sağlıklı ama raf ömrü kısa demektir; `SARTLI_KABUL` veririz ve mutlaka ilk sevkiyatta çıkmasını isteriz. Ancak hasar `%15`'in üzerindeyse veya ürün güneş altında `22°C` üzerinde pişmişse kesin `RED` verilir. Şu an en büyük sıkıntımız, reddettiğimiz veya çürümeye yüz tutmuş kasaların yanlışlıkla soğuk odaya sokulması; bu durum sağlam partilere de küf bulaştırıyor ve aylık firemizi `%6,8`'e çıkarıyor. `RED` alan parti kesinlikle odaya atanamamalı, `RED_FIRE` olarak ayrı tutulmalı.

**Soru 3 (Görüşmeci):** *Soğuk odalara yerleştirmede sıcaklık ve kapasite açısından yaşadığınız kritik hatalar neler?*  
**Yanıt (Zeynep Demirci):** Sekiz odamızın dördü narenciye ve nar (`+4°C` ile `+6°C`), ikisi yaş sebze (`+1°C` ile `+3°C`), ikisi çekirdekli meyve (`0°C` ile `+2°C`) için ayarlı. Geçen ay bir narenciye partisi `+1°C`deki sebze odasına konduğu için soğuk yanığı oldu. Ayrıca bir odanın kapasitesi `300.000 kg` iken içeriye `315.000 kg` sıkıştırıldığında hava sirkülasyonu duruyor ve ortadaki paletler bozuluyor. Sistem, oda `BAKIMDA` veya `DOLU` ise, ürün grubu odaya uymuyorsa ya da `dolu_kg + net_kg` oda kapasitesini aşıyorsa yerleştirmeyi otomatik engellemeli.

**Soru 4 (Görüşmeci):** *Şartlı kabul edilen veya sıcaklık uyarısı veren odalar için sistemden nasıl bir tepki bekliyorsunuz?*  
**Yanıt (Zeynep Demirci):** Oda sıcaklığı hedef sıcaklıktan `±2°C` saptığında veya doluluk `%90`ı geçtiğinde ana panelde uyarı görmek istiyoruz. Ayrıca `SARTLI_KABUL` etiketli partiler sevkiyat ekranında kırmızı/turuncu öncelik rozetiyle en üstte listelenmeli ki depo ekibi önce onları sevk etsin.

**Soru 5 (Görüşmeci):** *Kooperatif yöneticisinin ay sonunda veya haftalık toplantılarda sizden istediği ama hazırlamakta zorlandığınız raporlar hangileri?*  
**Yanıt (Zeynep Demirci):** Müdürümüz her pazartesi sabahı üç sorunun cevabını istiyor: (1) Sekiz odanın güncel doluluk oranı ve boş kapasitesi nedir? (2) Ürün gruplarına göre kaç kg kabul edildi, kaç kg şartlı kabul veya red/fire oldu? (3) Üretici bazında teslim ve kalan stok durumu nedir? Excel'de bu tabloları birleştirmek her seferinde yarım günümüzü alıyor ve rakamlar çoğu zaman tutmuyor. Tek tuşla filtreleyip PDF/grafik olarak alabileceğimiz bir yönetim raporu iş yükümüzü %80 azaltacaktır.

---

## 2.1.2 Simüle Anket Formu ve Yanıt Analizi (Çizelge 6.5 Formatı)

* **Etiket:** SİMÜLASYON
* **Anket Başlığı:** Soğuk Hava Deposu Dijitalleşme ve Süreç İhtiyaçları Anketi
* **Amaç:** Yeni sistemin öncelikli özelliklerini, rol beklentilerini ve mevcut süreçteki sorunların yaygınlığını ölçmek.
* **Gizlilik ve Yönerge:** Yanıtlar yalnızca sistem analiz çalışması amacıyla kullanılacaktır. Lütfen her ifade için size en uygun seçeneği işaretleyiniz (1 = Kesinlikle Katılmıyorum, 2 = Katılmıyorum, 3 = Kararsızım, 4 = Katılıyorum, 5 = Kesinlikle Katılıyorum).

### Anket Soruları (8 Kapalı Uçlu Soru)
* **S1:** Üreticilerin üyelik no ve kimlik bilgileriyle merkezi bir kayıt kartında tutulması isim karışıklıklarını önleyecektir.
* **S2:** Ürün kabulünde brüt/dara/net tartımın kağıt yerine doğrudan sisteme girilip otomatik parti kodu üretilmesi kabul hızını ve doğruluğunu artıracaktır.
* **S3:** Soğuk odaya yerleştirme öncesinde sıcaklık, nem, brix ve hasar yüzdesinin zorunlu kalite kontrol kaydı olarak tutulması gereklidir.
* **S4:** Soğuk odaların güncel doluluk (kg), hedef/anlık sıcaklık ve nem değerlerinin tek ekrandan izlenmesi operasyonel hataları azaltacaktır.
* **S5:** Sistemin oda kapasitesi aşımını ve yanlış sıcaklık rejimindeki odaya ürün yerleştirmeyi otomatik engellemesi gerekir.
* **S6:** Kalite muayenesinde reddedilen partilerin soğuk odaya girişinin engellenmesi ve şartlı kabul partilerinin sevkiyatta önceliklendirilmesi fireyi azaltacaktır.
* **S7:** Sevkiyat işlemlerinde çoklu partinin tek emirde birleştirilip FEFO/FIFO sırasıyla stoktan düşülmesi ve yönetici onayına bağlanması gereklidir.
* **S8:** Üreticilerin kendi parti/kalite/stok durumunu görebilmesi ve yöneticinin anlık doluluk/fire raporu alabilmesi kooperatif verimliliğini artıracaktır.

### 10 Kurgusal Katılımcının Yanıt Özeti Tablosu (SİMÜLASYON)

*(Katılımcı Profili: K01–K04 Üretici/Çiftçi, K05–K07 Depo ve Kalite Sorumlusu, K08–K09 Kantar/Sevkiyat Operatörü, K10 Kooperatif Yöneticisi)*

| Katılımcı | Rol | S1 | S2 | S3 | S4 | S5 | S6 | S7 | S8 |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **K01** | Üretici (Narenciye) | 5 | 5 | 4 | 4 | 4 | 4 | 4 | 5 |
| **K02** | Üretici (Nar) | 5 | 4 | 4 | 3 | 4 | 4 | 4 | 5 |
| **K03** | Üretici (Yaş Sebze) | 4 | 5 | 5 | 4 | 5 | 5 | 3 | 5 |
| **K04** | Üretici (Meyve) | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 5 |
| **K05** | Depo ve Kalite Sorumlusu | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 |
| **K06** | Depo ve Kalite Sorumlusu | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 4 |
| **K07** | Depo ve Kalite Sorumlusu | 4 | 5 | 5 | 5 | 5 | 5 | 5 | 5 |
| **K08** | Kantar Operatörü | 5 | 5 | 4 | 4 | 4 | 4 | 4 | 4 |
| **K09** | Sevkiyat Operatörü | 4 | 5 | 4 | 5 | 5 | 5 | 5 | 4 |
| **K10** | Kooperatif Yöneticisi | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 |
| **Ortalama (5 üzerinden)** | — | **4,60** | **4,80** | **4,50** | **4,40** | **4,60** | **4,60** | **4,40** | **4,70** |
| **Katılıyorum / Kesinlikle (4–5) %** | — | **%100** | **%100** | **%100** | **%90** | **%100** | **%100** | **%90** | **%100** |

*Tablo 2.1 (Çizelge 6.5 formatı): Simüle Anket Yanıtları ve İstatistiksel Özet (n = 10).*

**Anket Bulgusu Değerlendirmesi:** Katılımcıların **%100'ü** kağıtsız kabul/otomatik parti kodu (`S2: 4,80/5`), şeffaf üretici takibi ve yönetim raporlaması (`S8: 4,70/5`), merkezi üretici kaydı (`S1: 4,60/5`), kapasite/sıcaklık engel kuralları (`S5: 4,60/5`) ve red/şartlı kabul ayrıştırması (`S6: 4,60/5`) ihtiyaçlarına güçlü destek vermiştir.

---

## 2.1.3 Belge İnceleme Bulgusu (Seçmeli, Çizelge 6.8 Formatı)

* **Etiket:** SİMÜLASYON
* **İncelenen Belge 1:** *El Yazısı Kantar ve Ürün Kabul Defteri (Sayfa Örneği – 14.12.2026)*
* **İncelenen Belge 2:** *Gün Sonu Excel Stok Takip Çizelgesi (`Stok_Aralik2026_v3.xlsx`)*

| Belge Adı | Belgenin Amacı | İçerdiği Mevcut Alanlar | Tespit Edilen Eksiklik / Sorunlar | İlişkili İhtiyaç |
| :--- | :--- | :--- | :--- | :--- |
| **Kantar ve Ürün Kabul Defteri** | Kapıdan giren ürünün ağırlığını ve sahibini kaydetmek | Tarih, Üretici Adı (serbest metin), Ürün, Brüt kg, Dara kg, Net kg, Oda no | Üyelik no ve TC/vergi no yok (isim çakışması); tekil parti kodu yok; kalite ölçüm sütunu yok; bazı satırlarda net kg toplamı hatalı. | `İ-01`, `İ-02`, `İ-03`, `İ-10` |
| **Excel Stok Takip Çizelgesi** | Odalardaki güncel stoku ve sevkiyatları izlemek | Oda no, Üretici, Ürün, Giriş tarihi, Kalan kg | Gün sonunda manuel girildiği için gün içi stok kör kalıyor; son tüketim tarihi ve şartlı kabul uyarısı yok; dosya versiyonları (`v1, v2, v3`) çakışıyor. | `İ-04`, `İ-05`, `İ-07`, `İ-09`, `İ-10` |

*Tablo 2.2 (Çizelge 6.8 formatı): Mevcut Belge İnceleme Özeti.*

**Mevcut Kantar Defteri Örnek Kayıt Kesiti (SİMÜLASYON):**

| Sıra | Tarih | Üretici (El Yazısı) | Ürün | Brüt (kg) | Dara (kg) | Net (kg) | Hedef Oda | Eksik / Hata Notu |
| :---: | :---: | :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| 104 | 14.12.2026 | M. Yılmaz | Washington Portakal | 4.850 | 350 | 4.500 | Oda-1 | Hangi M. Yılmaz belirsiz; kalite notu yok |
| 105 | 14.12.2026 | Hasan Kaya | Hicaz Nar | 3.200 | 200 | 3.000 | Oda-3 | Oda-3'ün boş kapasitesi kontrol edilmedi |
| 106 | 14.12.2026 | Ali Demir | Domates (Salkım) | 2.150 | 150 | 2.050 *(hatalı)* | Oda-5 | Net hesap hatası (doğrusu 2.000 kg); parti kodu yok |

---

## 2.1.4 İhtiyaç Analizi Raporu (Çizelge 6.2 Formatı)

Simüle görüşmeler, simüle anket ve belge inceleme çalışmalarından elde edilen bulgular birleştirilerek **10 adet numaralı sistem ihtiyacı (`İ-01` .. `İ-10`)** kaynaklarıyla birlikte Tablo 2.3'te belgelenmiştir.

| İhtiyaç No | İhtiyaç Tanımı | Kaynak (Görüşme / Anket / Belge) | Öncelik | İlgili Roller |
| :--- | :--- | :--- | :---: | :--- |
| **İ-01** | Üretici (çiftçi) kimlik, üyelik numarası, köy/mahalle ve iletişim bilgilerinin tekil (`uyelik_no`, `tc_vergi_no`) olarak merkezi veritabanında yönetilmesi. | Görüşme-1 (S2), Anket (S1: %100), Belge İnceleme (Kantar Defteri) | Yüksek | R2, R3 |
| **İ-02** | Ürün kabulünde brüt/dara/net kg tartımının, otomatik tekil parti kodunun (`PRT-...`) ve üretici-ürün eşleşmesinin anlık ve kağıtsız kaydedilmesi. | Görüşme-1 (S1, S3), Anket (S2: 4,80/5), Belge İnceleme | Yüksek | R2 |
| **İ-03** | Kabul edilen her parti için soğuk odaya alınmadan önce zorunlu kalite kontrol kaydı (iç sıcaklık, nem, brix oranı, hasar %, kalite sınıfı ve karar) tutulması. | Görüşme-2 (S1, S2), Anket (S3: %100), Belge İnceleme | Yüksek | R2 |
| **İ-04** | 8 soğuk hava odasının kapasite (kg), dolu miktar (kg), hedef/anlık sıcaklık (°C) ve nem (%) durumlarının gerçek zamanlı izlenerek uygun odaya parti atanması. | Görüşme-1 (S4), Görüşme-2 (S3), Anket (S4: 4,40/5), Excel Çizelgesi | Yüksek | R2, R3 |
| **İ-05** | Oda kapasite aşımını (`dolu_kg + net_kg <= kapasite_kg`), bakımdaki odaya yerleştirmeyi ve ürün-oda sıcaklık uyumsuzluğunu engelleyen kuralların uygulanması. | Görüşme-2 (S3, S4), Anket (S5: %100) | Kritik | R2 |
| **İ-06** | Kalite kontrolünden `RED` alan partilerin soğuk odaya yerleştirilmesinin engellenip `RED_FIRE` statüsüne alınması; `SARTLI_KABUL` partilerinin sevkiyatta önceliklendirilmesi. | Görüşme-2 (S2, S4), Anket (S6: %100) | Kritik | R2, R3 |
| **İ-07** | Birden fazla partinin tek sevkiyat emrinde (çoklu kalem) birleştirilmesi, FEFO/FIFO sırasıyla kalan stoktan düşülmesi ve yönetici onayı olmadan çıkış yapılmaması. | Görüşme-1 (S5), Anket (S7: %90) | Yüksek | R2, R3 |
| **İ-08** | Üreticilerin kendi teslim ettikleri partilerin kalite sonucunu, bulunduğu soğuk odayı ve güncel kalan kg bakiyesini rol yetkisiyle sorgulayabilmesi. | Görüşme-1 (S6), Anket (S8: 4,70/5) | Orta | R1 |
| **İ-09** | Kooperatif yöneticisinin oda doluluk oranları, ürün grubu bazında kabul/red dağılımı ve aylık fire oranlarını özet/istisna raporu (`R-01`) olarak alabilmesi. | Görüşme-2 (S5), Anket (S8: %100), Excel Çizelgesi | Yüksek | R3 |
| **İ-10** | Parti kodu üzerinden kabulden kaliteye, soğuk odaya, sevkiyat kalemine ve alıcı firmaya kadar uçtan uca geriye dönük izlenebilirlik ve kısıt bütünlüğü sağlanması. | Görüşme-1 (S3), Görüşme-2 (S5), Belge İnceleme | Yüksek | R1, R2, R3 |

*Tablo 2.3 (Çizelge 6.2 formatı): İhtiyaç Analizi ve İzlenebilirlik Tablosu.*
