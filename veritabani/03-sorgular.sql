-- =============================================================================
-- Cukurova Bereket Tarim Satis Kooperatifi Soguk Hava Tesisi
-- Is ve Raporlama Sorgulari (R-01 Rapor Sorgusu dahil 5 sorgu)
-- Dosya: veritabani/03-sorgular.sql
-- =============================================================================

-- SORGU 1 (R-01 Rapor Tasarimi Bolum A): Oda Bazli Doluluk, Sicaklik Sapmasi ve Parti Ozeti
-- Kullanilan teknikler: Coklu LEFT JOIN, GROUP BY, HAVING, Agregasyon
SELECT
    d.oda_kodu,
    d.oda_adi,
    d.urun_grubu_uygun,
    d.durum AS oda_durumu,
    d.hedef_sicaklik_c,
    d.anlik_sicaklik_c,
    ROUND(ABS(d.anlik_sicaklik_c - d.hedef_sicaklik_c), 2) AS sicaklik_sapma_c,
    d.kapasite_kg,
    d.dolu_kg,
    ROUND(d.dolu_kg * 100.0 / d.kapasite_kg, 2) AS doluluk_orani_yuzde,
    COUNT(CASE WHEN p.parti_durumu IN ('DEPODA', 'KISMI_SEVK') THEN 1 END) AS aktif_parti_sayisi,
    COUNT(CASE WHEN k.sonuc = 'SARTLI_KABUL' AND p.parti_durumu IN ('DEPODA', 'KISMI_SEVK') THEN 1 END) AS sartli_parti_sayisi
FROM DEPO_ODASI d
LEFT JOIN URUN_PARTI p ON p.oda_id = d.oda_id
LEFT JOIN KALITE_KONTROL k ON k.parti_id = p.parti_id
GROUP BY
    d.oda_id, d.oda_kodu, d.oda_adi, d.urun_grubu_uygun,
    d.durum, d.hedef_sicaklik_c, d.anlik_sicaklik_c, d.kapasite_kg, d.dolu_kg
HAVING d.kapasite_kg > 0
ORDER BY doluluk_orani_yuzde DESC, d.oda_kodu ASC;

-- SORGU 2 (R-01 Rapor Tasarimi Bolum B): Urun Grubu Bazli Kalite, Kabul ve Fire Analizi
-- Kullanilan teknikler: JOIN, GROUP BY, HAVING, Kosullu Agregasyon (I-09)
SELECT
    p.urun_grubu,
    COUNT(p.parti_id) AS toplam_parti_sayisi,
    ROUND(SUM(p.net_kg), 2) AS toplam_kabul_net_kg,
    ROUND(SUM(CASE WHEN k.sonuc = 'KABUL' THEN p.net_kg ELSE 0 END), 2) AS tam_kabul_kg,
    ROUND(SUM(CASE WHEN k.sonuc = 'SARTLI_KABUL' THEN p.net_kg ELSE 0 END), 2) AS sartli_kabul_kg,
    ROUND(SUM(CASE WHEN p.parti_durumu = 'RED_FIRE' THEN p.net_kg ELSE 0 END), 2) AS red_fire_kg,
    ROUND(
        SUM(CASE WHEN p.parti_durumu = 'RED_FIRE' THEN p.net_kg ELSE 0 END) * 100.0
        / NULLIF(SUM(p.net_kg), 0),
        2
    ) AS fire_orani_yuzde,
    ROUND(AVG(k.hasar_yuzde), 2) AS ort_hasar_yuzde
FROM URUN_PARTI p
LEFT JOIN KALITE_KONTROL k ON k.parti_id = p.parti_id
GROUP BY p.urun_grubu
HAVING COUNT(p.parti_id) >= 1
ORDER BY fire_orani_yuzde DESC, toplam_kabul_net_kg DESC;

