create database btvn2;
use btvn2;
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);


DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    -- Tắt autocommit để tăng tốc độ chèn dữ liệu lớn
    SET autocommit = 0; 
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        
        SET i = i + 1;
    END WHILE;

END //
DELIMITER ;


CALL SeedPatients();

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';
CREATE INDEX idx_phone ON Patients(Phone);
EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';

DELIMITER //
CREATE PROCEDURE TestInsertSpeed()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET @start_time = NOW(6);
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', '0999999', 30, 'Hanoi');
        SET i = i + 1;
    END WHILE;
    SELECT TIMEDIFF(NOW(6), @start_time) AS Duration;
END //
DELIMITER ;


CALL TestInsertSpeed();


DROP INDEX idx_phone ON Patients;
CALL TestInsertSpeed();
