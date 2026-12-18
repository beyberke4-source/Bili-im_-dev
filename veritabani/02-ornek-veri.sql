-- =============================================================================
-- Cukurova Bereket Tarim Satis Kooperatifi Soguk Hava Tesisi
-- Ornek Veri Seti (Tum tablolarda en az 5 anlamli Turkce kooperatif kaydi)
-- Dosya: veritabani/02-ornek-veri.sql
-- =============================================================================

PRAGMA foreign_keys = ON;

-- 1. URETICI (8 ortak ciftci)
INSERT INTO URETICI (uyelik_no, ad_soyad, tc_vergi_no, telefon, koy_mahalle, aktif_mi, kayit_tarihi) VALUES
('KOOP-001', 'Ahmet Yilmaz',     '12345678901', '0532-411-1001', 'Misis / Yuregir',      1, '2024-03-15'),
('KOOP-002', 'Fatma Demir',      '23456789012', '0533-412-1002', 'Solakli / Yuregir',    1, '2024-04-02'),
('KOOP-003', 'Mustafa Kaya',     '34567890123', '0535-413-1003', 'Camili / Seyhan',      1, '2024-05-18'),
('KOOP-004', 'Ayse Sahin',       '45678901234', '0542-414-1004', 'Karayusuflu / Seyhan', 1, '2024-06-11'),
('KOOP-005', 'Hasan Celik',      '56789012345', '0543-415-1005', 'Yakapinar / Yuregir',  1, '2025-01-20'),
('KOOP-006', 'Zeynep Aydin',     '67890123456', '0544-416-1006', 'Gokceli / Seyhan',     1, '2025-02-09'),
('KOOP-007', 'Ibrahim Ozkan',    '78901234567', '0545-417-1007', 'Abdioğlu / Yuregir',   1, '2025-03-22'),
('KOOP-008', 'Emine Arslan',     '89012345678', '0546-418-1008', 'Kucukdikili / Seyhan', 1, '2025-09-05');

-- 2. DEPO_ODASI (8 bagimsiz soguk hava odasi, toplam 2.400.000 kg = 2.400 ton kapasite)
INSERT INTO DEPO_ODASI (oda_kodu, oda_adi, urun_grubu_uygun, hedef_sicaklik_c, anlik_sicaklik_c, hedef_nem_yuzde, kapasite_kg, dolu_kg, durum) VALUES
('ODA-01', 'Narenciye Soguk Odasi 1',       'Narenciye',        4.0,  4.2, 88.0, 350000.0, 35000.0, 'AKTIF'),
('ODA-02', 'Narenciye Soguk Odasi 2',       'Narenciye',        4.5,  4.6, 87.0, 350000.0, 30000.0, 'AKTIF'),
('ODA-03', 'Nar Muhafaza Odasi 1',          'Nar',              6.0,  6.1, 90.0, 300000.0, 26000.0, 'AKTIF'),
('ODA-04', 'Nar Muhafaza Odasi 2',          'Nar',              6.0,  6.3, 90.0, 300000.0, 15000.0, 'AKTIF'),
('ODA-05', 'Yas Sebze On Sogutma Odasi',    'Yas Sebze',        2.0,  2.1, 93.0, 250000.0,  7000.0, 'AKTIF'),
('ODA-06', 'Yas Sebze Uzun Depo Odasi',     'Yas Sebze',        2.5,  2.7, 92.0, 250000.0, 10000.0, 'AKTIF'),
('ODA-07', 'Cekirdekli Meyve Odasi 1',      'Cekirdekli Meyve', 0.5,  0.6, 91.0, 300000.0, 18000.0, 'AKTIF'),
('ODA-08', 'Cekirdekli Meyve Odasi 2',      'Cekirdekli Meyve', 0.5, 11.5, 80.0, 300000.0,     0.0, 'BAKIMDA');

