-- =============================================================================
-- Cukurova Bereket Tarim Satis Kooperatifi Soguk Hava Tesisi
-- Veritabani Sema Tanimlari (SQLite 3 uyumlu, 3NF)
-- Dosya: veritabani/01-tablolar.sql
-- =============================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS SEVKIYAT_KALEMI;
DROP TABLE IF EXISTS KALITE_KONTROL;
DROP TABLE IF EXISTS URUN_PARTI;
DROP TABLE IF EXISTS SEVKIYAT;
DROP TABLE IF EXISTS DEPO_ODASI;
DROP TABLE IF EXISTS URETICI;

-- 1. D1: URETICI
CREATE TABLE URETICI (
    uretici_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    uyelik_no     TEXT    NOT NULL UNIQUE,
    ad_soyad      TEXT    NOT NULL CHECK (length(trim(ad_soyad)) >= 3),
    tc_vergi_no   TEXT    NOT NULL UNIQUE CHECK (length(tc_vergi_no) IN (10, 11) AND tc_vergi_no NOT GLOB '*[^0-9]*'),
    telefon       TEXT    NOT NULL CHECK (length(trim(telefon)) >= 10),
    koy_mahalle   TEXT    NOT NULL CHECK (length(trim(koy_mahalle)) >= 2),
    aktif_mi      INTEGER NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0, 1)),
    kayit_tarihi  TEXT    NOT NULL CHECK (length(kayit_tarihi) >= 10)
);

-- 2. D2: DEPO_ODASI
CREATE TABLE DEPO_ODASI (
    oda_id            INTEGER PRIMARY KEY AUTOINCREMENT,
    oda_kodu          TEXT    NOT NULL UNIQUE,
    oda_adi           TEXT    NOT NULL,
    urun_grubu_uygun  TEXT    NOT NULL CHECK (urun_grubu_uygun IN ('Narenciye', 'Nar', 'Yas Sebze', 'Cekirdekli Meyve')),
    hedef_sicaklik_c  REAL    NOT NULL CHECK (hedef_sicaklik_c BETWEEN -5.0 AND 15.0),
    anlik_sicaklik_c  REAL    NOT NULL CHECK (anlik_sicaklik_c BETWEEN -10.0 AND 25.0),
    hedef_nem_yuzde   REAL    NOT NULL CHECK (hedef_nem_yuzde BETWEEN 70.0 AND 98.0),
    kapasite_kg       REAL    NOT NULL CHECK (kapasite_kg > 0),
    dolu_kg           REAL    NOT NULL DEFAULT 0 CHECK (dolu_kg >= 0 AND dolu_kg <= kapasite_kg),
    durum             TEXT    NOT NULL DEFAULT 'AKTIF' CHECK (durum IN ('AKTIF', 'BAKIMDA', 'DOLU'))
);

