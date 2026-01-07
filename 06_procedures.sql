USE kisisel_finans;
DELIMITER //

CREATE PROCEDURE harcama_ekle (
    IN p_hesap_id INT,
    IN p_tutar DECIMAL(10,2)
)
BEGIN
    INSERT INTO islemler (hesap_id, kategori_id, tutar, tarih)
    VALUES (p_hesap_id, 1, p_tutar, NOW());

    SELECT * FROM islemler WHERE hesap_id = p_hesap_id;
END//

DELIMITER ;
