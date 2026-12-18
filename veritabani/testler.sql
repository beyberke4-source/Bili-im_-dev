-- =============================================================================
-- Cukurova Bereket Tarim Satis Kooperatifi Soguk Hava Tesisi
-- Test Senaryolari SQL Referans Dosyasi (T-01 .. T-10)
-- Not: Hata uretmesi beklenen negatif testler Python calistiricisinda tek tek
--      SAVEPOINT/try-except altinda calistirilip beklenen hata yakalanir.
-- Dosya: veritabani/testler.sql
-- =============================================================================

-- T-01 (I-01, I-02 | Akis: Q_URETICI=Hayir -> Yeni Uretici, Q_RED=Hayir, Q_SARTLI=Hayir, Q_ODA_UYGUN=Evet, Q_KAPASITE=Evet)
INSERT INTO URETICI (uyelik_no, ad_soyad, tc_vergi_no, telefon, koy_mahalle, aktif_mi, kayit_tarihi)
VALUES ('KOOP-009', 'Mehmet Kara', '90123456789', '0547-419-1009', 'Dogankent / Yuregir', 1, '2026-12-18');

INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu)
VALUES ('PRT-2026-0013', (SELECT uretici_id FROM URETICI WHERE uyelik_no='KOOP-009'), NULL, 'Washington Portakal', 'Narenciye', '2026-12-18 10:00', '2027-02-25', 10500.0, 500.0, 10000.0, 10000.0, 'BEKLEMEDE');

INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama)
VALUES ((SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0013'), '2026-12-18 10:15', 'Selin Yildiz', 14.0, 86.0, 12.0, 2.0, 'A', 'KABUL', 'T-01 temiz kabul');

UPDATE URUN_PARTI SET oda_id = 1, parti_durumu = 'DEPODA' WHERE parti_kodu = 'PRT-2026-0013';
UPDATE DEPO_ODASI SET dolu_kg = dolu_kg + 10000.0 WHERE oda_id = 1;

-- T-02 (I-01, I-10 | Negatif Test: Olmayan FK uretici_id=999 ve tekrar eden uyelik_no)
-- Beklenen: FOREIGN KEY constraint failed / UNIQUE constraint failed
-- INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu)
-- VALUES ('PRT-ERR-FK', 999, NULL, 'Limon', 'Narenciye', '2026-12-18 10:30', '2027-02-01', 1000.0, 100.0, 900.0, 900.0, 'BEKLEMEDE');

-- T-03 (I-03, I-06 | Akis: Q_RED=Evet -> RED_FIRE, oda_id=NULL ve odaya yerlestirme engeli)
INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu)
VALUES ('PRT-2026-0014', 1, NULL, 'Enterdonat Limon', 'Narenciye', '2026-12-18 11:00', '2027-01-30', 5300.0, 300.0, 5000.0, 5000.0, 'BEKLEMEDE');

INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama)
VALUES ((SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0014'), '2026-12-18 11:10', 'Burak Aksoy', 23.0, 91.0, 9.0, 18.5, 'RED', 'RED', 'T-03 hasar > %15 ve sicaklik > 22 C');

UPDATE URUN_PARTI SET parti_durumu = 'RED_FIRE', oda_id = NULL WHERE parti_kodu = 'PRT-2026-0014';
-- Ardindan odaya yerlestirme denemesi (NEGATIF): UPDATE URUN_PARTI SET oda_id = 1, parti_durumu = 'DEPODA' WHERE parti_kodu = 'PRT-2026-0014'; -> HATA_KALITE_RED!

-- T-04 (I-03, I-06 | Akis: Q_SARTLI=Evet -> SARTLI_KABUL, sinif C, odaya yerlestirme)
INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu)
VALUES ('PRT-2026-0015', 4, NULL, 'Hicaz Nar', 'Nar', '2026-12-18 11:30', '2027-01-03', 8500.0, 500.0, 8000.0, 8000.0, 'BEKLEMEDE');

INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama)
VALUES ((SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0015'), '2026-12-18 11:40', 'Selin Yildiz', 16.0, 88.0, 14.5, 11.0, 'C', 'SARTLI_KABUL', 'T-04 %11 hasar -> SARTLI_KABUL');

UPDATE URUN_PARTI SET oda_id = 3, parti_durumu = 'DEPODA' WHERE parti_kodu = 'PRT-2026-0015';
UPDATE DEPO_ODASI SET dolu_kg = dolu_kg + 8000.0 WHERE oda_id = 3;

-- T-05..T-10 tam senaryo ve negatif kisit dogrulamalari veritabani/calistir_ve_dogrula.py icinde calistirilir.
