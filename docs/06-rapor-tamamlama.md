# Rapor Tamamlama Bölümleri

Bu belge; Sistem Tasarım Dosyası'nın **Yönetici Özeti**, **Değerlendirme (Sınırlılıklar ve Gelecek Çalışmalar)**, **Kaynakça**, **Ekler Dizini** ve **Yapay Zekâ Kullanım Beyanı** bölümlerini içermektedir.

---

## Yönetici Özeti

**Çukurova Bereket Tarım Satış Kooperatifi Soğuk Hava Tesisi** (142 kayıtlı üretici ortak, 14 personel, 8 bağımsız soğuk oda ve toplam 2.400 ton depolama kapasitesi); hasat dönemlerinde günlük 35–55 ürün kabulü ve 15–25 sevkiyat çıkışını kağıt **Kantar ve Ürün Kabul Defteri** ile birbirinden kopuk **Excel** çizelgeleri üzerinden yönetmektedir. Bu manuel yapı; aylık **%6,8** düzeyinde yüksek ürün firesine, ürün grubuna uygun olmayan sıcaklık rejimindeki odalara hatalı yerleştirmelere, kayıp parti fişlerine, FEFO/FIFO çıkış sırasının bozulmasına ve üreticilerin teslim ettikleri ürünlerin akıbetini görememesine yol açmaktadır.

Bu proje kapsamında, Prof. Dr. Oya H. Yüregir'in *Yönetim Bilişim Sistemleri Analiz ve Tasarım* metodolojisinin dört aşaması (Planlama, Analiz, Tasarım, Uygulama) uçtan uca uygulanarak bütünleşik bir **Ürün Kabul, Kalite Kontrol, Soğuk Oda Stok İzleme ve Sevkiyat Yönetim Sistemi** tasarlanmıştır. Planlama aşamasında yapılan Ağırlıklı Sıralama Analizi sonucunda üç seçenek arasından **Özel Yazılım Geliştirme (Alternatif A)** **8,65 / 10,00** puanla seçilmiş; Başabaş Noktası Analizi ise ilk `96.000 TL`'lik yatırımın aylık `24.000 TL` operasyonel tasarruf ile **4,0 ayın sonunda** kendini amorti edeceğini ortaya koymuştur.

Simüle görüşmeler, 8 soruluk 10 katılımcılı anket ve mevcut belge incelemeleri sonucunda **`İ-01`–`İ-10`** arasında 10 adet numaralı sistem ihtiyacı tanımlanmıştır. Analiz aşamasında 4 düzeyli İFAD, birbirine %100 dengeli 0. Düzey Bağlam ve 1. Düzey VAD diyagramları (7 giriş, 6 çıkış akışı, `D1..D6` depoları), 6 karar düğümlü Ürün Kabul/Oda Yerleştirme Akış Çizelgesi, $2^3 = 8$ kurallı Karar Tablosu, Yapısal İngilizce kuralları ile seçmeli RAD, Belge Akış ve UML Sınıf diyagramları oluşturulmuştur.

Veri modelleme ve fiziksel tasarım aşamasında çoka-çok ilişkiden arındırılmış, **3NF** normuna getirilen 6 ilişkisel tablo (`URETICI`, `DEPO_ODASI`, `URUN_PARTI`, `KALITE_KONTROL`, `SEVKIYAT`, `SEVKIYAT_KALEMI`) ve iş kurallarını veritabanı düzeyinde koruyan 4 tetikleyici **SQLite 3.50.4** üzerinde sıfır veritabanında test edilmiştir. Gerçek örnek verilerle çalıştırılan 5 sorgu ve akış çizelgesinin tüm dallarını kapsayan **10 test senaryosunun (`T-01`..`T-10`) tamamı %100 başarıyla** doğrulanmıştır. Tasarım aşamasında ise 3 kullanıcı rolüne (`Üretici`, `Depo ve Kalite Sorumlusu`, `Kooperatif Yöneticisi`) yönelik ortak tasarım diline sahip 6 ekran (`E-01`..`E-06`) ve 1 yönetim/istisna raporu (`R-01`), hazırlanan **Google Stitch** istemleri doğrultusunda etkileşimli HTML/CSS prototipi (`ekranlar/prototip.html`) ile görselleştirilmiş; tüm veri alanları Ekran–Veri ve Rapor–Veri Çapraz Listeleri ile doğrulanmıştır. Uygulamaya geçişte kesintisiz hasat operasyonunu korumak için **2 haftalık Paralel Geçiş** stratejisi benimsenmiştir. Sistemin devreye alınmasıyla aylık fire oranının **%2,5'in altına** düşürülmesi, parti izleme süresinin **5 saniyenin altına** inmesi ve üretici şeffaflığının tam sağlanması hedeflenmektedir.

---

## Değerlendirme: Sistemin Sınırlılıkları ve Gelecekte Eklenebilecekler