-- 3. URUN_PARTI (12 parti: DEPODA, KISMI_SEVK, TUKENDI, BEKLEMEDE, RED_FIRE tum durumlar)
INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) VALUES
('PRT-2026-0001', 1, 1,    'Washington Portakal', 'Narenciye',        '2026-12-01 09:15', '2027-02-15', 19200.0, 1200.0, 18000.0,     0.0, 'TUKENDI'),
('PRT-2026-0002', 2, 1,    'W. Murcott Mandarin', 'Narenciye',        '2026-12-05 10:30', '2027-01-20', 26500.0, 1500.0, 25000.0, 15000.0, 'KISMI_SEVK'),
('PRT-2026-0003', 3, 2,    'Enterdonat Limon',    'Narenciye',        '2026-12-08 11:00', '2027-03-01', 32000.0, 2000.0, 30000.0, 30000.0, 'DEPODA'),
('PRT-2026-0004', 4, 3,    'Hicaz Nar',           'Nar',              '2026-12-09 14:20', '2027-02-28', 23400.0, 1400.0, 22000.0, 12000.0, 'KISMI_SEVK'),
('PRT-2026-0005', 5, 4,    'Hicaz Nar',           'Nar',              '2026-12-10 08:45', '2027-01-05', 16000.0, 1000.0, 15000.0, 15000.0, 'DEPODA'),
('PRT-2026-0006', 6, 5,    'Salkim Domates',      'Yas Sebze',        '2026-12-12 07:50', '2026-12-28', 13200.0, 1200.0, 12000.0,  7000.0, 'KISMI_SEVK'),
('PRT-2026-0007', 7, 6,    'Kapya Biber',         'Yas Sebze',        '2026-12-14 09:10', '2027-01-02', 10800.0,  800.0, 10000.0, 10000.0, 'DEPODA'),
('PRT-2026-0008', 8, 7,    'J.H. Hale Seftali',   'Cekirdekli Meyve', '2026-12-15 13:40', '2027-01-10', 19000.0, 1000.0, 18000.0, 18000.0, 'DEPODA'),
('PRT-2026-0009', 1, NULL, 'W. Murcott Mandarin', 'Narenciye',        '2026-12-16 15:00', '2027-01-15',  8500.0,  500.0,  8000.0,  8000.0, 'RED_FIRE'),
('PRT-2026-0010', 3, NULL, 'Enterdonat Limon',    'Narenciye',        '2026-12-18 08:30', '2027-03-10', 14800.0,  800.0, 14000.0, 14000.0, 'BEKLEMEDE'),
('PRT-2026-0011', 2, 1,    'Washington Portakal', 'Narenciye',        '2026-12-16 11:20', '2027-02-20', 21200.0, 1200.0, 20000.0, 20000.0, 'DEPODA'),
('PRT-2026-0012', 4, 3,    'Devedisi Nar',        'Nar',              '2026-12-17 10:10', '2027-03-05', 14900.0,  900.0, 14000.0, 14000.0, 'DEPODA');

-- 4. KALITE_KONTROL (11 muayene kaydi; PRT-2026-0010 henuz muayene bekliyor)
INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama) VALUES
(1,  '2026-12-01 09:30', 'Selin Yildiz', 14.2, 86.0, 11.4,  2.1, 'A',   'KABUL',        'Ihracat kalitesinde, kabuk hasari dusuk.'),
(2,  '2026-12-05 10:45', 'Selin Yildiz', 15.0, 85.0, 12.1,  3.5, 'A',   'KABUL',        'Renk ve brix degerleri standart ustu.'),
(3,  '2026-12-08 11:15', 'Burak Aksoy',  13.8, 84.0,  8.5,  2.8, 'A',   'KABUL',        'Temiz, sararma homojen.'),
(4,  '2026-12-09 14:35', 'Selin Yildiz', 16.4, 88.0, 15.2,  4.0, 'A',   'KABUL',        'Catlak orani sinir altinda, uzun depolamaya uygun.'),
(5,  '2026-12-10 09:00', 'Burak Aksoy',  17.5, 89.0, 14.0,  9.5, 'C',   'SARTLI_KABUL', 'Yuzeysel kabuk catlagi mevcut; oncelikli sevk (FEFO) isaretlendi.'),
(6,  '2026-12-12 08:10', 'Selin Yildiz', 12.6, 91.0,  5.8,  6.2, 'B',   'SARTLI_KABUL', 'Hafif ezilme mevcut, 15 gun icinde cikis onerilir.'),
(7,  '2026-12-14 09:25', 'Burak Aksoy',  11.8, 90.0,  6.4,  1.9, 'A',   'KABUL',        'Etli ve sert, mekanik hasar yok.'),
(8,  '2026-12-15 14:00', 'Selin Yildiz', 10.5, 89.0, 11.8,  3.2, 'A',   'KABUL',        'On sogutma sonrasi ODA-07 ye alindi.'),
(9,  '2026-12-16 15:20', 'Burak Aksoy',  24.5, 92.0, 10.2, 21.5, 'RED', 'RED',          'Ic sicaklik > 22 C ve hasar > %15; curume riski nedeniyle RED_FIRE.'),
(11, '2026-12-16 11:35', 'Selin Yildiz', 13.5, 87.0, 11.9,  2.4, 'A',   'KABUL',        'Standart kabul.'),
(12, '2026-12-17 10:25', 'Burak Aksoy',  15.1, 88.0, 14.8,  3.1, 'A',   'KABUL',        'Depolamaya uygun.');