-- 3. D3: URUN_PARTI
CREATE TABLE URUN_PARTI (
    parti_id            INTEGER PRIMARY KEY AUTOINCREMENT,
    parti_kodu          TEXT    NOT NULL UNIQUE,
    uretici_id          INTEGER NOT NULL REFERENCES URETICI(uretici_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    oda_id              INTEGER NULL REFERENCES DEPO_ODASI(oda_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    urun_adi            TEXT    NOT NULL,
    urun_grubu          TEXT    NOT NULL CHECK (urun_grubu IN ('Narenciye', 'Nar', 'Yas Sebze', 'Cekirdekli Meyve')),
    kabul_tarihi        TEXT    NOT NULL CHECK (length(kabul_tarihi) >= 10),
    son_tuketim_tarihi  TEXT    NOT NULL CHECK (son_tuketim_tarihi >= substr(kabul_tarihi, 1, 10)),
    brut_kg             REAL    NOT NULL CHECK (brut_kg > 0),
    dara_kg             REAL    NOT NULL DEFAULT 0 CHECK (dara_kg >= 0 AND dara_kg < brut_kg),
    net_kg              REAL    NOT NULL CHECK (net_kg > 0 AND abs(net_kg - (brut_kg - dara_kg)) < 0.01),
    kalan_kg            REAL    NOT NULL CHECK (kalan_kg >= 0 AND kalan_kg <= net_kg),
    parti_durumu        TEXT    NOT NULL DEFAULT 'BEKLEMEDE' CHECK (parti_durumu IN ('BEKLEMEDE', 'DEPODA', 'KISMI_SEVK', 'TUKENDI', 'RED_FIRE')),
    CHECK (parti_durumu <> 'RED_FIRE' OR oda_id IS NULL),
    CHECK (parti_durumu <> 'BEKLEMEDE' OR oda_id IS NULL),
    CHECK (parti_durumu NOT IN ('DEPODA', 'KISMI_SEVK') OR (oda_id IS NOT NULL AND kalan_kg > 0)),
    CHECK (parti_durumu <> 'TUKENDI' OR kalan_kg = 0)
);

-- 4. D4: KALITE_KONTROL
CREATE TABLE KALITE_KONTROL (
    kontrol_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    parti_id       INTEGER NOT NULL REFERENCES URUN_PARTI(parti_id) ON DELETE CASCADE ON UPDATE CASCADE,
    kontrol_tarihi TEXT    NOT NULL CHECK (length(kontrol_tarihi) >= 10),
    sorumlu_adi    TEXT    NOT NULL,
    ic_sicaklik_c  REAL    NOT NULL CHECK (ic_sicaklik_c BETWEEN -5.0 AND 35.0),
    nem_yuzde      REAL    NOT NULL CHECK (nem_yuzde BETWEEN 40.0 AND 100.0),
    brix_orani     REAL    NOT NULL CHECK (brix_orani BETWEEN 1.0 AND 30.0),
    hasar_yuzde    REAL    NOT NULL CHECK (hasar_yuzde BETWEEN 0.0 AND 100.0),
    kalite_sinifi  TEXT    NOT NULL CHECK (kalite_sinifi IN ('A', 'B', 'C', 'RED')),
    sonuc          TEXT    NOT NULL CHECK (sonuc IN ('KABUL', 'SARTLI_KABUL', 'RED')),
    aciklama       TEXT,
    CHECK ((sonuc = 'RED' AND kalite_sinifi = 'RED') OR (sonuc <> 'RED' AND kalite_sinifi <> 'RED')),
    CHECK ((hasar_yuzde <= 15.0 AND ic_sicaklik_c <= 22.0) OR sonuc = 'RED'),
    CHECK (hasar_yuzde <= 5.0 OR hasar_yuzde > 15.0 OR ic_sicaklik_c > 22.0 OR sonuc = 'SARTLI_KABUL')
);

-- 5. D5: SEVKIYAT
CREATE TABLE SEVKIYAT (
    sevkiyat_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    sevkiyat_no         TEXT    NOT NULL UNIQUE,
    alici_firma         TEXT    NOT NULL,
    arac_plaka          TEXT    NOT NULL,
    hedef_sicaklik_c    REAL    NOT NULL CHECK (hedef_sicaklik_c BETWEEN -5.0 AND 15.0),
    planlanan_tarih     TEXT    NOT NULL,
    cikis_tarihi        TEXT,
    onay_durumu         TEXT    NOT NULL DEFAULT 'TASLAK' CHECK (onay_durumu IN ('TASLAK', 'ONAY_BEKLIYOR', 'ONAYLANDI', 'SEVK_EDILDI', 'IPTAL')),
    olusturan_sorumlu   TEXT    NOT NULL,
    onaylayan_yonetici  TEXT,
    CHECK (onay_durumu <> 'SEVK_EDILDI' OR (onaylayan_yonetici IS NOT NULL AND cikis_tarihi IS NOT NULL))
);

-- 6. D6: SEVKIYAT_KALEMI (URUN_PARTI <-> SEVKIYAT M:N cozum tablosu)
CREATE TABLE SEVKIYAT_KALEMI (
    kalem_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    sevkiyat_id     INTEGER NOT NULL REFERENCES SEVKIYAT(sevkiyat_id) ON DELETE CASCADE ON UPDATE CASCADE,
    parti_id        INTEGER NOT NULL REFERENCES URUN_PARTI(parti_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    sevk_kg         REAL    NOT NULL CHECK (sevk_kg > 0),
    birim_fiyat_tl  REAL    NOT NULL CHECK (birim_fiyat_tl > 0),
    kalem_notu      TEXT,
    UNIQUE (sevkiyat_id, parti_id)
);

-- Performans Indeksleri
CREATE INDEX idx_urun_parti_uretici ON URUN_PARTI(uretici_id);
CREATE INDEX idx_urun_parti_oda     ON URUN_PARTI(oda_id);
CREATE INDEX idx_urun_parti_durum   ON URUN_PARTI(parti_durumu, son_tuketim_tarihi);
CREATE INDEX idx_kalite_parti       ON KALITE_KONTROL(parti_id);
CREATE INDEX idx_sevkiyat_durum     ON SEVKIYAT(onay_durumu, planlanan_tarih);
CREATE INDEX idx_kalem_parti        ON SEVKIYAT_KALEMI(parti_id);

-- =============================================================================
-- Is Kurallari Tetikleyicileri (Triggers)
-- =============================================================================

-- Kural 1 & 3 (INSERT): Odaya atanan partinin oda durumu, urun grubu uyumu ve kapasite kontrolu
CREATE TRIGGER trg_parti_oda_kontrol_insert
BEFORE INSERT ON URUN_PARTI
WHEN NEW.oda_id IS NOT NULL
BEGIN
    SELECT CASE
        WHEN (SELECT durum FROM DEPO_ODASI WHERE oda_id = NEW.oda_id) <> 'AKTIF'
        THEN RAISE(ABORT, 'HATA_ODA_PASIF: Secilen soguk oda AKTIF durumda degil (BAKIMDA veya DOLU).')
    END;
    SELECT CASE
        WHEN (SELECT urun_grubu_uygun FROM DEPO_ODASI WHERE oda_id = NEW.oda_id) <> NEW.urun_grubu
        THEN RAISE(ABORT, 'HATA_SICAKLIK_GRUP_UYUMSUZ: Parti urun grubu odanin hedef sicaklik grubuyla uyusmuyor.')
    END;
    SELECT CASE
        WHEN (SELECT COALESCE(SUM(kalan_kg), 0) FROM URUN_PARTI WHERE oda_id = NEW.oda_id) + NEW.kalan_kg
             > (SELECT kapasite_kg FROM DEPO_ODASI WHERE oda_id = NEW.oda_id)
        THEN RAISE(ABORT, 'HATA_KAPASITE_ASIMI: Oda kapasitesi asiliyor (dolu_kg + yeni_kg > kapasite_kg).')
    END;
END;

-- Kural 1 & 3 (UPDATE): Kalitesi RED olan partinin odaya yerlestirilmesini, yanlis grubu ve kapasite asimini engelle
CREATE TRIGGER trg_parti_oda_kontrol_update
BEFORE UPDATE OF oda_id, kalan_kg, parti_durumu ON URUN_PARTI
WHEN NEW.oda_id IS NOT NULL
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM KALITE_KONTROL
            WHERE parti_id = NEW.parti_id AND sonuc = 'RED'
        )
        THEN RAISE(ABORT, 'HATA_KALITE_RED: Kalite kontrolu RED olan parti soguk odaya yerlestirilemez.')
    END;
    SELECT CASE
        WHEN NEW.oda_id IS DISTINCT FROM OLD.oda_id
             AND (SELECT durum FROM DEPO_ODASI WHERE oda_id = NEW.oda_id) <> 'AKTIF'
        THEN RAISE(ABORT, 'HATA_ODA_PASIF: Secilen soguk oda AKTIF durumda degil.')
    END;
    SELECT CASE
        WHEN (SELECT urun_grubu_uygun FROM DEPO_ODASI WHERE oda_id = NEW.oda_id) <> NEW.urun_grubu
        THEN RAISE(ABORT, 'HATA_SICAKLIK_GRUP_UYUMSUZ: Parti urun grubu odanin hedef sicaklik grubuyla uyusmuyor.')
    END;
    SELECT CASE
        WHEN (SELECT COALESCE(SUM(kalan_kg), 0) FROM URUN_PARTI WHERE oda_id = NEW.oda_id AND parti_id <> NEW.parti_id) + NEW.kalan_kg
             > (SELECT kapasite_kg FROM DEPO_ODASI WHERE oda_id = NEW.oda_id)
        THEN RAISE(ABORT, 'HATA_KAPASITE_ASIMI: Oda kapasitesi asiliyor.')
    END;
END;

-- Kural 4: Sevkiyat kaleminde stok yeterliligi ve parti durumu kontrolu
CREATE TRIGGER trg_sevkiyat_kalemi_kontrol_insert
BEFORE INSERT ON SEVKIYAT_KALEMI
BEGIN
    SELECT CASE
        WHEN (SELECT parti_durumu FROM URUN_PARTI WHERE parti_id = NEW.parti_id) IN ('RED_FIRE', 'BEKLEMEDE')
        THEN RAISE(ABORT, 'HATA_PARTI_SEVK_EDILEMEZ: RED_FIRE veya BEKLEMEDE durumundaki parti sevkiyata eklenemez.')
    END;
    SELECT CASE
        WHEN (SELECT onay_durumu FROM SEVKIYAT WHERE sevkiyat_id = NEW.sevkiyat_id) IN ('TASLAK', 'ONAY_BEKLIYOR', 'ONAYLANDI')
             AND (SELECT parti_durumu FROM URUN_PARTI WHERE parti_id = NEW.parti_id) NOT IN ('DEPODA', 'KISMI_SEVK')
        THEN RAISE(ABORT, 'HATA_STOK_YOK: Yalnizca DEPODA veya KISMI_SEVK durumundaki partiler aktif sevkiyata eklenebilir.')
    END;
    SELECT CASE
        WHEN (SELECT onay_durumu FROM SEVKIYAT WHERE sevkiyat_id = NEW.sevkiyat_id) IN ('TASLAK', 'ONAY_BEKLIYOR', 'ONAYLANDI')
             AND NEW.sevk_kg > (SELECT kalan_kg FROM URUN_PARTI WHERE parti_id = NEW.parti_id)
        THEN RAISE(ABORT, 'HATA_YETERSIZ_STOK: Sevk miktari partinin kalan stokundan (kalan_kg) buyuk olamaz.')
    END;
END;

-- Kural 4: Yonetici onayi olmadan SEVK_EDILDI durumuna gecisi engelle
CREATE TRIGGER trg_sevkiyat_onay_kontrol_update
BEFORE UPDATE OF onay_durumu ON SEVKIYAT
WHEN NEW.onay_durumu = 'SEVK_EDILDI' AND OLD.onay_durumu <> 'ONAYLANDI'
BEGIN
    SELECT RAISE(ABORT, 'HATA_ONAYSIZ_CIKIS: Sevkiyat ONAYLANDI durumuna gecmeden SEVK_EDILDI yapilamaz.');
END;
