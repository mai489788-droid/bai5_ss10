CREATE DATABASE VD5_SS10;
USE VD5_SS10;

-- Chi nhánh miên Bắc
CREATE TABLE Records_North (
	Record_ID INT PRIMARY KEY,
	Patient_Name VARCHAR(100),
	Diagnosis TEXT,
	Record_Date DATE
);

-- Chi nhánh miên Nam
CREATE TABLE Records_South (
	Record_ID INT PRIMARY KEY,
	Patient_Name VARCHAR(100),
	Diagnosis TEXT,
	Record_Date DATE
);

-- Chèn dữ liệu mâu (Gồm cả trường hợp trùng ID đề kiêm thứ)
INSERT INTO Records_North 
VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South
VALUES (1, 'Le Thi B', 'Cold', '2026-04-28' );

CREATE VIEW National_Record_View 
AS SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch
FROM Records_North

UNION ALL

SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch
FROM Records_South;

SELECT * FROM National_Record_View;

-- Lấy dữ liệu miền Bắc và miền Nam gộp lại thành 1 bảng ảo 
-- Thêm cột Branch để biết nguồn dữ liệu

/* Trường hợp xung đột ID (trùng Record_ID)
Ví dụ: Miền Bắc và Miền Nam : Record_ID = 1
VIEW sẽ: không kiểm tra trùng và khôngxóa bản ghi nào
 rồi giữ nguyên toàn bộ dữ liệu từ cả 2 bảng
- không mất dữ liệu vì mỗi dòng từ từng bảng đều được giữ lại
kể cả khi Record_ID giống nhau
*/