### Sistemin Mevcut Sınırlılıkları
1. **Sensör ve Kantar Donanım Entegrasyonu:** Önerilen tasarımın ilk fazında oda sıcaklıkları (`anlik_sicaklik_c`) ve kantar ağırlıkları (`brut_kg`, `dara_kg`) yetkili operatör (`R2`) tarafından arayüz üzerinden girilmekte veya seri port aracılığıyla aktarılmaktadır; soğutma kompresörlerine doğrudan PLC müdahalesi kapsam dışıdır.
2. **Eşzamanlılık ve Tek Merkez Ölçek Sınırı:** SQLite (`WAL` modu) tek tesis ve 14 personel için yüksek hız ve düşük bakım maliyeti sağlasa da, ileride birden fazla şube veya çok yüksek eşzamanlı yazma trafiği oluşması durumunda sunucu tabanlı bir VTYS gerekecektir.
3. **Resmi Portal ve Muhasebe Kopukluğu:** Sistem stok, kalite ve sevkiyat izlenebilirliğine odaklanmaktadır; çiftçi müstahsil makbuzu, banka hakediş ödemesi ve GİB e-İrsaliye / e-Fatura entegrasyonu bu sürümde yer almamaktadır.
4. **Çevrimdışı Mobil İşlem Kısıtı:** Soğuk oda içindeki yalıtımlı duvarlar Wi-Fi sinyalini zayıflatabildiğinden yerel ağ erişim noktalarının kesintisiz kapsama sağlaması zorunludur.

### Gelecekte Eklenebilecek Geliştirmeler
1. **IoT Sıcaklık ve Nem Sensörü Otomasyonu:** Her soğuk odaya yerleştirilecek MQTT/Modbus tabanlı kablosuz sensörlerle `DEPO_ODASI.anlik_sicaklik_c` değerinin her 5 dakikada bir otomatik güncellenmesi ve `±2°C` sapmada SMS/mobil anlık bildirim gönderilmesi.
2. **QR/Barkod Palet Etiketleme ve Mobil Okuyucu:** `E-03` kabulü sırasında her palete `PRT-2026-xxxx` QR etiketi basılarak sevkiyat yüklemesinde (`E-05`) el terminaliyle sıfır hata doğrulaması yapılması.
3. **GİB e-İrsaliye ve Üretici Hakediş Modülü:** Yönetici onaylı `SEVK_EDILDI` işlemlerinin doğrudan e-İrsaliye taslağına dönüştürülmesi ve kooperatif muhasebe/müstahsil modülüne bağlanması.
4. **Çok Şubeli Bulut / PostgreSQL Geçişi ve Tahminleme:** Kooperatifin yeni soğuk hava tesisleri açması durumunda veritabanının PostgreSQL'e taşınması ve geçmiş `KALITE_KONTROL` verileriyle raf ömrü/fire tahminleme algoritmalarının eklenmesi.

---

## Kaynakça

1. **Yüregir, O. H.** (2024). *Yönetim Bilişim Sistemleri Analiz ve Tasarım*. Adana: Çukurova Üniversitesi / Akademik Yayıncılık Ders Materyali ve Sistem Tasarımı Uygulama Rehberi.
2. **SQLite Consortium.** (2026). *SQLite Documentation: Constraints, Triggers, Foreign Keys and WAL Mode (v3.50)*. https://www.sqlite.org/docs.html
3. **Mermaid.js.** (2026). *Mermaid Diagramming and Charting Tool Documentation (Flowchart, ER, Gantt, Class Diagrams)*. https://mermaid.js.org/
4. **diagrams.net (draw.io).** (2026). *Structured Process, Role Activity (RAD) and Document Flow Modeling Guide*. https://www.drawio.com/
5. **Google.** (2026). *Google Stitch — AI-Powered UI Design & Prototyping Tool*. https://stitch.withgoogle.com/
6. **T.C. Tarım ve Orman Bakanlığı.** (2025). *Yaş Meyve ve Sebze Muhafaza ve Soğuk Zincir Depolama Standartları Rehberi*. Ankara.

---

## Ekler Dizini

Bu Sistem Tasarım Dosyası'nın ekler bölümünde aşağıdaki destekleyici çalışma dokümanları ve teknik çıktılar yer almaktadır:

* **Ek-A:** Simüle Veri Toplama Belgeleri — Görüşme Dökümleri (Görüşme 1 & 2), Anket Formu/Yanıt Tablosu ve Mevcut Belge İnceleme Örnekleri (`docs/02-simulasyon-ihtiyac.md`).
* **Ek-B:** Analiz ve Tasarım Diyagramlarının Kaynak Dosyaları — Mermaid (`diyagramlar/01..09.mmd`) ve draw.io (`drawio/belge-akis-diyagrami.drawio`, `drawio/rad-diyagrami.drawio`) kaynakları.
* **Ek-C:** Google Stitch Ekran Tanım Kartları ve Kopyala-Yapıştır İstem Listesi (`docs/stitch-prompts.md`).
* **Ek-D:** SQLite Veritabanı Betikleri ve Doğrulama Çıktıları — `veritabani/01-tablolar.sql`, `02-ornek-veri.sql`, `03-sorgular.sql`, `testler.sql` ve `veritabani/test-ciktilari.txt` (Sorgu 1–5 ve `T-01`..`T-10` gerçek çıktı kayıtları).