-- SORGU 3 (Coklu JOIN - 5 Tablo): Uctan Uca Sevkiyat ve Parti Izlenebilirlik Listesi (I-07, I-10)
SELECT
    s.sevkiyat_no,
    s.alici_firma,
    s.arac_plaka,
    s.planlanan_tarih,
    s.onay_durumu,
    COALESCE(s.onaylayan_yonetici, '-') AS onaylayan_yonetici,
    p.parti_kodu,
    u.ad_soyad AS uretici_adi,
    COALESCE(d.oda_kodu, 'YOK') AS cikis_odasi,
    p.urun_adi,
    COALESCE(k.kalite_sinifi, '-') AS kalite_sinifi,
    sk.sevk_kg,
    sk.birim_fiyat_tl,
    ROUND(sk.sevk_kg * sk.birim_fiyat_tl, 2) AS kalem_tutari_tl
FROM SEVKIYAT s
INNER JOIN SEVKIYAT_KALEMI sk ON sk.sevkiyat_id = s.sevkiyat_id
INNER JOIN URUN_PARTI p       ON p.parti_id = sk.parti_id
INNER JOIN URETICI u          ON u.uretici_id = p.uretici_id
LEFT JOIN  DEPO_ODASI d       ON d.oda_id = p.oda_id
LEFT JOIN  KALITE_KONTROL k   ON k.parti_id = p.parti_id
ORDER BY s.planlanan_tarih DESC, s.sevkiyat_no ASC, p.parti_kodu ASC;

-- SORGU 4 (FEFO + Sartli Kabul Oncelikli Sevk Listesi - I-06, I-07)
SELECT
    p.parti_kodu,
    p.urun_adi,
    p.urun_grubu,
    d.oda_kodu,
    k.sonuc AS kalite_sonucu,
    k.kalite_sinifi,
    k.hasar_yuzde,
    p.son_tuketim_tarihi,
    p.kalan_kg,
    p.parti_durumu,
    CASE
        WHEN k.sonuc = 'SARTLI_KABUL' THEN '1-ONCELIKLI (SARTLI KABUL)'
        ELSE '2-STANDART (FEFO)'
    END AS sevk_onceligi
FROM URUN_PARTI p
INNER JOIN DEPO_ODASI d     ON d.oda_id = p.oda_id
INNER JOIN KALITE_KONTROL k ON k.parti_id = p.parti_id
WHERE p.parti_durumu IN ('DEPODA', 'KISMI_SEVK')
  AND p.kalan_kg > 0
ORDER BY
    CASE WHEN k.sonuc = 'SARTLI_KABUL' THEN 0 ELSE 1 END ASC,
    p.son_tuketim_tarihi ASC;

-- SORGU 5 (Uretici Seffaflik ve Stok Ozeti - I-08, GROUP BY + HAVING)
SELECT
    u.uyelik_no,
    u.ad_soyad,
    u.koy_mahalle,
    COUNT(p.parti_id) AS teslim_parti_sayisi,
    ROUND(SUM(p.net_kg), 2) AS toplam_teslim_net_kg,
    ROUND(SUM(CASE WHEN p.parti_durumu IN ('DEPODA', 'KISMI_SEVK') THEN p.kalan_kg ELSE 0 END), 2) AS depodaki_kalan_kg,
    ROUND(SUM(CASE WHEN p.parti_durumu = 'RED_FIRE' THEN p.net_kg ELSE 0 END), 2) AS red_fire_kg,
    ROUND(AVG(k.hasar_yuzde), 2) AS ort_hasar_yuzde
FROM URETICI u
INNER JOIN URUN_PARTI p     ON p.uretici_id = u.uretici_id
LEFT JOIN  KALITE_KONTROL k ON k.parti_id = p.parti_id
GROUP BY u.uretici_id, u.uyelik_no, u.ad_soyad, u.koy_mahalle
HAVING SUM(p.net_kg) > 0
ORDER BY toplam_teslim_net_kg DESC;
