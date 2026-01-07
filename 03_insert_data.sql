INSERT INTO kullanicilar (ad, soyad, email, parola) VALUES
('Ali','Yılmaz','ali1@mail.com','1234'),
('Ayşe','Demir','ayse2@mail.com','1234'),
('Mehmet','Kaya','mehmet3@mail.com','1234'),
('Zeynep','Çelik','zeynep4@mail.com','1234'),
('Ahmet','Şahin','ahmet5@mail.com','1234'),
('Elif','Koç','elif6@mail.com','1234'),
('Can','Aydın','can7@mail.com','1234'),
('Ece','Arslan','ece8@mail.com','1234'),
('Mert','Doğan','mert9@mail.com','1234'),
('Seda','Öztürk','seda10@mail.com','1234'),
('Burak','Polat','burak11@mail.com','1234'),
('Ceren','Aksoy','ceren12@mail.com','1234'),
('Oğuz','Kurt','oguz13@mail.com','1234'),
('İrem','Yıldız','irem14@mail.com','1234'),
('Emir','Güneş','emir15@mail.com','1234'),
('Deniz','Taş','deniz16@mail.com','1234'),
('Selin','Bulut','selin17@mail.com','1234'),
('Furkan','Eren','furkan18@mail.com','1234'),
('Buse','Karaca','buse19@mail.com','1234'),
('Hakan','Sezer','hakan20@mail.com','1234'),
('Nisa','Bayram','nisa21@mail.com','1234'),
('Kaan','Erdoğan','kaan22@mail.com','1234'),
('Melis','Toprak','melis23@mail.com','1234'),
('Serkan','Işık','serkan24@mail.com','1234'),
('Aslı','Mutlu','asli25@mail.com','1234'),
('Tolga','Yavuz','tolga26@mail.com','1234'),
('Pelin','Özcan','pelin27@mail.com','1234'),
('Barış','Kılıç','baris28@mail.com','1234'),
('Naz','Sönmez','naz29@mail.com','1234');

INSERT INTO hesaplar (kullanici_id, hesap_turu, bakiye) VALUES
(1,'Banka',10000),(1,'Nakit',2500),(1,'Kredi Kartı',0),
(1,'Banka',8000),(1,'Nakit',1500),(1,'Banka',6000),
(1,'Kredi Kartı',0),(1,'Nakit',1200),(1,'Banka',9000),
(1,'Banka',4000),(1,'Nakit',900),(1,'Banka',7000),
(1,'Kredi Kartı',0),(1,'Nakit',1100),(1,'Banka',5000),
(1,'Banka',3000),(1,'Nakit',2000),(1,'Banka',8500),
(1,'Kredi Kartı',0),(1,'Nakit',1300),(1,'Banka',9500),
(1,'Banka',1000),(1,'Nakit',600),(1,'Banka',7200),
(1,'Kredi Kartı',0),(1,'Nakit',1700),(1,'Banka',8800),
(1,'Banka',6400),(1,'Nakit',1400),(1,'Banka',5600);


INSERT INTO kategoriler (kullanici_id, kategori_adi) VALUES
(1,'Market'),(1,'Kira'),(1,'Ulaşım'),(1,'Eğlence'),(1,'Eğitim'),
(1,'Sağlık'),(1,'Fatura'),(1,'Giyim'),(1,'Teknoloji'),(1,'Yemek'),
(1,'Kafe'),(1,'Tatlı'),(1,'Spor'),(1,'Abonelik'),(1,'Bakım'),
(1,'Sigorta'),(1,'Tatil'),(1,'Kitap'),(1,'Hobi'),(1,'Oyun'),
(1,'Elektronik'),(1,'Mobilya'),(1,'Kırtasiye'),(1,'Ev Gideri'),
(1,'Araba'),(1,'Yakıt'),(1,'Otopark'),(1,'Bağış'),(1,'Evcil Hayvan'),(1,'Diğer');


INSERT INTO islemler (hesap_id, kategori_id, tutar, tarih, aciklama) VALUES
(1,1,500,NOW(),'Market alışverişi'),
(1,2,4500,NOW(),'Aylık kira'),
(2,3,120,NOW(),'Otobüs'),
(3,4,300,NOW(),'Sinema'),
(1,5,800,NOW(),'Online kurs'),
(2,1,200,NOW(),'Bakkal'),
(1,3,90,NOW(),'Metro'),
(3,4,400,NOW(),'Konser'),
(1,1,600,NOW(),'Market'),
(2,5,1200,NOW(),'Kitap'),
(1,3,200,NOW(),'Taksi'),
(3,4,250,NOW(),'Kafe'),
(1,1,350,NOW(),'Market'),
(2,3,100,NOW(),'Ulaşım'),
(1,5,900,NOW(),'Eğitim'),
(1,7,450,NOW(),'Elektrik faturası'),
(2,8,700,NOW(),'Giyim'),
(1,9,3000,NOW(),'Kulaklık'),
(3,10,180,NOW(),'Restoran'),
(1,11,120,NOW(),'Kahve'),
(2,12,90,NOW(),'Tatlı'),
(1,13,250,NOW(),'Spor salonu'),
(1,14,99,NOW(),'Netflix'),
(2,15,400,NOW(),'Bakım'),
(1,16,600,NOW(),'Sigorta'),
(3,17,5000,NOW(),'Tatil'),
(1,18,220,NOW(),'Kitap'),
(2,19,350,NOW(),'Hobi'),
(1,20,700,NOW(),'Oyun'),
(1,21,1500,NOW(),'Elektronik');

