CREATE DATABASE patient_security_db;
USE patient_security_db;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
    (1, 'Minh Thu', 30, 101, 'Negative', 'None'),
    (2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
    (3, 'Cao Cường', 25, 103, 'Negative', 'None');

CREATE OR REPLACE VIEW Reception_Patient_View AS
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION; -- Chặn mọi UPDATE/INSERT vi phạm điều kiện WHERE

-- Kiểm thử SELECT — xác nhận cột nhạy cảm đã bị ẩn
SELECT * FROM Reception_Patient_View;

-- Kiểm thử UPDATE hợp lệ (Age > 0)
UPDATE Reception_Patient_View SET Age = 35 WHERE Patient_ID = 1;
-- ✅ THÀNH CÔNG vì 35 >= 0.

SELECT * FROM Reception_Patient_View WHERE Patient_ID = 1;
-- Kết quả: Age = 35

-- YÊU CẦU 3C: Kiểm thử UPDATE không hợp lệ (Age < 0)
UPDATE Reception_Patient_View SET Age = -5 WHERE Patient_ID = 2;
-- Bảng gốc Patients không bị thay đổi.
SELECT * FROM Patients;