---

## Yapay Zekâ Kullanım Beyanı

Bu projede kullanılan yapay zekâ araçları, kullanım amaçları, verilen istem özetleri ve üretilen çıktılar üzerinde yapılan insan/analist doğrulama ve düzenlemeleri şeffaflık ilkesi gereğince aşağıdaki tabloda beyan edilmiştir:

| Kullanılan Yapay Zekâ Aracı | Kullanım Amacı | Verilen İstem / Kullanım Özeti | Üretilen Sonuç Üzerinde Yapılan Değişiklikler ve Doğrulama |
| :--- | :--- | :--- | :--- |
| **Üretken Yapay Zekâ Asistanı (Metin & Analiz)** | Planlama tabloları (SWOT, KBF, Ağırlıklı Sıralama, Başabaş), simülasyon görüşme/anket metinleri, Karar Tablosu, Yapısal İngilizce ve rapor bölümlerinin taslak üretimi | *"Çukurova Bereket Tarım Kooperatifi Soğuk Hava Tesisi senaryosu için Oya H. Yüregir YBS Analiz ve Tasarım kitabına uygun 10 ihtiyaçlı planlama, simüle görüşme ve analiz belgeleri oluştur."* | Tüm kurum rakamları (8 oda, 2.400 ton, 142 ortak), ağırlık toplamları (`1,00`), başabaş hesabı (`4,0 ay`) ve `İ-01..İ-10` izlenebilirlik kodları tek tek kontrol edilip düzeltildi; simülasyon belgelerine açıkça `SİMÜLASYON` etiketi eklendi. |
| **Üretken Yapay Zekâ (Mermaid & draw.io XML Üretimi)** | İFAD, Bağlam VAD, 1. Düzey VAD, VİD, Akış Çizelgesi, Ekran Hiyerarşisi, Karar Ağacı, UML Sınıf ve draw.io RAD/Belge Akış diyagramlarının sözdizimi üretimi | *"SPEC.md ve Veri Sözlüğü ile uyumlu Mermaid diyagram kodları ve geçerli draw.io XML şemaları üret."* | Bağlam VAD ile 1. Düzey VAD arasındaki 7 giriş / 6 çıkış dengesi elle denetlendi, VAD'daki karar/döngü yasakları doğrulandı, VİD'deki çoka-çok ilişki `SEVKIYAT_KALEMI` ara tablosuna çevrildi ve tüm diyagramlar PNG olarak render edilip görsel olarak incelendi. |
| **Üretken Yapay Zekâ (SQLite DDL/DML & Test Betikleri)** | `01-tablolar.sql`, `02-ornek-veri.sql`, `03-sorgular.sql` ve `T-01..T-10` doğrulama testlerinin oluşturulması | *"6 tablo için 3NF uyumlu SQLite DDL, her tabloya >=5 örnek kayıt, R-01 GROUP BY/HAVING sorguları ve iş kurallarını sınayan tetikleyici/kısıt testleri yaz."* | Tüm betikler boş SQLite 3.50.4 veritabanında `calistir_ve_dogrula.py` ile bizzat çalıştırıldı; eksik kalan tetikleyici/kısıt kontrolleri gerçek hata mesajları alınana kadar güncellendi ve çıktı logları `test-ciktilari.txt` dosyasına kaydedildi. |
| **Google Stitch İstemleri ve Etkileşimli HTML/CSS Prototip Üretimi** | `E-01`..`E-06` ve `R-01` masaüstü web arayüzü ekran tasarımlarının görsel prototiplerinin üretilmesi | `docs/stitch-prompts.md` belgesindeki Ortak Tasarım Dili (`#0F2942` / `#0284C7` / `#F4F7FA`, Türkçe etiketler ve Veri Sözlüğü alan adları) istemleri | Google Stitch web aracına erişim kısıtı nedeniyle ekranlar, aynı Stitch istemleri ve Ekran Tanım Kartları esas alınarak `ekranlar/prototip.html` etkileşimli prototipinden `1440×900` PNG olarak üretilmiştir (istenirse Stitch PNG'leriyle değiştirilebilir). Tüm ekranlar Veri Sözlüğü alan adları, `test-ciktilari.txt` rakamları (`43.000 kg` sevk edilen vb.) ve Ekran–Veri Çapraz Listesi ile doğrulandı. |
