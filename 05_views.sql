USE kisisel_finans;

CREATE VIEW vw_kullanici_islem_ozet AS
SELECT
    k.ad,
    k.soyad,
    h.hesap_turu,
    kat.kategori_adi,
    i.tutar,
    i.tarih,
    i.aciklama
FROM kullanicilar k
JOIN hesaplar h ON k.kullanici_id = h.kullanici_id
JOIN islemler i ON h.hesap_id = i.hesap_id
JOIN kategoriler kat ON i.kategori_id = kat.kategori_id;
