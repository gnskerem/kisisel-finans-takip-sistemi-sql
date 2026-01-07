/* =====================================================
   04_queries.sql
   Kişisel Finans Takip Sistemi
   SELECT – QUERY DOSYASI
   ===================================================== */

USE kisisel_finans;

/* -----------------------------------------------------
   WHERE – Karşılaştırma Operatörleri
----------------------------------------------------- */

-- Bakiyesi 5000 TL'den büyük hesaplar
SELECT *
FROM hesaplar
WHERE bakiye > 5000;

-- Tutarı 300 TL'den küçük işlemler
SELECT *
FROM islemler
WHERE tutar < 300;

-- Hedef tutarı 20000 TL ve üzeri olan hedefler
SELECT *
FROM hedefler
WHERE hedef_tutar >= 20000;


/* -----------------------------------------------------
   WHERE – Aritmetik Operatörler
----------------------------------------------------- */

-- Bakiyesinin yarısı 3000 TL'den büyük olan hesaplar
SELECT *
FROM hesaplar
WHERE bakiye / 2 > 3000;

-- İşlem tutarına 100 eklenince 500'den büyük olan işlemler
SELECT *
FROM islemler
WHERE tutar + 100 > 500;

-- Kalan hedef tutarı 10000 TL'den fazla olan hedefler
SELECT *
FROM hedefler
WHERE hedef_tutar - birikim > 10000;


/* -----------------------------------------------------
   WHERE – Mantıksal Operatörler
----------------------------------------------------- */

-- Bakiyesi 1000'den büyük VE banka hesabı olanlar
SELECT *
FROM hesaplar
WHERE bakiye > 1000 AND hesap_turu = 'Banka';

-- Market veya Ulaşım kategorisindeki işlemler
SELECT *
FROM islemler
WHERE kategori_id = 1 OR kategori_id = 3;

-- Durumu "Ulaşıldı" olmayan hedefler
SELECT *
FROM hedefler
WHERE NOT durum = 'Ulaşıldı';


/* -----------------------------------------------------
   Özel Operatörler (BETWEEN, LIKE, IN)
----------------------------------------------------- */

-- 100–1000 TL arası işlemler
SELECT *
FROM islemler
WHERE tutar BETWEEN 100 AND 1000;

-- Adı 'Em' ile başlayan kullanıcılar
SELECT *
FROM kullanicilar
WHERE ad LIKE 'Em%';

-- Belirli kategorilere ait işlemler
SELECT *
FROM islemler
WHERE kategori_id IN (1, 2);


/* -----------------------------------------------------
   ORDER BY
----------------------------------------------------- */

-- Hesapları bakiyeye göre büyükten küçüğe
SELECT *
FROM hesaplar
ORDER BY bakiye DESC;

-- İşlemleri tarihe göre eskiden yeniye
SELECT *
FROM islemler
ORDER BY tarih ASC;

-- Hedefleri tutara göre küçükten büyüğe
SELECT *
FROM hedefler
ORDER BY hedef_tutar ASC;


/* -----------------------------------------------------
   DISTINCT
----------------------------------------------------- */

-- Farklı hesap türleri
SELECT DISTINCT hesap_turu
FROM hesaplar;

-- Kullanılan farklı kategori ID’leri
SELECT DISTINCT kategori_id
FROM islemler;

-- Hedeflerdeki farklı durumlar
SELECT DISTINCT durum
FROM hedefler;


/* -----------------------------------------------------
   STRING FONKSİYONLARI
----------------------------------------------------- */

SELECT UPPER(ad) AS buyuk_ad FROM kullanicilar;
SELECT LOWER(soyad) AS kucuk_soyad FROM kullanicilar;
SELECT CONCAT(ad, ' ', soyad) AS ad_soyad FROM kullanicilar;
SELECT kategori_adi, LENGTH(kategori_adi) AS uzunluk FROM kategoriler;
SELECT email, LEFT(email, 4) AS ilk_dort FROM kullanicilar;
SELECT hesap_turu, TRIM(hesap_turu) AS temiz FROM hesaplar;


/* -----------------------------------------------------
   SAYISAL FONKSİYONLAR
----------------------------------------------------- */

