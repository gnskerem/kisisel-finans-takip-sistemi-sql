CREATE TABLE kullanicilar (
    kullanici_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    parola VARCHAR(100) NOT NULL
);

CREATE TABLE hesaplar (
    hesap_id INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_id INT NOT NULL,
    hesap_turu VARCHAR(50) NOT NULL,
    bakiye DECIMAL(10,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (kullanici_id)
        REFERENCES kullanicilar(kullanici_id)
        ON DELETE CASCADE,
    CHECK (bakiye >= 0)
);

CREATE TABLE kategoriler (
    kategori_id INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_id INT NOT NULL,
    kategori_adi VARCHAR(50) NOT NULL,
    FOREIGN KEY (kullanici_id)
        REFERENCES kullanicilar(kullanici_id)
        ON DELETE CASCADE
);

CREATE TABLE islemler (
    islem_id INT AUTO_INCREMENT PRIMARY KEY,
    hesap_id INT NOT NULL,
    kategori_id INT NOT NULL,
    tutar DECIMAL(10,2) NOT NULL,
    tarih DATETIME NOT NULL,
    aciklama VARCHAR(255),
    FOREIGN KEY (hesap_id)
        REFERENCES hesaplar(hesap_id)
        ON DELETE CASCADE,
    FOREIGN KEY (kategori_id)
        REFERENCES kategoriler(kategori_id)
        ON DELETE RESTRICT,
    CHECK (tutar > 0)
);

CREATE TABLE butceler (
    butce_id INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_id INT NOT NULL,
    kategori_id INT NOT NULL,
    butce_adi VARCHAR(50) NOT NULL,
    tutar DECIMAL(10,2) NOT NULL,
    baslangic_tarihi DATE NOT NULL,
    bitis_tarihi DATE NOT NULL,
    FOREIGN KEY (kullanici_id)
        REFERENCES kullanicilar(kullanici_id)
        ON DELETE CASCADE,
    FOREIGN KEY (kategori_id)
        REFERENCES kategoriler(kategori_id)
        ON DELETE CASCADE,
    CHECK (baslangic_tarihi < bitis_tarihi)
);

CREATE TABLE hedefler (
    hedef_id INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_id INT NOT NULL,
    hedef_adi VARCHAR(100) NOT NULL,
    hedef_tutar DECIMAL(10,2) NOT NULL,
    birikim DECIMAL(10,2) DEFAULT 0,
    durum VARCHAR(20) DEFAULT 'Devam Ediyor',
    FOREIGN KEY (kullanici_id)
        REFERENCES kullanicilar(kullanici_id)
        ON DELETE CASCADE
);

CREATE TABLE hatirlaticilar (
    hatirlatici_id INT AUTO_INCREMENT PRIMARY KEY,
    islem_id INT UNIQUE,
    aciklama VARCHAR(255),
    FOREIGN KEY (islem_id)
        REFERENCES islemler(islem_id)
        ON DELETE CASCADE
);