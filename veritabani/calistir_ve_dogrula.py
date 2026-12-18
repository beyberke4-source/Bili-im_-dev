"""
Cukurova Bereket Tarim Satis Kooperatifi Soguk Hava Tesisi
Sifirdan SQLite Veritabani Olusturma, Sorgu Calistirma ve Test Dogrulama Betigi.
Ciktilar veritabani/test-ciktilari.txt dosyasina kaydedilir.
"""

from __future__ import annotations

import pathlib
import sqlite3
import sys

BASE_DIR = pathlib.Path(__file__).resolve().parent
SQL_SCHEMA = BASE_DIR / "01-tablolar.sql"
SQL_SEED = BASE_DIR / "02-ornek-veri.sql"
SQL_QUERIES = BASE_DIR / "03-sorgular.sql"
DB_PATH = BASE_DIR / "kooperatif_depo.db"
OUT_PATH = BASE_DIR / "test-ciktilari.txt"


def format_table(headers: list[str], rows: list[tuple]) -> str:
    if not headers:
        return "(Sonuc satiri yok)"
    str_rows = [[str(v) if v is not None else "NULL" for v in r] for r in rows]
    widths = [len(h) for h in headers]
    for r in str_rows:
        for i, cell in enumerate(r):
            widths[i] = max(widths[i], len(cell))
    sep = "+-" + "-+-".join("-" * w for w in widths) + "-+"
    head = "| " + " | ".join(h.ljust(widths[i]) for i, h in enumerate(headers)) + " |"
    lines = [sep, head, sep]
    for r in str_rows:
        lines.append("| " + " | ".join(r[i].ljust(widths[i]) for i in range(len(headers))) + " |")
    lines.append(sep)
    return "\n".join(lines)


def split_sql_statements(sql_text: str) -> list[str]:
    stmts = []
    buf = []
    for line in sql_text.splitlines():
        stripped = line.strip()
        if stripped.startswith("--") or not stripped:
            continue
        buf.append(line)
        if stripped.endswith(";"):
            stmts.append("\n".join(buf))
            buf = []
    if buf:
        stmts.append("\n".join(buf))
    return stmts


