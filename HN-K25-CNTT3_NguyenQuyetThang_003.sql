drop database if exists hackathon;
create database hackathon;
use hackathon;
CREATE TABLE Patient (
    patient_id VARCHAR(5) PRIMARY KEY,
    patient_full_name VARCHAR(100) NOT NULL,
    patient_dob DATE NOT NULL,
    patient_gender VARCHAR(10) NOT NULL,
    patient_phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    doctor_id VARCHAR(5) PRIMARY KEY,
    doctor_full_name VARCHAR(100) NOT NULL,
    doctor_specialty VARCHAR(100) NOT NULL,
    doctor_phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Department (
    department_id VARCHAR(5) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_location VARCHAR(100) NOT NULL
);
CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id VARCHAR(5) NOT NULL,
    doctor_id VARCHAR(5) NOT NULL,
    department_id VARCHAR(5) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);
INSERT INTO Patient (patient_id, patient_full_name, patient_dob, patient_gender, patient_phone) 
VALUES 
    ('P001', 'Nguyễn Văn An', '1995-03-15', 'Nam', '0912345678'),
    ('P002', 'Trần Thị Bích', '1998-07-22', 'Nữ', '0923456789'),
    ('P003', 'Lê Hoàng Minh', '1987-11-05', 'Nam', '0934567890'),
    ('P004', 'Phạm Thu Hà', '2000-01-18', 'Nữ', '0945678901'),
    ('P005', 'Võ Quốc Huy', '1992-09-30', 'Nam', '0956789012');
INSERT INTO Doctor (doctor_id, doctor_full_name, doctor_specialty, doctor_phone) 
VALUES 
    ('D001', 'BS. Nguyễn Thanh Tùng', 'Nội khoa', '0901112222'),
    ('D002', 'BS. Trần Minh Đức', 'Ngoại khoa', '0902223333'),
    ('D003', 'BS. Lê Thị Lan', 'Nhi khoa', '0903334444'),
    ('D004', 'BS. Phạm Quốc Bảo', 'Tim mạch', '0904445555'),
    ('D005', 'BS. Võ Hoàng Yến', 'Da liễu', '0905556666');
INSERT INTO Department (department_id, department_name, department_location) 
VALUES 
    ('DP01', 'Khoa Nội', 'Tầng 1'),
    ('DP02', 'Khoa Ngoại', 'Tầng 2'),
    ('DP03', 'Khoa Nhi', 'Tầng 3'),
    ('DP04', 'Khoa Tim mạch', 'Tầng 4'),
    ('DP05', 'Khoa Da liễu', 'Tầng 5');
INSERT INTO Appointment (patient_id, doctor_id, department_id, appointment_date, appointment_status) 
VALUES 
    ('P001', 'D001', 'DP01', '2025-10-01', 'Completed'),
    ('P002', 'D003', 'DP03', '2025-10-02', 'Completed'),
    ('P003', 'D004', 'DP04', '2025-10-03', 'Pending'),
    ('P004', 'D002', 'DP02', '2025-10-04', 'Cancelled'),
    ('P005', 'D005', 'DP05', '2025-10-05', 'Completed');
UPDATE Patient 
SET patient_phone = '096536868' 
WHERE patient_id = 'P003';

UPDATE Appointment 
SET appointment_status = 'Cancelled' 
WHERE appointment_id = 3;


DELETE FROM Appointment 
WHERE appointment_status = 'Cancelled' 
AND appointment_date < '2025-10-04';


SELECT 
    appointment_id, 
    appointment_date, 
    appointment_status
FROM Appointment
WHERE appointment_status = 'Completed' 
AND appointment_date > '2025-10-01';

SELECT 
    patient_full_name, 
    patient_phone, 
    patient_gender
FROM Patient
WHERE patient_phone LIKE '09%';

SELECT 
    appointment_id, 
    patient_id, 
    appointment_date
FROM Appointment
ORDER BY appointment_date DESC;

SELECT * 
FROM Appointment
WHERE appointment_status = 'Completed'
LIMIT 3;

SELECT 
    patient_id, 
    patient_full_name
FROM Patient
LIMIT 3 OFFSET 2;

SELECT 
    a.appointment_id, 
    p.patient_full_name, 
    a.doctor_id, 
    a.appointment_date
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
WHERE a.appointment_status = 'Completed';

SELECT 
    d.doctor_id, 
    d.doctor_full_name, 
    a.appointment_id
FROM Doctor d
LEFT JOIN Appointment a ON d.doctor_id = a.doctor_id;

SELECT 
    appointment_status, 
    COUNT(*) AS Total_Appointment
FROM Appointment
GROUP BY appointment_status;

SELECT 
    patient_id, 
    COUNT(*) AS Count_Appointment
FROM Appointment
GROUP BY patient_id
HAVING COUNT(*) >= 2;

SELECT 
    appointment_id, 
    appointment_date, 
    doctor_id
FROM Appointment
WHERE appointment_date > (SELECT AVG(appointment_date) FROM Appointment);

SELECT DISTINCT 
    p.patient_full_name, 
    p.patient_phone
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Department d ON a.department_id = d.department_id
WHERE d.department_name = 'Khoa Nội';

SELECT 
    a.appointment_id, 
    p.patient_full_name, 
    d.doctor_full_name, 
    dep.department_name, 
    a.appointment_status
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
JOIN Doctor d ON a.doctor_id = d.doctor_id
JOIN Department dep ON a.department_id = dep.department_id;