SELECT hesap_id, ROUND(bakiye) FROM hesaplar;
SELECT islem_id, CEIL(tutar) FROM islemler;
SELECT islem_id, FLOOR(tutar) FROM islemler;
SELECT hedef_id, ABS(hedef_tutar - birikim) FROM hedefler;
SELECT islem_id, MOD(tutar, 100) FROM islemler;


/* -----------------------------------------------------
   TARİH FONKSİYONLARI
----------------------------------------------------- */

SELECT CURDATE();
SELECT NOW();
SELECT islem_id, DATE(tarih) FROM islemler;
SELECT islem_id, TIME(tarih) FROM islemler;
SELECT islem_id, YEAR(tarih) FROM islemler;
SELECT islem_id, MONTH(tarih) FROM islemler;
SELECT islem_id, DAY(tarih) FROM islemler;

-- Bütçenin kaç gün sürdüğü
SELECT butce_id,
       DATEDIFF(bitis_tarihi, baslangic_tarihi) AS gun_sayisi
FROM butceler;


/* -----------------------------------------------------
   AGGREGATE FONKSİYONLAR
----------------------------------------------------- */

SELECT COUNT(*) AS toplam_islem FROM islemler;
SELECT MIN(tutar) AS min_tutar FROM islemler;
SELECT MAX(tutar) AS max_tutar FROM islemler;
SELECT SUM(tutar) AS toplam_harcama FROM islemler;
SELECT AVG(tutar) AS ortalama_harcama FROM islemler;


/* -----------------------------------------------------
   LIMIT
----------------------------------------------------- */

SELECT *
FROM islemler
ORDER BY tarih DESC
LIMIT 3;


/* -----------------------------------------------------
   GROUP BY & HAVING
----------------------------------------------------- */

-- Kategoriye göre toplam harcama
SELECT kategori_id, SUM(tutar) AS toplam
FROM islemler
GROUP BY kategori_id;

-- Hesap türüne göre hesap sayısı
SELECT hesap_turu, COUNT(*) AS adet
FROM hesaplar
GROUP BY hesap_turu;

-- Toplam harcaması 500'den fazla olan kategoriler
SELECT kategori_id, SUM(tutar) AS toplam
FROM islemler
GROUP BY kategori_id
HAVING SUM(tutar) > 500;


/* -----------------------------------------------------
   ROLLUP
----------------------------------------------------- */

SELECT kategori_id, SUM(tutar) AS toplam
FROM islemler
GROUP BY kategori_id WITH ROLLUP;


/* -----------------------------------------------------
   JOIN (2 TABLO)
----------------------------------------------------- */

-- Kullanıcı – Hesap
SELECT k.ad, h.hesap_turu, h.bakiye
FROM kullanicilar k
JOIN hesaplar h ON k.kullanici_id = h.kullanici_id;

-- Hesap – İşlem
SELECT h.hesap_turu, i.tutar, i.tarih
FROM hesaplar h
JOIN islemler i ON h.hesap_id = i.hesap_id;


/* -----------------------------------------------------
   JOIN (3 TABLO)
----------------------------------------------------- */

-- Kullanıcı – Hesap – İşlem
SELECT k.ad, h.hesap_turu, i.tutar
FROM kullanicilar k
JOIN hesaplar h ON k.kullanici_id = h.kullanici_id
JOIN islemler i ON h.hesap_id = i.hesap_id;

-- Kullanıcı – Kategori – Bütçe
SELECT k.ad, ka.kategori_adi, b.tutar
FROM kullanicilar k
JOIN kategoriler ka ON k.kullanici_id = ka.kullanici_id
JOIN butceler b ON ka.kategori_id = b.kategori_id;


/* -----------------------------------------------------
   SUBQUERY (KORELE)
----------------------------------------------------- */

-- Kendi kategorisinin ortalamasından büyük işlemler
SELECT *
FROM islemler i
WHERE tutar >
(
    SELECT AVG(tutar)
    FROM islemler
    WHERE kategori_id = i.kategori_id
);

-- EXISTS kullanımı
SELECT *
FROM kullanicilar k
WHERE EXISTS (
    SELECT 1
    FROM hesaplar h
    WHERE h.kullanici_id = k.kullanici_id
);