def main() -> int:
    if DB_PATH.exists():
        DB_PATH.unlink()

    out_lines: list[str] = []
    log = out_lines.append

    log("=" * 84)
    log("CUKUROVA BEREKET TARIM KOOPERATIFI SOGUK HAVA DEPOSU — SQLITE DOGRULAMA RAPORU")
    log(f"SQLite Surumu : {sqlite3.sqlite_version}")
    log(f"Veritabani    : {DB_PATH.name} (Sifir/Bos DB uzerinden olusturuldu)")
    log("=" * 84)

    conn = sqlite3.connect(DB_PATH)
    conn.execute("PRAGMA foreign_keys = ON;")

    # 1. Sema ve Ornek Veri
    conn.executescript(SQL_SCHEMA.read_text(encoding="utf-8"))
    conn.executescript(SQL_SEED.read_text(encoding="utf-8"))

    tables = [
        r[0]
        for r in conn.execute(
            "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name"
        ).fetchall()
    ]
    log("\n[1] TABLO KAYIT SAYILARI (01-tablolar.sql + 02-ornek-veri.sql)")
    count_rows = []
    for t in tables:
        cnt = conn.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
        count_rows.append((t, cnt))
    log(format_table(["Tablo Adi", "Kayit Sayisi"], count_rows))

    # 2. Is ve Raporlama Sorgulari (03-sorgular.sql)
    log("\n[2] SORGU CIKTILARI (03-sorgular.sql)")
    queries = split_sql_statements(SQL_QUERIES.read_text(encoding="utf-8"))
    query_titles = [
        "SORGU 1 (R-01 Bolum A): Oda Bazli Doluluk, Sicaklik Sapmasi ve Parti Ozeti",
        "SORGU 2 (R-01 Bolum B): Urun Grubu Bazli Kalite, Kabul ve Fire Analizi",
        "SORGU 3 (5 Tablo JOIN): Uctan Uca Sevkiyat ve Parti Izlenebilirlik Listesi",
        "SORGU 4 (FEFO + Sartli): Oncelikli Sevk Adaylari Listesi",
        "SORGU 5 (GROUP BY + HAVING): Uretici Seffaflik ve Stok Ozeti",
    ]
    for idx, q in enumerate(queries):
        cur = conn.execute(q)
        headers = [d[0] for d in cur.description]
        rows = cur.fetchall()
        title = query_titles[idx] if idx < len(query_titles) else f"SORGU {idx + 1}"
        log(f"\n--- {title} ({len(rows)} satir) ---")
        log(format_table(headers, rows))

    # 3. Cizelge 8.3 Test Spesifikasyonu (T-01 .. T-10)
    log("\n[3] TEST SPESIFIKASYONU DOGRULAMA SONUCLARI (T-01 .. T-10)")
    results: list[tuple[str, str, str, str]] = []

    def run_test(test_no: str, title: str, fn) -> None:
        try:
            detail = fn()
            results.append((test_no, title, "BASARILI", detail))
        except Exception as exc:
            results.append((test_no, title, "BASARISIZ", str(exc)))

    # T-01: Yeni uretici + KABUL + uygun odaya yerlestirme
    def t01() -> str:
        conn.execute(
            "INSERT INTO URETICI (uyelik_no, ad_soyad, tc_vergi_no, telefon, koy_mahalle, aktif_mi, kayit_tarihi) "
            "VALUES ('KOOP-009', 'Mehmet Kara', '90123456789', '0547-419-1009', 'Dogankent / Yuregir', 1, '2026-12-18')"
        )
        uid = conn.execute("SELECT uretici_id FROM URETICI WHERE uyelik_no='KOOP-009'").fetchone()[0]
        conn.execute(
            "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
            "VALUES ('PRT-2026-0013', ?, NULL, 'Washington Portakal', 'Narenciye', '2026-12-18 10:00', '2027-02-25', 10500.0, 500.0, 10000.0, 10000.0, 'BEKLEMEDE')",
            (uid,),
        )
        pid = conn.execute("SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0013'").fetchone()[0]
        conn.execute(
            "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama) "
            "VALUES (?, '2026-12-18 10:15', 'Selin Yildiz', 14.0, 86.0, 12.0, 2.0, 'A', 'KABUL', 'T-01 temiz kabul')",
            (pid,),
        )
        conn.execute("UPDATE URUN_PARTI SET oda_id = 1, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
        conn.execute("UPDATE DEPO_ODASI SET dolu_kg = dolu_kg + 10000.0 WHERE oda_id = 1")
        conn.commit()
        dolu = conn.execute("SELECT dolu_kg FROM DEPO_ODASI WHERE oda_id = 1").fetchone()[0]
        return f"KOOP-009 ve PRT-2026-0013 KABUL edilip ODA-01'e alindi; yeni dolu_kg={dolu:.1f} kg."

    # T-02: FK ve UNIQUE ihlali
    def t02() -> str:
        fk_err = ""
        uq_err = ""
        try:
            conn.execute(
                "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
                "VALUES ('PRT-ERR-FK', 999, NULL, 'Limon', 'Narenciye', '2026-12-18 10:30', '2027-02-01', 1000.0, 100.0, 900.0, 900.0, 'BEKLEMEDE')"
            )
            raise AssertionError("FK hatasi vermeliydi!")
        except sqlite3.IntegrityError as e:
            fk_err = str(e)
        try:
            conn.execute(
                "INSERT INTO URETICI (uyelik_no, ad_soyad, tc_vergi_no, telefon, koy_mahalle, aktif_mi, kayit_tarihi) "
                "VALUES ('KOOP-001', 'Tekrar Uye', '11111111111', '0532-000-0000', 'Merkez', 1, '2026-12-18')"
            )
            raise AssertionError("UNIQUE hatasi vermeliydi!")
        except sqlite3.IntegrityError as e:
            uq_err = str(e)
        return f"Engellendi -> FK: [{fk_err}] | UNIQUE: [{uq_err}]"

    # T-03: Kalite RED (hasar > %15 veya ic_sicaklik > 22 C) ve odaya alma engeli
    def t03() -> str:
        conn.execute(
            "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
            "VALUES ('PRT-2026-0014', 1, NULL, 'Enterdonat Limon', 'Narenciye', '2026-12-18 11:00', '2027-01-30', 5300.0, 300.0, 5000.0, 5000.0, 'BEKLEMEDE')"
        )
        pid = conn.execute("SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0014'").fetchone()[0]
        conn.execute(
            "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama) "
            "VALUES (?, '2026-12-18 11:10', 'Burak Aksoy', 23.0, 91.0, 9.0, 18.5, 'RED', 'RED', 'T-03 hasar > %15')",
            (pid,),
        )
        conn.execute("UPDATE URUN_PARTI SET parti_durumu = 'RED_FIRE', oda_id = NULL WHERE parti_id = ?", (pid,))
        conn.commit()
        try:
            conn.execute("UPDATE URUN_PARTI SET oda_id = 1, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
            raise AssertionError("RED parti odaya alinamamaliydi!")
        except sqlite3.DatabaseError as e:
            return f"RED_FIRE olarak ayrildi (oda_id=NULL); odaya atama engellendi: [{e}]"

    # T-04: Sartli kabul (5 < hasar <= 15) ve gecersiz sinif CHECK engeli
    def t04() -> str:
        conn.execute(
            "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
            "VALUES ('PRT-2026-0015', 4, NULL, 'Hicaz Nar', 'Nar', '2026-12-18 11:30', '2027-01-03', 8500.0, 500.0, 8000.0, 8000.0, 'BEKLEMEDE')"
        )
        pid = conn.execute("SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0015'").fetchone()[0]
        try:
            conn.execute(
                "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama) "
                "VALUES (?, '2026-12-18 11:35', 'Selin Yildiz', 16.0, 88.0, 14.5, 11.0, 'A', 'KABUL', 'Hatali sonuc')",
                (pid,),
            )
            raise AssertionError("%11 hasar KABUL edilememeliydi!")
        except sqlite3.IntegrityError as chk_err:
            conn.execute(
                "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc, aciklama) "
                "VALUES (?, '2026-12-18 11:40', 'Selin Yildiz', 16.0, 88.0, 14.5, 11.0, 'C', 'SARTLI_KABUL', 'T-04 %11 hasar -> SARTLI_KABUL')",
                (pid,),
            )
            conn.execute("UPDATE URUN_PARTI SET oda_id = 3, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
            conn.execute("UPDATE DEPO_ODASI SET dolu_kg = dolu_kg + 8000.0 WHERE oda_id = 3")
            conn.commit()
            return f"Hatali KABUL engellendi [{chk_err}]; SARTLI_KABUL (C) ile ODA-03'e yerlestirildi."

    # T-05: Oda durumu BAKIMDA ve Urun Grubu uyumsuzlugu
    def t05() -> str:
        conn.execute(
            "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
            "VALUES ('PRT-2026-0016', 8, NULL, 'J.H. Hale Seftali', 'Cekirdekli Meyve', '2026-12-18 12:00', '2027-01-12', 5200.0, 200.0, 5000.0, 5000.0, 'BEKLEMEDE')"
        )
        pid = conn.execute("SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0016'").fetchone()[0]
        conn.execute(
            "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc) "
            "VALUES (?, '2026-12-18 12:05', 'Selin Yildiz', 10.0, 88.0, 12.0, 2.5, 'A', 'KABUL')",
            (pid,),
        )
        try:
            conn.execute("UPDATE URUN_PARTI SET oda_id = 8, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
            raise AssertionError("BAKIMDA odaya atama engellenmeliydi!")
        except sqlite3.DatabaseError as e1:
            try:
                conn.execute("UPDATE URUN_PARTI SET oda_id = 1, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
                raise AssertionError("Uyumsuz urun grubu engellenmeliydi!")
            except sqlite3.DatabaseError as e2:
                conn.execute("UPDATE URUN_PARTI SET oda_id = 7, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
                conn.execute("UPDATE DEPO_ODASI SET dolu_kg = dolu_kg + 5000.0 WHERE oda_id = 7")
                conn.commit()
                return f"ODA-08 engellendi [{e1}]; ODA-01 engellendi [{e2}]; uyumlu ODA-07'ye alindi."

    # T-06: Kapasite asimi (Q_KAPASITE=Hayir -> Q_ALT_ODA=Evet)
    def t06() -> str:
        conn.execute(
            "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
            "VALUES ('PRT-2026-0017', 2, NULL, 'Washington Portakal', 'Narenciye', '2026-12-18 12:30', '2027-02-28', 320000.0, 10000.0, 310000.0, 310000.0, 'BEKLEMEDE')"
        )
        pid = conn.execute("SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0017'").fetchone()[0]
        conn.execute(
            "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc) "
            "VALUES (?, '2026-12-18 12:35', 'Burak Aksoy', 13.0, 85.0, 11.5, 2.0, 'A', 'KABUL')",
            (pid,),
        )
        try:
            conn.execute("UPDATE URUN_PARTI SET oda_id = 1, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
            raise AssertionError("ODA-01 kapasite asimi engellenmeliydi!")
        except sqlite3.DatabaseError as cap_err:
            conn.execute("UPDATE URUN_PARTI SET oda_id = 2, parti_durumu = 'DEPODA' WHERE parti_id = ?", (pid,))
            conn.execute("UPDATE DEPO_ODASI SET dolu_kg = dolu_kg + 310000.0 WHERE oda_id = 2")
            conn.commit()
            return f"ODA-01 kapasite asimi engellendi [{cap_err}]; alternatif ODA-02'ye yerlestirildi (340000/350000 kg)."

    # T-07: Alternatif oda da dolu -> Q_ALT_ODA=Hayir -> BEKLEMEDE
    def t07() -> str:
        conn.execute(
            "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
            "VALUES ('PRT-2026-0018', 3, NULL, 'Enterdonat Limon', 'Narenciye', '2026-12-18 13:00', '2027-03-15', 325000.0, 10000.0, 315000.0, 315000.0, 'BEKLEMEDE')"
        )
        pid = conn.execute("SELECT parti_id FROM URUN_PARTI WHERE parti_kodu='PRT-2026-0018'").fetchone()[0]
        conn.execute(
            "INSERT INTO KALITE_KONTROL (parti_id, kontrol_tarihi, sorumlu_adi, ic_sicaklik_c, nem_yuzde, brix_orani, hasar_yuzde, kalite_sinifi, sonuc) "
            "VALUES (?, '2026-12-18 13:05', 'Selin Yildiz', 14.0, 86.0, 8.8, 3.0, 'A', 'KABUL')",
            (pid,),
        )
        for room_id in (1, 2):
            try:
                conn.execute("UPDATE URUN_PARTI SET oda_id = ?, parti_durumu = 'DEPODA' WHERE parti_id = ?", (room_id, pid))
                raise AssertionError(f"ODA-0{room_id} sigmamaliydi!")
            except sqlite3.DatabaseError:
                pass
        durum, oda = conn.execute("SELECT parti_durumu, oda_id FROM URUN_PARTI WHERE parti_id = ?", (pid,)).fetchone()
        conn.commit()
        return f"Tum Narenciye odalari kapasite asimi verdi; parti {durum} ve oda_id={oda} olarak tutuldu."

    # T-08: Sevkiyat stok asimi ve onaysiz cikis engeli
    def t08() -> str:
        try:
            conn.execute(
                "INSERT INTO SEVKIYAT_KALEMI (sevkiyat_id, parti_id, sevk_kg, birim_fiyat_tl) VALUES (6, 7, 99999.0, 38.0)"
            )
            raise AssertionError("Stok asimi engellenmeliydi!")
        except sqlite3.DatabaseError as e1:
            try:
                conn.execute(
                    "UPDATE SEVKIYAT SET onay_durumu = 'SEVK_EDILDI', onaylayan_yonetici = 'Kemal Karahan', cikis_tarihi = '2026-12-18 14:00' "
                    "WHERE sevkiyat_no = 'SVK-2026-0005'"
                )
                raise AssertionError("Onaysiz cikis engellenmeliydi!")
            except sqlite3.DatabaseError as e2:
                return f"Stok asimi engellendi [{e1}] | Onaysiz cikis engellendi [{e2}]"

    # T-09: Gecerli yonetici onayi ve sevkiyat cikisi + stok dusumu
    def t09() -> str:
        # SVK-2026-0004 zaten ONAYLANDI durumda (kalemler: parti 5'ten 12000 kg, parti 4'ten 5000 kg)
        conn.execute(
            "UPDATE SEVKIYAT SET onay_durumu = 'SEVK_EDILDI', cikis_tarihi = '2026-12-18 15:00' WHERE sevkiyat_no = 'SVK-2026-0004'"
        )
        conn.execute("UPDATE URUN_PARTI SET kalan_kg = kalan_kg - 12000.0, parti_durumu = 'KISMI_SEVK' WHERE parti_id = 5")
        conn.execute("UPDATE DEPO_ODASI SET dolu_kg = dolu_kg - 12000.0 WHERE oda_id = 4")
        conn.execute("UPDATE URUN_PARTI SET kalan_kg = kalan_kg - 5000.0, parti_durumu = 'KISMI_SEVK' WHERE parti_id = 4")
        conn.execute("UPDATE DEPO_ODASI SET dolu_kg = dolu_kg - 5000.0 WHERE oda_id = 3")
        conn.commit()
        p5_kalan = conn.execute("SELECT kalan_kg FROM URUN_PARTI WHERE parti_id = 5").fetchone()[0]
        p4_kalan = conn.execute("SELECT kalan_kg FROM URUN_PARTI WHERE parti_id = 4").fetchone()[0]
        return f"SVK-2026-0004 SEVK_EDILDI yapildi; parti_5 kalan={p5_kalan:.1f} kg, parti_4 kalan={p4_kalan:.1f} kg."

    # T-10: Tartim (dara >= brut) ve TC/Vergi No CHECK kisiti
    def t10() -> str:
        e_tartim = ""
        e_tc = ""
        try:
            conn.execute(
                "INSERT INTO URUN_PARTI (parti_kodu, uretici_id, oda_id, urun_adi, urun_grubu, kabul_tarihi, son_tuketim_tarihi, brut_kg, dara_kg, net_kg, kalan_kg, parti_durumu) "
                "VALUES ('PRT-ERR-KG', 1, NULL, 'Limon', 'Narenciye', '2026-12-18 15:30', '2027-02-01', 1000.0, 1200.0, 100.0, 100.0, 'BEKLEMEDE')"
            )
            raise AssertionError("dara >= brut engellenmeliydi!")
        except sqlite3.IntegrityError as e:
            e_tartim = str(e)
        try:
            conn.execute(
                "INSERT INTO URETICI (uyelik_no, ad_soyad, tc_vergi_no, telefon, koy_mahalle, aktif_mi, kayit_tarihi) "
                "VALUES ('KOOP-ERR', 'Test Hatali', '12345', '0532-111-2233', 'Merkez', 1, '2026-12-18')"
            )
            raise AssertionError("Gecersiz TC no engellenmeliydi!")
        except sqlite3.IntegrityError as e:
            e_tc = str(e)
        return f"Tartim ihlali engellendi [{e_tartim}] | TC ihlali engellendi [{e_tc}]"

    run_test("T-01", "Yeni uretici + KABUL + uygun odaya yerlestirme", t01)
    run_test("T-02", "Olmayan uretici FK ve tekrarli uyelik_no UNIQUE ihlali", t02)
    run_test("T-03", "Kalite RED (Hasar > %15) ve odaya alma engeli", t03)
    run_test("T-04", "Sartli kabul (5 < Hasar <= 15) ve hatali sinif engeli", t04)
    run_test("T-05", "BAKIMDA oda ve uyumsuz urun grubu engeli", t05)
    run_test("T-06", "Oda kapasite asimi ve alternatif odaya yonlendirme", t06)
    run_test("T-07", "Tum odalar dolu iken BEKLEMEDE tutulma", t07)
    run_test("T-08", "Sevkiyat stok asimi ve onaysiz cikis engeli", t08)
    run_test("T-09", "Onayli sevkiyat cikisi ve stok dusumu", t09)
    run_test("T-10", "Kantar dara >= brut ve TC/Vergi No CHECK engeli", t10)

    log(format_table(["Test No", "Senaryo", "Durum", "Gerceklesen Sonuc"], results))

    # Son tutarlilik kontrolu: dolu_kg == SUM(kalan_kg)
    check_rows = conn.execute(
        "SELECT d.oda_kodu, d.dolu_kg, COALESCE(SUM(p.kalan_kg), 0) AS hesaplanan_kalan "
        "FROM DEPO_ODASI d LEFT JOIN URUN_PARTI p ON p.oda_id = d.oda_id "
        "GROUP BY d.oda_id ORDER BY d.oda_kodu"
    ).fetchall()
    log("\n[4] TEST SONRASI ODA STOK TUTARLILIK KONTROLU")
    log(format_table(["Oda Kodu", "DEPO_ODASI.dolu_kg", "SUM(URUN_PARTI.kalan_kg)"], check_rows))

    conn.close()
    OUT_PATH.write_text("\n".join(out_lines) + "\n", encoding="utf-8")
    print("\n".join(out_lines))
    failed = sum(1 for r in results if r[2] != "BASARILI")
    return 1 if failed > 0 else 0


if __name__ == "__main__":
    sys.exit(main())
