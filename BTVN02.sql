-- =====================================================
-- 1. Tạo DATABASE
-- =====================================================

CREATE DATABASE hospital_index_demo;
USE hospital_index_demo;



-- =====================================================
-- 2. Tạo bảng Patients
-- =====================================================

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);



-- =====================================================
-- 3. Procedure chèn 500.000 dữ liệu giả lập
-- =====================================================

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 5000 DO

        INSERT INTO Patients(Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;

END //

DELIMITER ;



-- =====================================================
-- 4. Chạy procedure
-- =====================================================

CALL SeedPatients();



-- =====================================================
-- 5. Kiểm tra dữ liệu
-- =====================================================

SELECT COUNT(*) FROM Patients;



-- =====================================================
-- 6. SELECT trước khi tạo INDEX
-- =====================================================

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';



-- Query test
SELECT *
FROM Patients
WHERE Phone = '0900001000';



-- =====================================================
-- 7. Tạo INDEX cho cột Phone
-- =====================================================

CREATE INDEX idx_phone
ON Patients(Phone);



-- =====================================================
-- 8. SELECT sau khi tạo INDEX
-- =====================================================

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';



-- Query test
SELECT *
FROM Patients
WHERE Phone = '0900001000';



-- =====================================================
-- 9. Đo tốc độ INSERT khi CÓ INDEX
-- =====================================================

INSERT INTO Patients(Full_Name, Phone, Age, Address)
VALUES
('Test User 1', '0999999001', 30, 'HCM'),
('Test User 2', '0999999002', 31, 'HCM'),
('Test User 3', '0999999003', 32, 'HCM');



-- =====================================================
-- 10. Xóa INDEX
-- =====================================================

DROP INDEX idx_phone
ON Patients;



-- =====================================================
-- 11. Đo INSERT khi KHÔNG có INDEX
-- =====================================================

INSERT INTO Patients(Full_Name, Phone, Age, Address)
VALUES
('Test User 4', '0999999004', 30, 'HCM'),
('Test User 5', '0999999005', 31, 'HCM'),
('Test User 6', '0999999006', 32, 'HCM');



-- =====================================================
-- 12. Tổng kết
-- =====================================================

/*
1. Trước khi có INDEX:
   - SELECT chậm
   - type = ALL (quét toàn bảng)

2. Sau khi có INDEX:
   - SELECT nhanh hơn nhiều
   - type = ref hoặc const

3. Đánh đổi:
   - INDEX giúp tăng tốc độ đọc dữ liệu
   - Nhưng INSERT/UPDATE/DELETE chậm hơn
     vì MySQL phải cập nhật thêm INDEX
*/