INSERT INTO butceler 
(kullanici_id, kategori_id, butce_adi, tutar, baslangic_tarihi, bitis_tarihi) 
VALUES
(1,1,'Aylık Market',3000,'2025-01-01','2025-01-31'),
(1,2,'Kira Bütçesi',8000,'2025-01-01','2025-01-31'),
(1,3,'Ulaşım Bütçesi',1500,'2025-01-01','2025-01-31'),
(1,4,'Eğlence Bütçesi',2000,'2025-01-01','2025-01-31'),
(1,5,'Eğitim Bütçesi',4000,'2025-01-01','2025-01-31'),
(1,6,'Sağlık Harcamaları',2500,'2025-01-01','2025-01-31'),
(1,7,'Faturalar',1800,'2025-01-01','2025-01-31'),
(1,8,'Giyim Bütçesi',2200,'2025-01-01','2025-01-31'),
(1,9,'Teknoloji Bütçesi',5000,'2025-01-01','2025-03-31'),
(1,10,'Yemek Bütçesi',3000,'2025-01-01','2025-01-31'),

(1,11,'Kafe Harcamaları',1200,'2025-01-01','2025-01-31'),
(1,12,'Tatlı Harcamaları',800,'2025-01-01','2025-01-31'),
(1,13,'Spor Bütçesi',2000,'2025-01-01','2025-02-28'),
(1,14,'Abonelikler',500,'2025-01-01','2025-12-31'),
(1,15,'Bakım Giderleri',1500,'2025-01-01','2025-02-28'),
(1,16,'Sigorta',3000,'2025-01-01','2025-12-31'),
(1,17,'Tatil Bütçesi',10000,'2025-06-01','2025-08-31'),
(1,18,'Kitap Bütçesi',1500,'2025-01-01','2025-03-31'),
(1,19,'Hobi Harcamaları',2000,'2025-01-01','2025-02-28'),
(1,20,'Oyun Harcamaları',2500,'2025-01-01','2025-03-31'),

(1,21,'Elektronik Bütçesi',6000,'2025-01-01','2025-06-30'),
(1,22,'Mobilya Bütçesi',12000,'2025-01-01','2025-12-31'),
(1,23,'Kırtasiye',1000,'2025-01-01','2025-02-28'),
(1,24,'Ev Giderleri',3500,'2025-01-01','2025-01-31'),
(1,25,'Araç Giderleri',4000,'2025-01-01','2025-02-28'),
(1,26,'Yakıt Bütçesi',3000,'2025-01-01','2025-01-31'),
(1,27,'Otopark',800,'2025-01-01','2025-01-31'),
(1,28,'Bağış Bütçesi',1000,'2025-01-01','2025-12-31'),
(1,29,'Evcil Hayvan',2000,'2025-01-01','2025-03-31'),
(1,30,'Diğer Harcamalar',1500,'2025-01-01','2025-01-31');


INSERT INTO hedefler (kullanici_id, hedef_adi, hedef_tutar) VALUES
(1,'Laptop',30000),(1,'Telefon',25000),(1,'Tatil',40000),
(1,'Araba',500000),(1,'Bisiklet',15000),(1,'Tablet',18000),
(1,'Kamera',22000),(1,'Saat',12000),(1,'Kulaklık',8000),
(1,'PlayStation',30000),(1,'Bilgisayar',45000),(1,'Drone',35000),
(1,'Ev Eşyası',60000),(1,'Mobilya',70000),(1,'Kurs',20000),
(1,'Yurt Dışı',90000),(1,'Spor Aleti',25000),(1,'Yazılım',15000),
(1,'Kitap Seti',10000),(1,'Telefon Yenileme',28000),
(1,'Akıllı Saat',14000),(1,'Monitör',16000),(1,'Masa',9000),
(1,'Sandalye',8500),(1,'Fotoğraf Makinesi',48000),
(1,'Müzik Aleti',20000),(1,'Scooter',30000),
(1,'Evcil Hayvan',18000),(1,'Yatırım',100000),(1,'Acil Durum Fonu',50000);

-- Farklı tablolara kayıt ekleme 
-- 1) hesaplar tablosuna kayıt
INSERT INTO hesaplar (kullanici_id, hesap_turu, bakiye)
VALUES (1, 'Nakit', 2500);

-- 2) kategoriler tablosuna kayıt
INSERT INTO kategoriler (kullanici_id, kategori_adi)
VALUES (1, 'Eğitim');

-- 3) hedefler tablosuna kayıt
INSERT INTO hedefler (kullanici_id, hedef_adi, hedef_tutar)
VALUES (1, 'Tatil Fonu', 15000);
 SELECT * FROM hesaplar;
SELECT * FROM kategoriler;
SELECT * FROM hedefler;

-- Aynı tabloya 5 kayıt ekleyin
INSERT INTO islemler (hesap_id, kategori_id, tutar, tarih, aciklama) VALUES
(1, 1, 200, NOW(), 'Market alışverişi'),
(1, 2, 4500, NOW(), 'Aylık kira'),
(1, 3, 120, NOW(), 'Otobüs kartı'),
(1, 1, 350, NOW(), 'Haftalık market'),
(1, 3, 90, NOW(), 'Metro bileti');
SELECT * FROM islemler;