-- 5. SEVKIYAT (7 sevkiyat emri; tum onay durumlari temsil edilir)
INSERT INTO SEVKIYAT (sevkiyat_no, alici_firma, arac_plaka, hedef_sicaklik_c, planlanan_tarih, cikis_tarihi, onay_durumu, olusturan_sorumlu, onaylayan_yonetici) VALUES
('SVK-2026-0001', 'Akdeniz Gida A.S.',       '01 CBK 101', 4.0, '2026-12-10', '2026-12-10 14:30', 'SEVK_EDILDI',   'Selin Yildiz', 'Kemal Karahan'),
('SVK-2026-0002', 'Mersin Liman Lojistik',   '33 MLL 204', 3.5, '2026-12-14', '2026-12-14 16:00', 'SEVK_EDILDI',   'Burak Aksoy',  'Kemal Karahan'),
('SVK-2026-0003', 'Anadolu Tarim Market',    '06 ATM 312', 6.0, '2026-12-15', '2026-12-15 11:15', 'SEVK_EDILDI',   'Selin Yildiz', 'Kemal Karahan'),
('SVK-2026-0004', 'Baskent Hal Komisyon',    '06 BHK 418', 6.0, '2026-12-19', NULL,               'ONAYLANDI',     'Burak Aksoy',  'Kemal Karahan'),
('SVK-2026-0005', 'Ege Yas Meyve Ihracat',   '35 EYM 509', 4.5, '2026-12-20', NULL,               'ONAY_BEKLIYOR', 'Selin Yildiz', NULL),
('SVK-2026-0006', 'Adana Merkez Toptanci',   '01 AMT 620', 2.5, '2026-12-21', NULL,               'TASLAK',        'Burak Aksoy',  NULL),
('SVK-2026-0007', 'Trakya Soguk Zincir',     '34 TSZ 711', 0.5, '2026-12-18', NULL,               'IPTAL',         'Selin Yildiz', 'Kemal Karahan');

-- 6. SEVKIYAT_KALEMI (10 kalem; coklu parti iceren sevkiyatlar dahil)
INSERT INTO SEVKIYAT_KALEMI (sevkiyat_id, parti_id, sevk_kg, birim_fiyat_tl, kalem_notu) VALUES
(1, 1, 18000.0, 24.50, 'Tam parti cikisi (18 ton portakal)'),
(2, 2, 10000.0, 28.00, 'Kismi cikis - palet 1..10'),
(2, 6,  5000.0, 32.00, 'Oncelikli sartli kabul domates cikisi'),
(3, 4, 10000.0, 35.00, 'Ilk parti nar sevkiyati'),
(4, 5, 12000.0, 31.00, 'SARTLI_KABUL nar - FEFO oncelikli cikis'),
(4, 4,  5000.0, 36.00, 'A kalite nar tamamlama kalemi'),
(5, 3, 15000.0, 26.50, 'Limon ihracat siparisi'),
(5, 2,  8000.0, 29.00, 'Mandarin ihracat karma yukleme'),
(6, 7,  6000.0, 38.00, 'Taslak kapya biber siparisi'),
(7, 8,  4000.0, 42.00, 'Alici arac gecikmesi nedeniyle iptal edildi');
