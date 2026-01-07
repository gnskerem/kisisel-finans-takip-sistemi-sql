USE kisisel_finans;
DELIMITER //

CREATE TRIGGER trg_negatif_bakiye
BEFORE UPDATE ON hesaplar
FOR EACH ROW
BEGIN
    IF NEW.bakiye < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Bakiye negatif olamaz!';
    END IF;
END//

CREATE TRIGGER trg_bakiye_kontrol
BEFORE INSERT ON islemler
FOR EACH ROW
BEGIN
    DECLARE mevcut_bakiye DECIMAL(10,2);

    SELECT bakiye INTO mevcut_bakiye
    FROM hesaplar
    WHERE hesap_id = NEW.hesap_id;

    IF mevcut_bakiye < NEW.tutar THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Yetersiz bakiye!';
    END IF;
END//

CREATE TRIGGER trg_islem_log
AFTER INSERT ON islemler
FOR EACH ROW
BEGIN
    INSERT INTO islem_log (islem_id, hesap_id, tutar, log_tarihi, aciklama)
    VALUES (NEW.islem_id, NEW.hesap_id, NEW.tutar, NOW(), 'İşlem eklendi');
END//

DELIMITER ;
