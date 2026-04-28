DROP DATABASE IF EXISTS gymdb;
CREATE DATABASE gymdb;
USE gymdb;

SET SQL_SAFE_UPDATES = 0;

CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Trainers (
    trainer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    experience INT NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE Classes (
    class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL UNIQUE,
    trainer_id VARCHAR(5) NOT NULL,
    schedule_time DATETIME NOT NULL,
    max_capacity INT NOT NULL,
    fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id VARCHAR(5) NOT NULL,
    member_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    enroll_date DATE NOT NULL,
    UNIQUE (class_id, member_id),
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Members VALUES
('M01','Nguyen Van An','an.nguyen@gmail.com','0912345678','Premium','2025-01-15'),
('M02','Tran Thi Binh','binh.tran@gmail.com','0987654321','VIP','2025-02-20'),
('M03','Le Hoang Cuong','cuong.le@gmail.com','0978123456','Basic','2025-03-10'),
('M04','Pham Minh Dung','dung.pham@gmail.com','0909876543','Premium','2025-04-05');

INSERT INTO Trainers VALUES
('T01','Coach Alex','Strength Training',8,25000000),
('T02','HLV Lan','Yoga & Pilates',6,18000000),
('T03','Coach Minh','Functional Fitness',10,30000000);

INSERT INTO Classes VALUES
('C01','Morning Strength','T01','2025-11-10 06:30:00',20,150000),
('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,120000),
('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,180000),
('C04','Power Lifting','T01','2025-11-12 07:00:00',12,200000);

INSERT INTO Enrollments (class_id, member_id, status, enroll_date) VALUES
('C01','M01','Confirmed','2025-11-01'),
('C02','M02','Confirmed','2025-11-02'),
('C01','M03','Canceled','2025-11-03'),
('C04','M01','Confirmed','2025-11-05'),
('C03','M04','Pending','2025-11-06');

UPDATE Classes
SET fee = fee * 1.2
WHERE class_id = 'C03';

UPDATE Members
SET membership_type = 'VIP Elite'
WHERE member_id = 'M02';

DELETE FROM Enrollments
WHERE status = 'Canceled';

ALTER TABLE Members
ADD COLUMN gender VARCHAR(10);

SELECT *
FROM Classes c
JOIN Trainers t ON c.trainer_id = t.trainer_id
WHERE t.specialty LIKE '%Strength%'
   OR t.specialty LIKE '%Fitness%';

SELECT full_name, email
FROM Members
WHERE full_name LIKE '%n%';

SELECT class_id, class_name, schedule_time
FROM Classes
ORDER BY schedule_time;

SELECT *
FROM Classes
ORDER BY fee
LIMIT 3;

SELECT c.class_name, t.specialty
FROM Classes c
JOIN Trainers t ON c.trainer_id = t.trainer_id
LIMIT 2 OFFSET 1;

UPDATE Classes
SET fee = fee * 0.85
WHERE TIME(schedule_time) < '12:00:00';